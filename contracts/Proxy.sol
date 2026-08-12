
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;
contract Proxy{
    address public implementation;

    constructor(address _implementation){
        implementation = _implementation;
    }

    function upgrade(address newImplementation)external {
        implementation = newImplementation;
    }


    
    receive() external payable { }

    fallback() external payable { 
        (bool success,bytes memory returndata)=implementation.delegatecall(msg.data);
        
        require(success, "Delegatecall failed");
        assembly{
            return (add(returndata,32),mload(returndata))
        }
    }
}
