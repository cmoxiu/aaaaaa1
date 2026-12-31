// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.4;

interface IBrandedCustodian {
  error AmountTooHigh();
  error ERC4626ExceededMaxDeposit(address receiver, uint256 assets, uint256 max);
  error ERC4626ExceededMaxMint(address receiver, uint256 shares, uint256 max);
  error ERC4626ExceededMaxRedeem(address owner, uint256 shares, uint256 max);
  error ERC4626ExceededMaxWithdraw(address owner, uint256 assets, uint256 max);
  error InitializeFailed();
  error MintCapExceeded(address receiver, uint256 shares, uint256 mintCap);
  error NotOperator();
  error OwnableInvalidOwner(address owner);
  error OwnableUnauthorizedAccount(address account);
  error OwnerCannotInitToZeroAddress();
  error ReentrancyGuardReentrantCall();
  error SafeERC20FailedOperation(address token);
  error SlippageTooHigh();
  error TokenOwnerShouldBeSender();

  event Deposit(address indexed sender, address indexed owner, uint256 assets, uint256 shares);
  event MinAmountAfterShuffleSet(uint256 oldValue, uint256 newValue);
  event MintCapSet(uint256 mintCap);
  event OperatorStatusSet(address operator, bool status);
  event OwnershipTransferStarted(address indexed previousOwner, address indexed newOwner);
  event OwnershipTransferred(address indexed previousOwner, address indexed newOwner);
  event RecoveredERC20(address token, uint256 amount);
  event Withdraw(
    address indexed sender,
    address indexed receiver,
    address indexed owner,
    uint256 assets,
    uint256 shares
  );
  event custodianTknShuffledToRwa(uint256 custodianTknAmount, address targetRwa);

  function acceptOwnership() external;
  function asset() external view returns (address _custodianTkn);
  function balanceOf(address _addr) external view returns (uint256 _balance);
  function brandedCoinMinted() external view returns (uint256);
  function brandedStablecoin() external view returns (address);
  function brandedTknDecimals() external view returns (uint8);
  function convertToAssets(uint256 _shares) external view returns (uint256 _assets);
  function convertToShares(uint256 _assets) external view returns (uint256 _shares);
  function custodianTkn() external view returns (address);
  function custodianTknDecimals() external view returns (uint8);
  function deposit(uint256 _assetsIn, address _receiver) external returns (uint256 _sharesOut);
  function initialize(
    address _brandedCoin,
    address _owner,
    uint256 _mintCap,
    uint256 _mintFee,
    uint256 _redeemFee
  ) external;
  function isApprovedOperator(address) external view returns (bool);
  function maxDeposit(address _addr) external view returns (uint256 _maxAssetsIn);
  function maxMint(address _addr) external view returns (uint256 _maxSharesOut);
  function maxRedeem(address _owner) external view returns (uint256 _maxSharesIn);
  function maxWithdraw(address _owner) external view returns (uint256 _maxAssetsOut);
  function mdwrComboView()
    external
    view
    returns (
      uint256 _maxAssetsDepositable,
      uint256 _maxSharesMintable,
      uint256 _maxAssetsWithdrawable,
      uint256 _maxSharesRedeemable
    );
  function minAfterShuffle() external view returns (uint256);
  function mint(uint256 _sharesOut, address _receiver) external returns (uint256 _assetsIn);
  function mintCap() external view returns (uint256);
  function mintFee() external view returns (uint256);
  function owner() external view returns (address);
  function pendingOwner() external view returns (address);
  function previewDeposit(uint256 _assetsIn) external view returns (uint256 _sharesOut);
  function previewMint(uint256 _sharesOut) external view returns (uint256 _assetsIn);
  function previewRedeem(uint256 _sharesIn) external view returns (uint256 _assetsOut);
  function previewWithdraw(uint256 _assetsOut) external view returns (uint256 _sharesIn);
  function pricePerShare() external view returns (uint256 _pricePerShare);
  function recoverERC20(address _tokenAddress, uint256 _tokenAmount) external;
  function redeem(uint256 _sharesIn, address _receiver, address _owner) external returns (uint256 _assetsOut);
  function redeemFee() external view returns (uint256);
  function renounceOwnership() external;
  function setApprovedOperator(address _operator, bool _status) external;
  function setMinAfterShuffle(uint256 _minAfterShuffle) external;
  function setMintCap(uint256 _mintCap) external;
  function setMintRedeemFee(uint256 _mintFee, uint256 _redeemFee) external;
  function totalAssets() external view returns (uint256 _assets);
  function totalSupply() external view returns (uint256 _supply);
  function transferOwnership(address newOwner) external;
  function wasInitialized() external view returns (bool);
  function withdraw(uint256 _assetsOut, address _receiver, address _owner) external returns (uint256 _sharesIn);
}
