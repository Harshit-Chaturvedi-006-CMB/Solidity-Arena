// SPDX-License-Identifier: GPL-3.0

pragma solidity >=0.8.2 <0.9.0;

contract Mapstruct{
    struct  Movie{
        uint id;
        string name;
        string Director;
    }

    mapping(uint => Movie) public movie;

    function addMovie(uint id,string memory title,string memory director) public {
        Movie memory Mov = Movie(id,title,director);
        movie[id] = Mov;

    }

     function removeMovie(uint id) public{
        delete movie[id];
     }

     function ViewMovie(uint id) public view returns(string memory,string memory){
        return(movie[id].name , movie[id].Director);
     }
}