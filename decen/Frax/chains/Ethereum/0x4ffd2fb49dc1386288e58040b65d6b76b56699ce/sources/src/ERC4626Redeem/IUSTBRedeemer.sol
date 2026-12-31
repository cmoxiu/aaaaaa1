// SPDX-License-Identifier: BUSL-1.1
pragma solidity ^0.8.19;

interface IUSTBRedeemer {
  function redeem(uint256 ustbAmount) external;
  function maxUstbRedemptionAmount()
    external
    view
    returns (uint256 superstateTokenAmount, uint256 usdPerUstbChainlinkRaw);
  function calculateUstbIn(uint256 assetOut) external view returns (uint256 usdPerChainlinkRaw, uint256 ustbIn);
  function calculateUsdcOut(uint256 assetIn) external view returns (uint256 usdcOut, uint256 price);
}
