// SPDX-License-Identifier: MIT
pragma solidity >=0.8.0;

interface IFrxUSDCustodian {
  function asset() external view returns (address);
  function previewDeposit(uint256 amount) external view returns (uint256);
  function deposit(uint256 amount, address receiver) external returns (uint256);
  function redeem(uint256 amount, address receiver, address owner) external returns (uint256);
  function redeemFee() external view returns (uint256);
  function previewRedeem(uint256) external view returns (uint256);
  function previewWithdraw(uint256) external view returns (uint256);
  function mdwrComboView()
    external
    view
    returns (
      uint256 _maxAssetsDepositable,
      uint256 _maxSharesMintable,
      uint256 _maxAssetsWithdrawable,
      uint256 _maxSharesRedeemable
    );
}
