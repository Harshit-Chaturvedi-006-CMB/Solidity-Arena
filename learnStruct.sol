// SPDX-License-Identifier: GPL-3.0
pragma solidity >=0.8.2 <0.9.0;

contract structdata{
    struct Movie{
        string name;
        string Director;
        uint before;
    }

    Movie Movie1;

    function test() public  returns(Movie memory){
  Movie1 = Movie("hi there","me",10);
  return Movie1;
    }

    function setMovie(string memory u,string memory d, uint b) public pure returns(string memory){
        Movie memory Movie2 = Movie(u,d,b);
        return Movie2.name;
    }

}