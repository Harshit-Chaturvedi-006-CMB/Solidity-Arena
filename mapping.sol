// SPDX-License-Identifier: GPL-3.0

pragma solidity >=0.8.2 <0.9.0;

contract map{
    mapping(uint => string) public Mymap;

    string[] name;

    function AddMapping(uint _key, string memory _value) public returns(string memory){
        Mymap[_key] = _value;
        return "successfully appended";
    }

    function viewmapping(uint _key) public view returns(string memory){
        return Mymap[_key];
    }

    function removeMapping(uint _key) public{
        delete Mymap[_key];
    }

    function arrayMap(uint _key,uint index) public returns(bool){
       name[index] = Mymap[_key];
       return true;
    }

    function getArray() public view returns(string[] memory){
       return name;
    }
}