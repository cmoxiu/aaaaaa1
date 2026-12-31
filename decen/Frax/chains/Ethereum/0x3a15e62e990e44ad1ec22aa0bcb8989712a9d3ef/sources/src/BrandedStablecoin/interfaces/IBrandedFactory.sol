// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.4;

interface IBrandedFactory {
  error AccessControlBadConfirmation();
  error AccessControlUnauthorizedAccount(address account, bytes32 neededRole);
  error AlreadyInitialized();
  error CodeSizeMustBeZero(address proxyAdminOwner);
  error Create2Failed();
  error InvalidOFT();
  error InvalidSrcEid();
  error NotEndpoint();
  error NotFromFactory();
  error OnlyFraxtal();

  event DollarImplementationSet(address oldDollarImplementation, address newDollarImplementation);
  event LocalStablecoinDeployment(address coin, address custodian, address router);
  event MessageHash(address oft, uint32 indexed srcEid, uint64 indexed nonce, bytes32 indexed composeFrom);
  event RoleAdminChanged(bytes32 indexed role, bytes32 indexed previousAdminRole, bytes32 indexed newAdminRole);
  event RoleGranted(bytes32 indexed role, address indexed account, address indexed sender);
  event RoleRevoked(bytes32 indexed role, address indexed account, address indexed sender);
  event TokenAndCustodanDeployed(address brandedToken, address brandedCustodian);

  function DEFAULT_ADMIN_ROLE() external view returns (bytes32);
  function LOCAL_DEPLOYER() external view returns (bytes32);
  function MINTER_ROLE() external view returns (bytes32);
  function brandedCustodianBeacon() external view returns (address);
  function brandedTokenToUtils(address) external view returns (address custodian, address router, address siloed);
  function computeProxyAddress(
    string memory _name,
    string memory _symbol,
    address _owner,
    bytes32 _salt
  ) external view returns (address predicted);
  function deployBrandedToken(
    string memory name,
    string memory symbol,
    address proxy_owner,
    bytes32 salt
  ) external returns (address coin, address custodian, address router);
  function dollarImplementationLocal() external view returns (address);
  function endpoint() external view returns (address);
  function fraxtalFactory() external view returns (address);
  function frxUSDLocal() external view returns (address);
  function getRoleAdmin(bytes32 role) external view returns (bytes32);
  function grantRole(bytes32 role, address account) external;
  function hasRole(bytes32 role, address account) external view returns (bool);
  function initialize(
    address _owner,
    address _l0Endpoint,
    address _frxUSDLocal,
    address _localRemoteHop,
    address _dollarImplementationLocal,
    address _brandedCustodianBeaconLocal,
    address _routerBeaconLocal
  ) external;
  function localRemoteHop() external view returns (address);
  function lzCompose(address _oft, bytes32, bytes memory _message, address, bytes memory) external payable;
  function messageProcessed(bytes32) external view returns (bool);
  function owner() external view returns (address);
  function renounceRole(bytes32 role, address callerConfirmation) external;
  function revokeRole(bytes32 role, address account) external;
  function routerBeacon() external view returns (address);
  function setDollarImplementation(address newDollarImplementation) external;
  function setFraxtalFactory(address _fraxtalFactory) external;
  function setMessageProcessed(address oft, uint32 srcEid, uint64 nonce, bytes32 composeFrom) external;
  function supportsInterface(bytes4 interfaceId) external view returns (bool);
  function wasInitialized() external view returns (bool);
}
