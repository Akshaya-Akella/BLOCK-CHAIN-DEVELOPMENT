// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract Voting {
    struct Candidate {
        string name;
        uint voteCount;
    }

    address public owner;
    bool public votingOpen;
    uint public totalVotes;

    mapping(address => bool) public voters;
    Candidate[] public candidates;

    event Voted(address indexed voter, uint indexed candidateIndex, string candidateName);
    event VotingClosed(string winnerName, uint winningVoteCount);

    modifier onlyOwner() {
        require(msg.sender == owner, "Only owner can call this.");
        _;
    }

    modifier votingIsOpen() {
        require(votingOpen, "Voting is not open.");
        _;
    }

    constructor(string[] memory candidateNames) {
        require(candidateNames.length > 0, "Need at least one candidate.");
        owner = msg.sender;
        votingOpen = true;

        for (uint i = 0; i < candidateNames.length; i++) {
            candidates.push(Candidate(candidateNames[i], 0));
        }
    }

    function vote(uint candidateIndex) public votingIsOpen {
        require(!voters[msg.sender], "Already voted.");
        require(candidateIndex < candidates.length, "Invalid candidate.");

        voters[msg.sender] = true;
        candidates[candidateIndex].voteCount++;
        totalVotes++;

        emit Voted(msg.sender, candidateIndex, candidates[candidateIndex].name);
    }

    function closeVoting() public onlyOwner votingIsOpen {
        votingOpen = false;
        (string memory winnerName, uint winnerVotes, ) = getWinner();
        emit VotingClosed(winnerName, winnerVotes);
    }

    // Returns the winner. If there's a tie, isTie will be true and winnerName
    // will be the first tied candidate found (caller can check isTie to decide
    // how to handle it, e.g. show all tied candidates via getAllCandidates()).
    function getWinner() public view returns (string memory winnerName, uint winnerVoteCount, bool isTie) {
        require(candidates.length > 0, "No candidates.");
        require(totalVotes > 0, "No votes cast yet.");

        uint winningVoteCount = 0;
        uint winnerIndex = 0;
        bool tie = false;

        for (uint i = 0; i < candidates.length; i++) {
            if (candidates[i].voteCount > winningVoteCount) {
                winningVoteCount = candidates[i].voteCount;
                winnerIndex = i;
                tie = false;
            } else if (candidates[i].voteCount == winningVoteCount && winningVoteCount > 0) {
                tie = true;
            }
        }

        winnerName = candidates[winnerIndex].name;
        winnerVoteCount = winningVoteCount;
        isTie = tie;
    }

    function getCandidate(uint index) public view returns (string memory name, uint voteCount) {
        require(index < candidates.length, "Invalid candidate.");
        name = candidates[index].name;
        voteCount = candidates[index].voteCount;
    }

    function getCandidateCount() public view returns (uint) {
        return candidates.length;
    }

    function getAllCandidates() public view returns (string[] memory names, uint[] memory voteCounts) {
        uint len = candidates.length;
        names = new string[](len);
        voteCounts = new uint[](len);
        for (uint i = 0; i < len; i++) {
            names[i] = candidates[i].name;
            voteCounts[i] = candidates[i].voteCount;
        }
    }

    function hasVoted(address voter) public view returns (bool) {
        return voters[voter];
    }
}
this code ok for project 3?