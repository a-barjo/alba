package com.example.todo

import kotlinx.coroutines.*
import java.time.LocalDate

// data class with default values
data class Task(
    val id: Long,
    val title: String,
    val isDone: Boolean = false,
    val dueDate: LocalDate? = null,
)

sealed class Result<out T> {
    data class Success<T>(val data: T) : Result<T>()
    data class Error(val message: String) : Result<Nothing>()
}

class TaskRepository {
    suspend fun fetchTasks(): Result<List<Task>> {
        return try {
            val response = api.getTasks()
            Result.Success(response)
        } catch (e: Exception) {
            Result.Error(e.message ?: "unknown error")
        }
    }
}
