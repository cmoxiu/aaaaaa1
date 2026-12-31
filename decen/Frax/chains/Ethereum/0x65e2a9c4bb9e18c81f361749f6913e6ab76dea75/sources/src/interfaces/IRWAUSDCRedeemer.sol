// SPDX-License-Identifier: MIT
pragma solidity >=0.8.0;

interface IRWAUSDCRedeemer {
  function redeemRWA(uint256 amount) external returns (uint256);
  function redeem(uint256 amount, uint256 minAmountOut) external returns (uint256);
  function frxUSDCustodian() external view returns (address);
}
