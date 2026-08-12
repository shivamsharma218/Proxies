
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/utils/ReentrancyGuard.sol";

contract BankV2 is ReentrancyGuard {
    mapping (address=> uint256) public balances;
    bool public paused;
    address public owner;
    uint256 public deposits;
    uint256 public interestRate;


    //events
    event deposited(address indexed user,uint256 amount);
     event withdrawn(address indexed user,uint256 amount);
     event InterestAccrued(address indexed user, uint256 amount);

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
      bool public v2Initialized;
    

function initializeV2() external onlyOwner {
    require(!v2Initialized, "V2 already initialized");

    interestRate = 500;
    v2Initialized = true;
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
   function version() external pure returns (string memory) {
    return "BankV2";
}




   //new fxn for BankV2
   function accrueInterest()external notPaused{
    uint256 bal = balances[msg.sender];
    require(bal>0,"no balance");
    uint256 interest = (bal * interestRate)/10000;
    balances[msg.sender] += interest;
    deposits +=interest;
    emit InterestAccrued(msg.sender, interest); 
   }

  function pause()external onlyOwner{
    paused=true;
   }
  function unpause()external onlyOwner{
    paused=false;
 }

 //BankV2
 function setInterestRate(uint256 _rate) external onlyOwner {
        interestRate = _rate;
    }
 
}
