pragma solidity ^0.8.20;

import {Test} from "forge-std/Test.sol";

import "../src/CarbonRegistry.sol";

contract RegistryTest is Test {

 CarbonRegistry registry;

 address verifier = address(1);

 function setUp() public {

  registry =
   new CarbonRegistry();

  registry.grantRole(

   registry.VERIFIER_ROLE(),
   verifier

  );

 }

 function testRegisterProject() public {

  vm.prank(verifier);

  registry.registerProject(

   "Solar Farm",
   "India",
   "Gov Authority",
   "ipfs"

  );

  (
   string memory name,
   ,
   ,

  ) = registry.projects(0);

  assertEq(
   name,
   "Solar Farm"
  );

 }

}
