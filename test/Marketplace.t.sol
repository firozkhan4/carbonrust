pragma solidity ^0.8.20;

import {Test} from "forge-std/Test.sol";

import "../src/CarbonCredit.sol";
import "../src/CarbonMarketplace.sol";

contract MarketplaceTest is Test {

 CarbonCredit credit;
 CarbonMarketplace market;

 address verifier = address(1);
 address seller = address(2);
 address buyer = address(3);

 receive() external payable {}
 function setUp() public {

  credit =
   new CarbonCredit("uri");

  credit.grantRole(

   credit.VERIFIER_ROLE(),
   verifier

  );

  market =
   new CarbonMarketplace(
    address(credit)
   );

  vm.prank(verifier);

  credit.mintCredit(
   seller,
   1,
   100
  );

  vm.prank(seller);

  credit.setApprovalForAll(
   address(market),
   true
  );

 }

 function testListAndBuy() public {

  vm.prank(seller);

  market.listCredit(
   1,
   10,
   1 ether
  );

  vm.deal(
   buyer,
   2 ether
  );

  vm.prank(buyer);

  market.buy{
   value:1 ether
  }(0);

  assertEq(

   credit.balanceOf(
    buyer,
    1
   ),

   10

  );

 }

}
