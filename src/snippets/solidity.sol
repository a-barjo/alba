// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract Auction {
   event HighestBidIncreased(address bidder, uint amount);
   address public highestBidder;
   uint public highestBid;

   modifier onlyHigher(uint amount) {
      require(amount > highestBid, "Bid too low");
      _;
   }

   function bid() external payable onlyHigher(msg.value) {
      highestBidder = msg.sender;
      highestBid = msg.value;
      emit HighestBidIncreased(msg.sender, msg.value);
   }
}
