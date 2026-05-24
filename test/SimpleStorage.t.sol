// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {Test} from "forge-std/Test.sol";
import {SimpleStorage} from "../src/SimpleStorage.sol";

contract SimpleStorageTest is Test {
    SimpleStorage simpleStorage;

    function setUp() public {
        simpleStorage = new SimpleStorage();
    }

    function test_StoreAndRetrieve() public {
        simpleStorage.store(42);
        assertEq(simpleStorage.retrieve(), 42);
    }

    function test_InitialValueIsZero() public view {
        assertEq(simpleStorage.retrieve(), 0);
    }

    function test_AddPerson() public {
        simpleStorage.addPerson("Alice", 7);
        assertEq(simpleStorage.nameToFavoriteNumber("Alice"), 7);
    }

    function test_AddMultiplePeople() public {
        simpleStorage.addPerson("Alice", 7);
        simpleStorage.addPerson("Bob", 13);
        assertEq(simpleStorage.nameToFavoriteNumber("Alice"), 7);
        assertEq(simpleStorage.nameToFavoriteNumber("Bob"), 13);
    }
}