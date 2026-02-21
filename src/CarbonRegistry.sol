// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;


import {AccessControl} from "@openzeppelin/contracts/access/AccessControl.sol";

contract CarbonRegistry is AccessControl {

 bytes32 public constant VERIFIER_ROLE =
  keccak256("VERIFIER_ROLE");

 struct Project {

  string name;
  string location;
  string verifier;
  string metadataURI;

 }

 uint256 public nextProjectId;

 mapping(uint256 => Project)
 public projects;

 event ProjectRegistered(
  uint256 projectId,
  string name
 );

 constructor(){

  _grantRole(
   DEFAULT_ADMIN_ROLE,
   msg.sender
  );

 }

 function registerProject(

  string memory name,
  string memory location,
  string memory verifier,
  string memory metadataURI

 )

 external
 onlyRole(VERIFIER_ROLE)

 {

  projects[nextProjectId] =
   Project(
    name,
    location,
    verifier,
    metadataURI
   );

  emit ProjectRegistered(
   nextProjectId,
   name
  );

  nextProjectId++;

 }

}
