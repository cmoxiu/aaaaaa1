// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.4;

import { IERC20 } from "@openzeppelin/contracts/token/ERC20/IERC20.sol";

interface IFrxUSD is IERC20 {
  error ArrayMisMatch();
  error ECDSAInvalidSignature();
  error ECDSAInvalidSignatureLength(uint256 length);
  error ECDSAInvalidSignatureS(bytes32 s);
  error ERC20InsufficientAllowance(address spender, uint256 allowance, uint256 needed);
  error ERC20InsufficientBalance(address sender, uint256 balance, uint256 needed);
  error ERC20InvalidApprover(address approver);
  error ERC20InvalidReceiver(address receiver);
  error ERC20InvalidSender(address sender);
  error ERC20InvalidSpender(address spender);
  error ERC2612ExpiredSignature(uint256 deadline);
  error ERC2612InvalidSigner(address signer, address owner);
  error InvalidAccountNonce(address account, uint256 currentNonce);
  error InvalidShortString();
  error IsFrozen();
  error IsPaused();
  error OwnableInvalidOwner(address owner);
  error OwnableUnauthorizedAccount(address account);
  error OwnerCannotInitToZeroAddress();
  error StringTooLong(string str);

  event AccountFrozen(address account);
  event AccountThawed(address account);
  event Burn(address indexed account, uint256 amount);
  event EIP712DomainChanged();
  event Mint(address indexed account, uint256 amount);
  event MinterAdded(address minter_address);
  event MinterRemoved(address minter_address);
  event OwnershipTransferStarted(address indexed previousOwner, address indexed newOwner);
  event OwnershipTransferred(address indexed previousOwner, address indexed newOwner);
  event Paused();
  event TokenMinterBurned(address indexed from, address indexed to, uint256 amount);
  event TokenMinterMinted(address indexed from, address indexed to, uint256 amount);
  event Unpaused();

  function DOMAIN_SEPARATOR() external view returns (bytes32);
  function acceptOwnership() external;
  function addMinter(address minter_address) external;
  function allowance(address owner, address spender) external view returns (uint256);
  function approve(address spender, uint256 value) external returns (bool);
  function balanceOf(address account) external view returns (uint256);
  function burn(uint256 value) external;
  function burn(address _owner, uint256 _amount) external;
  function burnFrom(address account, uint256 value) external;
  function burnMany(address[] memory _owners, uint256[] memory _amounts) external;
  function decimals() external view returns (uint8);
  function eip712Domain()
    external
    view
    returns (
      bytes1 fields,
      string memory name,
      string memory version,
      uint256 chainId,
      address verifyingContract,
      bytes32 salt,
      uint256[] memory extensions
    );
  function freeze(address _owner) external;
  function freezeMany(address[] memory _owners) external;
  function initialize(address _owner, string memory _name, string memory _symbol) external;
  function isFrozen(address) external view returns (bool);
  function isPaused() external view returns (bool);
  function minter_burn_from(address b_address, uint256 b_amount) external;
  function minter_mint(address m_address, uint256 m_amount) external;
  function minters(address) external view returns (bool);
  function minters_array(uint256) external view returns (address);
  function name() external view returns (string memory);
  function nonces(address owner) external view returns (uint256);
  function owner() external view returns (address);
  function pause() external;
  function pendingOwner() external view returns (address);
  function permit(
    address owner,
    address spender,
    uint256 value,
    uint256 deadline,
    uint8 v,
    bytes32 r,
    bytes32 s
  ) external;
  function removeMinter(address minter_address) external;
  function renounceOwnership() external;
  function symbol() external view returns (string memory);
  function thaw(address _owner) external;
  function thawMany(address[] memory _owners) external;
  function totalSupply() external view returns (uint256);
  function transfer(address to, uint256 value) external returns (bool);
  function transferFrom(address from, address to, uint256 value) external returns (bool);
  function transferOwnership(address newOwner) external;
  function unpause() external;
}
