// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.4;

import { IRemoteHop } from "src/interfaces/IRemoteHop.sol";

interface IFraxNetDeposit {
  error AlreadyInitialized();
  error AtaAccountNotInitialized();
  error CCTPNotConfiguredForThisChain();
  error Forbidden();
  error InsufficientBalance();
  error Paused();
  error RefundFailed();
  error SizeTooLarge();

  event ProcessedDeposit(uint32 indexed targetEid, bytes32 indexed targetAddress, uint256 amount, uint256 frxUSDOut);
  event ProcessedRedemption(uint32 indexed targetEid, bytes32 indexed targetAddress, uint256 frxUSDIn, uint256 usdcOut);

  receive() external payable;

  function USDC() external view returns (address);
  function asset() external view returns (address);
  function factory() external view returns (address);
  function frxUSD() external view returns (address);
  function initialize(uint32 _targetEid, bytes32 _targetAddress, bytes32 _targetUsdcAtaAddress) external;
  function initialize(
    address _targetAsset,
    uint32 _targetEid,
    bytes32 _targetAddress,
    bytes32 _targetUsdcAtaAddress
  ) external;
  function oft() external view returns (address);
  // function processDeposit(uint256 amount) external payable returns (uint256 frxUSDOut);
  function processDeposit(uint256 amount) external payable;
  function processRedemption(uint256 amount) external payable;
  function quote(uint256 amount) external view returns (IRemoteHop.MessagingFee memory);
  function recoverERC20(address tokenAddress, uint256 tokenAmount, address recipient) external;
  function scaleDownTo1e6(uint256 amount1e18) external pure returns (uint256);
  function scaleUpTo1e18(uint256 amount1e6) external pure returns (uint256);
  function targetAddress() external view returns (bytes32);
  function targetEid() external view returns (uint32);
  function targetUsdcAtaAddress() external view returns (bytes32);
  function version() external pure returns (uint256 major, uint256 minor, uint256 patch);
  function wasInitialized() external view returns (bool);
}
