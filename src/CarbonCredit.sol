// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC1155/ERC1155.sol";
import {AccessControl} from "@openzeppelin/contracts/access/AccessControl.sol";

contract CarbonCredit is ERC1155, AccessControl {

  bytes32 public constant VERIFIER_ROLE =
    keccak256("VERIFIER_ROLE");

  constructor(string memory uri_)
  ERC1155(uri_)
  {
    _grantRole(DEFAULT_ADMIN_ROLE, msg.sender);
  }

  event CreditMinted(
    address indexed to,
    uint256 indexed tokenId,
    uint256 amount
  );

  event CreditBurned(
    address indexed from,
    uint256 indexed tokenId,
    uint256 amount
  );

  function mintCredit(
    address to,
    uint256 tokenId,
    uint256 amount
  )
  external
  onlyRole(VERIFIER_ROLE)
  {
    _mint(to, tokenId, amount, "");

    emit CreditMinted(
      to,
      tokenId,
      amount
    );
  }

  function burnCredit(
    address from,
    uint256 tokenId,
    uint256 amount
  )
  external
  {
    require(
      from == msg.sender ||
      isApprovedForAll(from, msg.sender),
      "Not approved"
    );

    _burn(from, tokenId, amount);

    emit CreditBurned(
      from,
      tokenId,
      amount
    );
  }


  function supportsInterface(
    bytes4 interfaceId
  )
  public
  view
  override(ERC1155, AccessControl)
  returns (bool)
  {
    return super.supportsInterface(interfaceId);
  }
}


