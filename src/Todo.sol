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

    function markCompleted(uint8 _id) external {
        for (uint8 i; i < allTasks.length; i++) {
            if (allTasks[i].id == _id) {
                allTasks[i].isCompleted = true;
                allTasks[i].timeCompleted = block.timestamp;
            }
        }
    }

    function updateTitle(uint8 _id, string memory _updatedTitle) external {
        for (uint8 i; i < allTasks.length; i++) {
            if (allTasks[i].id == _id) {
                allTasks[i].title = _updatedTitle;
            }
        }
    }

    function deleteTask(uint8 _id) external {
        for (uint8 i; i < allTasks.length; i++) {
            if (allTasks[i].id == _id) {
                allTasks[i] = allTasks[allTasks.length - 1];
                allTasks.pop();
            }
        }
    }
}
