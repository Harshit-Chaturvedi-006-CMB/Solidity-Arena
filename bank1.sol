// SPDX-License-Identifier: GPL-3.0
pragma solidity >=0.8.2 <0.9.0;


contract bank{
    event log(string,string ,address);
    
struct userData{
    string userName;
    address userAdress;
}

mapping (uint => userData) user;

address[] accounts;


    string admin;
    address adminadress;
    constructor(string memory name){
        admin = name;
        adminadress = msg.sender;

    }

    receive() external payable { }

    function addAccount(string memory n,uint i) public returns(string memory,string memory){
      bool duplicate = CheckExist();
      require(!duplicate,"Account Exists");
      user[i] = userData({userName : n,userAdress : msg.sender});
      accounts.push(msg.sender);
      emit log("Account Added",n,msg.sender);
  return("Account added successfully",n);
    }

    function CheckExist() public view returns(bool){
        // bool val = false;
        for(uint i = 0;i < accounts.length;i++){
   if(msg.sender == accounts[i]){
    return true;
        }else{
            // val = false;
            continue;
        }
        
    }
    return false;
    }

    function getMyDetails(uint _id) public view returns(userData memory){
        return user[_id];
    }


    function Send_All_To_Admin() public payable {
    require(msg.value > 0, "Send some ETH");

    (bool success, ) = payable(this).call{value: msg.value}("");
    require(success, "Transfer failed");
}
    

function Transfer(uint _id) public payable returns(string memory,uint){
    uint fees;
    fees = msg.value*10/100;
    (bool success,) = payable(user[_id].userAdress).call{value:msg.value-fees}('');
    (bool sucess2,) = payable(this).call{value:fees}('');
    require(sucess2,"can't perform the task");
    require(success,"Transfer failed");
    require(msg.value < msg.sender.balance,"Insufficient Balance");
    return("Transaction Successfull fee deducted",fees);
}

function Donate() public payable returns(string memory,uint){
    (bool success,) = payable(this).call{value:msg.value}('');
    require(success,"Transfer failed");
    return("thank You For Your Donation of amount",msg.value);
}


function getID() private view returns(uint){
    for(uint i  =0;i<accounts.length;i++){
        if(msg.sender == accounts[i]){
            return i;
        }
        
    }
    return(1000);
}

function deleteAccount()public returns(string memory){
    uint id = getID();
    require(id != 1000,"Couldn't find your account");
    delete user[id];
    return("Account deleted successfully");

}
}