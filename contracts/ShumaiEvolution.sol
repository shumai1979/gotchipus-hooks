// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract ShumaiEvolution {
    string public constant hookType = "EvolutionaryPet";
    uint256 public totalXP;
    uint256 public currentLevel;

    event LevelUp(uint256 newLevel, string rank);
    event XPExchanged(address indexed user, uint256 amount);

    constructor() {
        currentLevel = 1;
    }

    // Função principal que será chamada pelo Gotchi
    function execute(address sender) external {
        totalXP += 10;
        
        // Lógica de Level Up
        uint256 nextLevel = (totalXP / 100) + 1;
        if (nextLevel > currentLevel) {
            currentLevel = nextLevel;
            emit LevelUp(currentLevel, getRank());
        }
        
        emit XPExchanged(sender, 10);
    }

    // Lógica de Rank Dinâmico (como o exemplo do Chameleos)
    function getRank() public view returns (string memory) {
        if (currentLevel >= 10) return "Pharos Legend";
        if (currentLevel >= 5) return "Sentinel";
        if (currentLevel >= 2) return "Explorer";
        return "Newborn";
    }
}
