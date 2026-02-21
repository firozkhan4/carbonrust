// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

interface ICarbonCredit{

 function burnCredit(

  address from,
  uint256 tokenId,
  uint256 amount

 ) external;

}

contract CarbonRetirement {

 ICarbonCredit public token;

 constructor(
  address creditToken
 ){

  token =
   ICarbonCredit(
    creditToken
   );

 }

 struct Retirement{

  address user;
  uint256 tokenId;
  uint256 amount;
  uint256 timestamp;
  string reason;

 }

 Retirement[] public retirements;

 event Retired(

  address user,
  uint256 tokenId,
  uint256 amount

 );

 function retire(

  uint256 tokenId,
  uint256 amount,
  string memory reason

 )

 external

 {

  token.burnCredit(

   msg.sender,
   tokenId,
   amount

  );

  retirements.push(

   Retirement(

    msg.sender,
    tokenId,
    amount,
    block.timestamp,
    reason

   )

  );

  emit Retired(

   msg.sender,
   tokenId,
   amount

  );

 }

}
