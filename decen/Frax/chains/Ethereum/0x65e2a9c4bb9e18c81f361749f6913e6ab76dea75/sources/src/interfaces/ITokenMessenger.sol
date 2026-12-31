// SPDX-License-Identifier: MIT
pragma solidity >=0.8.0;

interface ITokenMessenger {
  function depositForBurn(uint256 amount, uint32 destinationDomain, bytes32 mintReceipt, address burnToken) external;
  function depositForBurn(
    uint256 amount,
    uint32 dstDomain,
    bytes32 recipient,
    address burnToken,
    bytes32 dstCaller,
    uint256 fee,
    uint32 minFinality
  ) external;
  function withdrawERC20(address _token, address _to, uint256 _amount, uint256 _gasLimit) external;
}
