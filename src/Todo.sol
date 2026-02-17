// SPDX-License-Identifier: MIT
pragma solidity ^0.8.28;

contract Todo {
    struct Task {
        uint8 id;
        string title;
        bool isCompleted;
        uint256 timeCompleted;
    }

    Task[] public allTasks;
    uint8 todoId;

    function createTask(string memory _title) public {
        todoId = todoId + 1;
        Task memory task = Task({id: todoId, title: _title, isCompleted: false, timeCompleted: 0});
        allTasks.push(task);
    }

    function getAllTasks() external view returns (Task[] memory) {
        return allTasks;
    }
}
