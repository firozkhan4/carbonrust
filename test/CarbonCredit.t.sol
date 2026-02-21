// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {Test} from "forge-std/Test.sol";

import "../src/CarbonCredit.sol";

contract CarbonCreditTest is Test {

    CarbonCredit credit;

    address verifier = address(1);
    address user = address(2);

    uint256 tokenId = 1;

    function setUp() public {

        credit = new CarbonCredit("uri");

        credit.grantRole(
            credit.VERIFIER_ROLE(),
            verifier
        );
    }

    /* ---------- ADD CREDIT (Mint) ---------- */

    function testMintCredit() public {

        vm.prank(verifier);

        credit.mintCredit(
            user,
            tokenId,
            100
        );

        assertEq(
            credit.balanceOf(user, tokenId),
            100
        );
    }

    function testRevertMintWithoutVerifier() public {

        vm.prank(user);

        vm.expectRevert();

        credit.mintCredit(
            user,
            tokenId,
            10
        );
    }

    /* ---------- RETIRE CREDIT (Burn) ---------- */

    function testBurnCredit() public {

        vm.prank(verifier);

        credit.mintCredit(
            user,
            tokenId,
            50
        );

        vm.prank(user);

        credit.burnCredit(
            user,
            tokenId,
            20
        );

        assertEq(
            credit.balanceOf(user, tokenId),
            30
        );
    }

    function testCannotBurnMoreThanBalance() public {

        vm.prank(verifier);

        credit.mintCredit(
            user,
            tokenId,
            10
        );

        vm.prank(user);

        vm.expectRevert();

        credit.burnCredit(
            user,
            tokenId,
            50
        );
    }
}
