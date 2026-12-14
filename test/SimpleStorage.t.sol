pragma solidity ^0.8.20;
import {Test} from "forge-std/Test.sol";
import {SimpleStorage} from "../src/SimpleStorage.sol";

contract SimpleStorageTest is Test {
    SimpleStorage public simpleStorage;

    function setUp() public {
        simpleStorage = new SimpleStorage();
    }

    function test_StoreAndRetrieve() public {
        simpleStorage.store(77);
        assertEq(simpleStorage.retrieve(), 77);
    }
}

