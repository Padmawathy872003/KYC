pragma solidity ^0.8.20;

contract KYC {

    struct Client {
        address userID;
        string report_uri;
        bool used;
        uint256 end_date;
    }

    // Mapping: wallet => KYC
    mapping(address => Client) public clientDatabase;

    address[] public clientList;
    address public admin;

    constructor() {
        admin = msg.sender;
    }

    // 🔔 EVENTS
    event NewClient(address indexed userID, string report_uri);
    
    function registerKYC(string memory report_uri) public returns (bool) {

        require(!clientDatabase[msg.sender].used, "KYC already exists");

        clientDatabase[msg.sender] = Client({
            userID: msg.sender,
            report_uri: report_uri,
            used: true,
            end_date: block.timestamp + 365 days
        });

        clientList.push(msg.sender);

        emit NewClient(msg.sender, report_uri);

        return true;
    }

    // 🔍 GET USER KYC
    function getMyKYC() public view returns (
        address,
        string memory,
        bool,
        uint256
    ) {
        Client memory c = clientDatabase[msg.sender];
        return (c.userID, c.report_uri, c.used, c.end_date);
    }
}