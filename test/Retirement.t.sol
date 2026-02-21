// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;


import {Test} from "forge-std/Test.sol";
import "../src/CarbonCredit.sol";
import "../src/CarbonRetirement.sol";

contract RetirementTest is Test {

    CarbonCredit credit;
    CarbonRetirement retire;

    address verifier = address(1);
    address user = address(2);

    function setUp() public {

        credit =
            new CarbonCredit("uri");

        credit.grantRole(
            credit.VERIFIER_ROLE(),
            verifier
        );

        retire =
            new CarbonRetirement(
                address(credit)
            );

        vm.prank(verifier);

        credit.mintCredit(
            user,
            1,
            50
        );
    }

    function testRetireCredits() public {

        vm.startPrank(user);

        // ✅ FIXED HERE
        credit.setApprovalForAll(
            address(retire),
            true
        );

        retire.retire(
            1,
            20,
            "Offset emissions"
        );

        vm.stopPrank();

        assertEq(
            credit.balanceOf(
                user,
                1
            ),
            30
        );
    }
}
