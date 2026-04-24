// SPDX-License-Identifier: MIT
pragma solidity 0.8.31;

contract AinuTattooingTraditionsRegistry {

    struct TattooTradition {
        string tattooType;          // mouth tattoos, arm tattoos, hand tattoos
        string patterns;            // moreu, aiushi, lineage motifs
        string techniques;          // soot-based pigment, skin stitching, incision
        string symbolism;           // adulthood, protection, marriage, spiritual identity
        string culturalContext;     // rites of passage, clan identity, female lineage
        string historicalNotes;     // Meiji ban, missionary suppression, revival efforts
        address creator;
        uint256 likes;
        uint256 dislikes;
        uint256 createdAt;
    }

    struct TattooInput {
        string tattooType;
        string patterns;
        string techniques;
        string symbolism;
        string culturalContext;
        string historicalNotes;
    }

    TattooTradition[] public traditions;
    mapping(uint256 => mapping(address => bool)) public hasVoted;

    event TraditionRecorded(uint256 indexed id, string tattooType, address indexed creator);
    event TraditionVoted(uint256 indexed id, bool like, uint256 likes, uint256 dislikes);

    constructor() {
        traditions.push(
            TattooTradition({
                tattooType: "Example (replace manually)",
                patterns: "example",
                techniques: "example",
                symbolism: "example",
                culturalContext: "example",
                historicalNotes: "example",
                creator: address(0),
                likes: 0,
                dislikes: 0,
                createdAt: block.timestamp
            })
        );
    }

    function recordTradition(TattooInput calldata t) external {
        traditions.push(
            TattooTradition({
                tattooType: t.tattooType,
                patterns: t.patterns,
                techniques: t.techniques,
                symbolism: t.symbolism,
                culturalContext: t.culturalContext,
                historicalNotes: t.historicalNotes,
                creator: msg.sender,
                likes: 0,
                dislikes: 0,
                createdAt: block.timestamp
            })
        );

        emit TraditionRecorded(traditions.length - 1, t.tattooType, msg.sender);
    }

    function voteTradition(uint256 id, bool like) external {
        require(id < traditions.length, "Invalid ID");
        require(!hasVoted[id][msg.sender], "Already voted");

        hasVoted[id][msg.sender] = true;
        TattooTradition storage t = traditions[id];

        if (like) t.likes++;
        else t.dislikes++;

        emit TraditionVoted(id, like, t.likes, t.dislikes);
    }

    function totalTraditions() external view returns (uint256) {
        return traditions.length;
    }
}
