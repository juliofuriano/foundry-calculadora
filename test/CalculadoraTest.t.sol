// SPDX-License-Identifier: MIT

pragma solidity 0.8.35;

import "../src/Calculadora.sol";
import "forge-std/Test.sol";


contract CalculadoraTest is Test {


    Calculadora calculadora;
    uint256 public firstResultado = 100;
    address public admin = vm.addr(1);
    address public randomUser = vm.addr(2);


    function setUp() public {
        calculadora = new Calculadora(firstResultado, admin);
                  
    }


    //Unit testing
    function testCheckFirstResultado () public view{
       uint256 firstResultado_ = calculadora.resultado();
       assert (firstResultado_ == firstResultado);
    }

    function testAddition() public {
        uint256 firstNumber_ = 5;
        uint256 secondNumber_ = 5;
        
        uint256 resultado_ = calculadora.addition(firstNumber_, secondNumber_);

        assert(resultado_ == firstNumber_ + secondNumber_);
    }

    function testSubstraction() public {
        uint256 firstNumber_ = 133;
        uint256 secondNumber_ = 55;

        uint256 resultado_ = calculadora.substraction(firstNumber_, secondNumber_);
       
        assert (resultado_ == firstNumber_ - secondNumber_);


    }

    function testMultiplier() public {
        uint256 firstNumber_ = 2345;
        uint256 secondNumber_ = 36547;

        uint resultado_ = calculadora.multiplier(firstNumber_, secondNumber_);

        assert (resultado_ == firstNumber_ * secondNumber_);


    }

    function testDivision() public {
        uint256 firstNumber_ = 569757657657658765;
        uint256 secondNumber_ = 3453465356;

        vm.prank(admin);
        uint256 resultado_ = calculadora.division(firstNumber_, secondNumber_);

        assert (resultado_ == firstNumber_ / secondNumber_);
    }
    function testCanNotMultiply2LargeNumbers() public {
        uint256 firstNumber_ = 2345;
        uint256 secondNumber_ = 115792089237316195423570985008687907853269984665640564039457584007913129639934;
        
        vm.expectRevert();         
        calculadora.multiplier(firstNumber_, secondNumber_); 

    }

        function testIfNotAdminCallsDivisionReverts() public {
            vm.startPrank(randomUser);

            uint256 firstNumber_ =569757657657658765;
            uint256 secondNumber_ = 3453465356;
            vm.expectRevert();   
            calculadora.division (firstNumber_, secondNumber_);

            vm.stopPrank();


}

    function testAdminCanCallDivisionCorrectly () public{
            vm.startPrank(admin);

            uint256 firstNumber_ =569757657657658765;
            uint256 secondNumber_ = 3453465356;
            
            calculadora.division (firstNumber_, secondNumber_);

            vm.stopPrank();







    }

    function testDefaultCanNotCallDivisionCorrectly () public{
            vm.startPrank(admin);

            uint256 firstNumber_ =569757657657658765;
            uint256 secondNumber_ = 3453465356;
           
           
            calculadora.division (firstNumber_, secondNumber_);

            vm.stopPrank();


    }
    function testDefaultExecutesCorrectly () public {
            vm.startPrank(admin);

            uint256 firstNumber_ =569757657657658765;
            uint256 secondNumber_ = 3453465356;
            uint256 result_ = calculadora.division(firstNumber_, secondNumber_);
            assert(result_ == firstNumber_ / secondNumber_);

           
            calculadora.division (firstNumber_, secondNumber_);

            vm.stopPrank();

    }
      function testCanNotDividedByZero() public {
            vm.startPrank(admin);

            uint256 firstNumber_ =569757657657658765;
            uint256 secondNumber_ = 0;

            vm.expectRevert();
           
            calculadora.division (firstNumber_, secondNumber_);

            vm.stopPrank();

    }


// Unit testing = given inputs
// Fuzzing testing = random inputs

// Fuzzing Test
    function testFuzzingDivision(uint256 firstNumber_, uint256 secondNumber_) public {
            vm.startPrank(admin);
        
                     
            calculadora.division (firstNumber_, secondNumber_);

            vm.stopPrank();
    }
}