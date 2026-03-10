// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

import {Test, console} from "forge-std/Test.sol";
import {StorageFactory} from "../src/StorageFactory.sol";

contract StorageFactoryTest is Test {
    StorageFactory public factory;

    // The "setUp" runs before every single test
    function setUp() public {
        factory = new StorageFactory();
    }

    function testCanCreateAndStore() public {
        // 1. Act: Create a contract
        factory.createSimpleStorageContract();

        // 2. Act: Store the number 77 in the first contract (index 0)
        factory.sfStore(0, 77);

        // 3. Assert: Check if sfGet returns 77
        uint256 value = factory.sfGet(0);
        
        // This is a special Foundry command to check if two things are equal
        assertEq(value, 77);
        
        // You can even print it to the console!
        console.log("The value stored was:", value);
    }
}