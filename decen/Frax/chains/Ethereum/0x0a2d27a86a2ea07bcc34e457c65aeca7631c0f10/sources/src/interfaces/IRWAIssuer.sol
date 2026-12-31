// SPDX-License-Identifier: MIT
pragma solidity >=0.8.0;

interface IRWAIssuer {
  function subscribe(uint256 inAmount, address stablecoin) external;
  function subscribe(address to, uint256 inAmount, address stablecoin) external;
}
