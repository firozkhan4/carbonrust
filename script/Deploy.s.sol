pragma solidity ^0.8.20;

import "forge-std/Script.sol";
import "../src/CarbonCredit.sol";
import "../src/CarbonMarketplace.sol";

contract Deploy is Script {

 function run() external {

  vm.startBroadcast();

  CarbonCredit credit =
   new CarbonCredit("uri");

  CarbonMarketplace market =
   new CarbonMarketplace(
    address(credit)
  );

  vm.stopBroadcast();
 }
}
