// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/utils/ReentrancyGuard.sol";
import "@openzeppelin/contracts/token/ERC1155/IERC1155.sol";

contract CarbonMarketplace is ReentrancyGuard {

    IERC1155 public immutable creditToken;

    uint256 public listingCounter;

    // basis points (10000 = 100%)
    uint256 public platformFee = 200; // 2%

    address public feeRecipient;

    constructor(address token) {

        require(
            token != address(0),
            "Invalid token address"
        );

        creditToken = IERC1155(token);

        feeRecipient = msg.sender;
    }

    // ========================
    // Listing Structure
    // ========================

    struct Listing {

        address seller;
        uint256 tokenId;
        uint256 amount;
        uint256 price;
        bool active;

    }

    mapping(uint256 => Listing)
        public listings;

    // ========================
    // Events
    // ========================

    event Listed(

        uint256 indexed id,
        address indexed seller,
        uint256 tokenId,
        uint256 amount,
        uint256 price

    );

    event Purchased(

        uint256 indexed id,
        address indexed buyer

    );

    event Cancelled(

        uint256 indexed id

    );

    // ========================
    // List Credits
    // ========================

    function listCredit(

        uint256 tokenId,
        uint256 amount,
        uint256 price

    )
        external
    {

        require(
            amount > 0,
            "Invalid amount"
        );

        require(
            price > 0,
            "Invalid price"
        );

        // seller must approve marketplace
        require(

            creditToken
            .isApprovedForAll(

                msg.sender,
                address(this)

            ),

            "Approve marketplace first"

        );

        listings[listingCounter] = Listing(

            msg.sender,
            tokenId,
            amount,
            price,
            true

        );

        emit Listed(

            listingCounter,
            msg.sender,
            tokenId,
            amount,
            price

        );

        listingCounter++;

    }

    // ========================
    // Buy Credits
    // ========================

    function buy(
        uint256 listingId
    )
        external
        payable
        nonReentrant
    {

        Listing storage lst =
            listings[listingId];

        require(
            lst.seller != address(0),
            "Listing not exist"
        );

        require(
            lst.active,
            "Inactive listing"
        );

        require(

            msg.value >= lst.price,

            "Insufficient ETH"

        );

        // EFFECTS

        lst.active = false;

        uint256 fee =
            (msg.value * platformFee)
            / 10000;

        uint256 sellerAmount =
            msg.value - fee;

        // INTERACTIONS

        // platform fee
        (bool feeSuccess,) =
            payable(feeRecipient)
            .call{value: fee}("");

        require(
            feeSuccess,
            "Fee transfer failed"
        );

        // seller payment
        (bool sellerSuccess,) =
            payable(lst.seller)
            .call{value: sellerAmount}("");

        require(
            sellerSuccess,
            "Seller payment failed"
        );

        // token transfer
        creditToken.safeTransferFrom(

            lst.seller,
            msg.sender,
            lst.tokenId,
            lst.amount,
            ""

        );

        emit Purchased(

            listingId,
            msg.sender

        );

    }

    // ========================
    // Cancel Listing
    // ========================

    function cancel(
        uint256 id
    )
        external
    {

        Listing storage lst =
            listings[id];

        require(
            lst.seller ==
            msg.sender,
            "Not seller"
        );

        require(
            lst.active,
            "Already inactive"
        );

        lst.active = false;

        emit Cancelled(id);

    }

}
