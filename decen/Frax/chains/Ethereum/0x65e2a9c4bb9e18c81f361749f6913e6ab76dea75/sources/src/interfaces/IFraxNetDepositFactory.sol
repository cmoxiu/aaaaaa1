// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.4;

import { IRemoteHop } from "src/interfaces/IRemoteHop.sol";
import { IFrxUSDCustodian } from "src/interfaces/IFrxUSDCustodian.sol";
import { IRWAUSDCRedeemer } from "src/interfaces/IRWAUSDCRedeemer.sol";
import { IBrandedFactory } from "src/BrandedStablecoin/interfaces/IBrandedFactory.sol";
import { IFraxNetDeposit } from "src/interfaces/IFraxNetDeposit.sol";

interface IFraxNetDepositFactory {
  error AtaAccountNotInitialized();
  error AtaAccountShouldBeNull();
  error AssetNotRecognized(address asset);
  error Create2Failed();
  error NotOperator();
  error NotSupported();
  error OwnableInvalidOwner(address owner);
  error OwnableUnauthorizedAccount(address account);

  event CCTPTokenMessengerSet(address oldTokenMessenger, address newTokenMessenger);
  event CCTPTokenMessengerV2Set(address oldTokenMessenger, address newTokenMessenger);
  event FraxNetDepositCreated(address indexed newContract, uint32 indexed targetEid, bytes32 indexed targetAddress);
  event FrxUSDCustodianSet(address indexed frxUSDCustodian);
  event BrandedFactorySet(address indexed brandFactory);
  event IsPaused(bool state);
  event LayerZeroEidToCCTPDomainSet(uint32 l0Eid, uint32 correspondingCctpDomain);
  event OperatorSet(address indexed operator, bool isOp);
  event OwnershipTransferStarted(address indexed previousOwner, address indexed newOwner);
  event OwnershipTransferred(address indexed previousOwner, address indexed newOwner);
  event RemoteHopSet(address indexed remoteHop);
  event RwaRedeemerSet(address oldRwaRedeemer, address newRwaRedeemer);
  event RwaRedemptionThresholdSet(uint256 oldThreshold, uint256 newThreshold);

  function acceptOwnership() external;
  function beaconContract() external view returns (address);
  function brandFactory() external view returns (IBrandedFactory);
  function cctpTokenMessenger() external view returns (address);
  function cctpTokenMessengerV2() external view returns (address);
  function createFraxNetDeposit(
    uint32 _targetEid,
    bytes32 _targetAddress,
    bytes32 _targetUsdcAtaAddress
  ) external returns (IFraxNetDeposit newContract);
  function createBrandedFraxNetDeposit(
    address _asset,
    uint32 _targetEid,
    bytes32 _targetAddress,
    bytes32 _targetUsdcAtaAddress
  ) external returns (IFraxNetDeposit newContract);
  function eidToCCTPDomain(uint32) external view returns (uint32);
  function fraxNetDepositContracts(uint256) external view returns (IFraxNetDeposit);
  function fraxNetDepositContractsLength() external view returns (uint256);
  function frxUSDCustodian() external view returns (IFrxUSDCustodian);
  function getCustodianAndHop() external view returns (IFrxUSDCustodian frxUSDCustodian_, IRemoteHop remoteHop_);
  function getDeploymentAddress(
    uint32 _targetEid,
    bytes32 _targetAddress,
    bytes32 _targetUsdcAtaAddress
  ) external view returns (address);
  function getBrandedDeploymentAddress(
    address _asset,
    uint32 _targetEid,
    bytes32 _targetAddress
  ) external view returns (address);
  function initialize(
    address _frxUSDCustodian,
    address _remoteHop,
    address _cctpTokenMessenger,
    address _rwaUsdcRedeemer
  ) external;
  function isFraxNetDeposit(address) external view returns (bool);
  function isOperator(address operator) external view returns (bool);
  function isPaused() external view returns (bool);
  function operators(address) external view returns (bool);
  function owner() external view returns (address);
  function pendingOwner() external view returns (address);
  function recoverERC20(
    address tokenAddress,
    uint256 tokenAmount,
    address fraxNetDepositContract,
    address recipient
  ) external;
  function remoteHop() external view returns (address);
  function renounceOwnership() external;
  function rwaRedeemer() external view returns (IRWAUSDCRedeemer);
  function rwaRedemptionThreshold() external view returns (uint256);
  function setCCTPTokenMessenger(address newTokenMessenger) external;
  function setCCTPTokenMessengerV2(address newTokenMessenger) external;
  function setEidToCCTPDomain(uint32 _eid, uint32 _cctpDomain) external;
  function setFrxUSDCustodian(address _frxUSDCustodian) external;
  function setBrandedFactory(IBrandedFactory _brandFactory) external;
  function setOperator(address operator, bool isOp) external;
  function setPaused(bool state) external;
  function setRemoteHop(address _remoteHop) external;
  function setRwaRedeemer(address newRwaRedeemer) external;
  function setRwaRedemptionThreshold(uint256 newThreshold) external;
  function transferOwnership(address newOwner) external;
  function wasInitialized() external view returns (bool);
}
