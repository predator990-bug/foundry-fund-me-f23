pragma solidity ^0.8.34;

import {Test, console} from "forge-std/Test.sol";
import {FundMe}  from "../../src/FundMe.sol";
import {DeployFundMe } from "../../script/DeployFundMe.s.sol";
import {FundFundMe, WithdrawFundMe} from "../../script/Interactions.s.sol";

contract FundMeTestIntegration is Test {    
    FundMe fundMe;
    address USER = makeAddr("user");
    
    function setUp() external {
        DeployFundMe deployFundMe = new DeployFundMe();
        
      
        fundMe = deployFundMe.run();
        
        vm.deal(USER, 10 ether); 
    }

    function testUserCanFundInteractions() public {
        FundFundMe fundFundMe = new FundFundMe();
        
        
        fundFundMe.fundFundMe(address(fundMe));
        WithdrawFundMe withdrawFundMe = new WithdrawFundMe();
        withdrawFundMe.withdrawFundMe(address(fundMe));

        assert(address(fundMe).balance == 0);
       
    }

}