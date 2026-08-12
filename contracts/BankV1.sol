
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/utils/ReentrancyGuard.sol";

contract BankV1 is ReentrancyGuard {
    mapping (address=> uint256) public balances;
    bool public paused;
    address public owner;


    //events
    event deposited(address indexed user,uint256 amount);
     event withdrawn(address indexed user,uint256 amount);

     modifier onlyOwner(){
        require(owner ==msg.sender,"not ownwer");
        _;
     }
     modifier notPaused(){
        require(!paused,"not paused");
        _;
     }
receive() external payable { } 

     //functions
     function initialize(address _owner) external {
        require(owner ==address(0),"already initialized");
        owner = _owner;
     }


     function deposit()external payable notPaused{
        require(msg.value>0,"zero Eth");
        balances[msg.sender] +=msg.value;
        emit deposited(msg.sender, msg.value);
       
     }
    function withdraw(uint256 amount)external notPaused  nonReentrant{
    require( balances[msg.sender] >= amount,"insufficient balance");
    balances[msg.sender] -= amount;
    (bool success, ) = payable(msg.sender).call{value: amount}("");
    require(success, "ETH transfer failed");
     emit withdrawn(msg.sender, amount);
     
   }

  function pause()external onlyOwner{
    paused=true;
   }
  function unpause()external onlyOwner{
    paused=false;
 }
 function version() external pure returns (string memory) {
    return "BankV1";
}
 
}
