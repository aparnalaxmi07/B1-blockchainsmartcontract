// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract MessageBoard {

    struct Message {
        address sender;
        string text;
        uint256 timestamp;
    }

    Message[] public messages;

    event MessagePosted(address indexed sender, string text, uint256 timestamp);

    function postMessage(string calldata _text) external {
        require(bytes(_text).length > 0, "Message cannot be empty");

        messages.push(
            Message({
                sender: msg.sender,
                text: _text,
                timestamp: block.timestamp
            })
        );

        emit MessagePosted(msg.sender, _text, block.timestamp);
    }

    function getMessageCount() external view returns (uint256) {
        return messages.length;
    }

    function getMessage(uint256 index) external view returns (address, string memory, uint256) {
        require(index < messages.length, "Invalid index");

        Message memory msgData = messages[index];
        return (msgData.sender, msgData.text, msgData.timestamp);
    }
}
