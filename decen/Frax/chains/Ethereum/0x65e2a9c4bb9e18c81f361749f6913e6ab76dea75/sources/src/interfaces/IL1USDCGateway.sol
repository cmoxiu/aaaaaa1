// SPDX-License-Identifier: MIT
pragma solidity >=0.8.0;

interface IL1USDCGateway {
  function depositERC20(address _token, address _to, uint256 _amount, uint256 _gasLimit) external payable;
}
