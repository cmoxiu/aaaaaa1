// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.4;

interface IRouter {
  error AccessControlBadConfirmation();
  error AccessControlUnauthorizedAccount(address account, bytes32 neededRole);
  error InvalidInitialization();
  error InvalidOFT();
  error InvalidSender();
  error NotFromRouter();
  error NotInitializing();

  event Initialized(uint64 version);
  event RoleAdminChanged(bytes32 indexed role, bytes32 indexed previousAdminRole, bytes32 indexed newAdminRole);
  event RoleGranted(bytes32 indexed role, address indexed account, address indexed sender);
  event RoleRevoked(bytes32 indexed role, address indexed account, address indexed sender);

  function DEFAULT_ADMIN_ROLE() external view returns (bytes32);
  function coin() external view returns (address);
  function custodian() external view returns (address);
  function frxusd() external view returns (address);
  function getRoleAdmin(bytes32 role) external view returns (bytes32);
  function grantRole(bytes32 role, address account) external;
  function hasRole(bytes32 role, address account) external view returns (bool);
  function hopCompose(uint32, bytes32, address oft, uint256 _amount, bytes memory data) external;
  function initialize(
    address _owner,
    address _custodianAddress,
    address _coin,
    address _localFrxUSD,
    address _localRemoteHop
  ) external;
  function mintAndSend(uint32 dstEid, address recipient, uint256 amount) external payable returns (uint256);
  function oftLocal() external view returns (address);
  function quote(uint32 dstEid, address recipient, uint256 amount, uint128 composeGas) external view returns (uint256);
  function quote(uint32 dstEid, address recipient, uint256 amount) external view returns (uint256);
  function remoteHopV2() external view returns (address);
  function renounceRole(bytes32 role, address callerConfirmation) external;
  function revokeRole(bytes32 role, address account) external;
  function send(uint32 dstEid, address recipient, uint256 amount, uint128 composeGas) external payable;
  function supportsInterface(bytes4 interfaceId) external view returns (bool);
}
