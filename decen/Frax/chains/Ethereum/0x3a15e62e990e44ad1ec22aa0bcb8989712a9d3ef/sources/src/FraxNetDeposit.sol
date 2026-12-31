// SPDX-License-Identifier: AGPL-3.0-only
pragma solidity ^0.8.21;

// ====================================================================
// |     ______                   _______                             |
// |    / _____________ __  __   / ____(_____  ____ _____  ________   |
// |   / /_  / ___/ __ `| |/_/  / /_  / / __ \/ __ `/ __ \/ ___/ _ \  |
// |  / __/ / /  / /_/ _>  <   / __/ / / / / / /_/ / / / / /__/  __/  |
// | /_/   /_/   \__,_/_/|_|  /_/   /_/_/ /_/\__,_/_/ /_/\___/\___/   |
// |                                                                  |
// ====================================================================
// ======================= FraxNetDeposit =============================
// ====================================================================
// Frax Finance: https://github.com/FraxFinance

import { IERC20 } from "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import { IFrxUSDCustodian } from "src/interfaces/IFrxUSDCustodian.sol";
import { IRemoteHop } from "src/interfaces/IRemoteHop.sol";
import { FraxNetDepositFactory } from "./FraxNetDepositFactory.sol";
import { IFrxUSDCustodian } from "src/interfaces/IFrxUSDCustodian.sol";
import { IRWAUSDCRedeemer } from "src/interfaces/IRWAUSDCRedeemer.sol";
import { ITokenMessenger } from "src/interfaces/ITokenMessenger.sol";

/**
 * @title FraxNetDeposit
 * @notice Facilitates deposits of USDC to mint frxUSD and send it to a target address
 * across different chains via LayerZero OFT (Omnichain Fungible Token) mechanism
 * @dev This contract serves as an interface between USDC deposits and cross-chain frxUSD transfers
 */
contract FraxNetDeposit {
  // ========== Initialization ==========

  /// @notice variable indicating whether the contract was initialized or not
  bool public wasInitialized;

  // ========== Token Addresses ==========

  /// @notice The frxUSD stablecoin token address
  IERC20 public constant frxUSD = IERC20(0xCAcd6fd266aF91b8AeD52aCCc382b4e165586E29);

  /// @notice The USDC stablecoin token address
  IERC20 public constant USDC = IERC20(0xA0b86991c6218b36c1d19D4a2e9Eb0cE3606eB48);

  /// @notice The LayerZero OFT (Omnichain Fungible Token) address for frxUSD
  address public constant oft = 0x566a6442A5A6e9895B9dCA97cC7879D632c6e4B0;

  /// @notice Scroll L1 Bridge Router
  address public constant SCROLL_L1_USDC_BRIDGE = 0xf1AF3b23DE0A5Ca3CAb7261cb0061C0D779A5c7B;

  /// @notice Address of the factory contract that deployed this contract
  /// @dev Used for access control in admin functions
  FraxNetDepositFactory public immutable factory;

  // ========== Cross-Chain Parameters ==========

  /// @notice The target chain's endpoint ID in the LayerZero network
  uint32 public targetEid;

  /// @notice The recipient address on the target chain (in bytes32 format)
  bytes32 public targetAddress;

  /// @notice The ATA of the associated target Address (in bytes32 format)
  bytes32 public targetUsdcAtaAddress;

  // ========== Custom Errors ==========

  /// @notice Thrown when a non-authorized address attempts a restricted operation
  error Forbidden();

  /// @notice Thrown when there are insufficient token funds for an operation
  error InsufficientBalance();

  /// @notice Thrown when a native token transfer fails
  error TransferFailed();

  /// @notice Thrown when a CCTP Domain does not exist for a given L0 EID
  error CCTPNotConfiguredForThisChain();

  /// @notice Thrown when contract is reinitialized
  error AlreadyInitialized();

  /// @notice Thrown when EID is set to Solana but ATA account not specified
  error AtaAccountNotInitialized();

  /**
   * @notice Enables the contract to receive ETH
   * @dev Required for handling gas fees for cross-chain operations
   */
  receive() external payable {}

  /**
   * @notice Emitted when a USDC deposit is processed and frxUSD is sent
   * @param targetEid     The LayerZero endpoint ID of the destination chain
   * @param targetAddress The recipient address on the target chain (in bytes32 format)
   * @param amount        The amount of USDC processed
   * @param frxUSDOut     The amount of frxUSD sent
   */
  event ProcessedDeposit(uint32 indexed targetEid, bytes32 indexed targetAddress, uint256 amount, uint256 frxUSDOut);

  /**
   * @notice Emitted when a USDC deposit is processed and frxUSD is sent
   * @param targetEid     The LayerZero endpoint ID of the destination chain
   * @param targetAddress The recipient address on the target chain (in bytes32 format)
   * @param frxUSDIn      The amount of frxUsd redeemed
   * @param usdcOut       The amount of USDC processed
   */
  event ProcessedRedemption(uint32 indexed targetEid, bytes32 indexed targetAddress, uint256 frxUSDIn, uint256 usdcOut);

  /**
   * @notice Initializes the contract with the factory address
   * @param _factory The address of the factory, needed if used for an upgrade
   * @dev The factory address is set to the address that deployed this contract
   */
  constructor(address _factory) {
    factory = FraxNetDepositFactory(_factory);
    wasInitialized = true;
  }

  /**
   * @notice Sets the target chain ID and recipient address
   * @dev Can only be called by the factory that deployed this contract
   * @param _targetEid     The LayerZero endpoint ID of the destination chain
   * @param _targetAddress The recipient address on the target chain (in bytes32 format)
   */
  function initialize(uint32 _targetEid, bytes32 _targetAddress, bytes32 _targetUsdcAtaAddress) external {
    if (msg.sender != address(factory)) revert Forbidden();
    if (wasInitialized) revert AlreadyInitialized();
    if (_targetEid == 30168 && _targetUsdcAtaAddress == bytes32(0)) revert AtaAccountNotInitialized();
    wasInitialized = true;
    targetEid = _targetEid;
    targetAddress = _targetAddress;
    targetUsdcAtaAddress = _targetUsdcAtaAddress;
  }

  /**
   * @notice Processes USDC deposits, mints frxUSD, and sends it to the target address
   * @dev Requires USDC to be transferred to this contract
   * @param amount The amount of USDC to process
   */
  function processDeposit(uint256 amount) external payable {
    if (!factory.isOperator(msg.sender)) revert Forbidden();

    // Verify sufficient USDC balance
    if (USDC.balanceOf(address(this)) < amount) revert InsufficientBalance();

    // Get the custodian and remote hop contract from the factory
    (IFrxUSDCustodian frxUSDCustodian, IRemoteHop remoteHop) = factory.getCustodianAndHop();

    // Approve and deposit USDC to mint frxUSD
    USDC.approve(address(frxUSDCustodian), amount);
    uint256 frxUSDOut = frxUSDCustodian.deposit(amount, address(this));

    // Handle frxUSD transfer based on destination chain
    if (targetEid == 30_101) {
      // Ethereum mainnet
      // Direct transfer if target is on the same chain (Ethereum)
      frxUSD.transfer(address(uint160(uint256(targetAddress))), frxUSDOut);
    } else {
      // Cross-chain transfer for other chains using LayerZero
      frxUSD.approve(address(remoteHop), frxUSDOut);
      remoteHop.sendOFT{ value: msg.value }(oft, targetEid, targetAddress, frxUSDOut);
    }

    // Return unused ETH (for gas) back to the sender
    uint256 balance = address(this).balance;
    if (balance > 0) {
      (bool success, ) = payable(msg.sender).call{ value: balance }("");
      if (!success) revert TransferFailed();
    }

    emit ProcessedDeposit(targetEid, targetAddress, amount, frxUSDOut);
  }

  /**
   * @notice Processes USDC redemptions, conditionally redeems via USDCCustodian contract
   *         or the RWARedeemer contract, dependent on `amount`
   * @dev Requires frxUSD to be transferred to this contract
   * @param amount The amount of frxUSD to redeem for USDC
   */
  function processRedemption(uint256 amount) external {
    if (!factory.isOperator(msg.sender)) revert Forbidden();

    // Verify sufficient frxUSD balance
    if (frxUSD.balanceOf(address(this)) < amount) revert InsufficientBalance();

    IRWAUSDCRedeemer rwaRedeemer = factory.rwaRedeemer();
    IFrxUSDCustodian usdcCustodian = factory.frxUSDCustodian();
    uint256 usdcOut;

    if (amount < factory.rwaRedemptionThreshold() && scaleUpTo1e18(USDC.balanceOf(address(usdcCustodian))) >= amount) {
      // Redeem via USDC custodian
      frxUSD.approve(address(usdcCustodian), amount);
      usdcOut = usdcCustodian.redeem(amount, address(this), address(this));
    } else {
      frxUSD.approve(address(rwaRedeemer), amount);
      usdcOut = rwaRedeemer.redeemRWA(amount);
    }

    if (targetEid == 30_101) {
      USDC.transfer(address(uint160(uint256(targetAddress))), usdcOut);
    } else {
      address cctpTokenMessenger = factory.cctpTokenMessenger();
      uint32 cctpDestinationDomain = factory.eidToCCTPDomain(targetEid);
      if (cctpTokenMessenger == address(0) || cctpDestinationDomain == 0) {
        revert CCTPNotConfiguredForThisChain();
      }
      bytes32 recipient = targetAddress;
      if (targetEid == 30168) recipient = targetUsdcAtaAddress;
      if (recipient == bytes32(0)) revert AtaAccountNotInitialized();
      USDC.approve(cctpTokenMessenger, usdcOut);
      ITokenMessenger(cctpTokenMessenger).depositForBurn(usdcOut, cctpDestinationDomain, recipient, address(USDC));
    }

    emit ProcessedRedemption(targetEid, targetAddress, amount, usdcOut);
  }

  /**
   * @notice Estimates the messaging fee for cross-chain transfer
   * @dev Uses the RemoteHop interface to get the fee estimate
   * @param amount The amount of USDC to be transferred
   * @return The estimated messaging fee for the transfer
   */
  function quote(uint256 amount) external view returns (IRemoteHop.MessagingFee memory) {
    (IFrxUSDCustodian frxUSDCustodian, IRemoteHop remoteHop) = factory.getCustodianAndHop();
    uint256 frxUSDAmount = frxUSDCustodian.previewDeposit(amount);
    return remoteHop.quote(oft, targetEid, targetAddress, frxUSDAmount);
  }

  /**
   * @notice Admin function to recover any ERC20 tokens accidentally sent to this contract
   * @dev Can only be called by the factory (contract owner)
   * @param tokenAddress The address of the token to recover
   * @param tokenAmount  The amount of tokens to recover
   * @param recipient    The address to send the recovered tokens to
   */
  function recoverERC20(address tokenAddress, uint256 tokenAmount, address recipient) external {
    if (msg.sender != address(factory)) revert Forbidden();
    IERC20(tokenAddress).transfer(recipient, tokenAmount);
  }

  /**
   * @notice Helper function to convert units in 1e6 to units in 1e18
   * @param amount1e6 The amount in 1e6 to scale up to 1e18
   */
  function scaleUpTo1e18(uint256 amount1e6) public pure returns (uint256) {
    return amount1e6 * 1e12;
  }

  /**
   * @notice Helper function to convert units in 1e18 to units in 1e6
   * @param amount1e18 The amount in 1e18 to scale down to 1e6
   */
  function scaleDownTo1e6(uint256 amount1e18) public pure returns (uint256) {
    return amount1e18 / 1e12;
  }
}
