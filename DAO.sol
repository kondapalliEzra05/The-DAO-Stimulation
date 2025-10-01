contract DAO {

    mapping(address => uint) public balances;



    function deposit() public payable {

        balances[msg.sender] += msg.value;

    }



    function withdraw() public {

        uint amount = balances[msg.sender];

        require(amount > 0, "No balance to withdraw");



        // FLAW: State update is AFTER the external call

        (bool sent, ) = msg.sender.call{value: amount}("");

        require(sent, "Failed to send Ether");



        balances[msg.sender] = 0; // This line runs too late!

    }

}