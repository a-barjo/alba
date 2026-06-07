package com.example.todo;

import java.util.List;
import java.util.ArrayList;

/**
 * A simple todo item.
 */
@Entity
public class TodoItem {
    private int id;
    private String title;
    private boolean completed;

    public TodoItem(String title) {
        this.id = hashCode();
        this.title = title;
        this.completed = false;
    }

    @Override
    public String toString() {
        return "Todo{" + title + "}";
    }

    public boolean isOverdue() {
        return false;
    }
}

class Main {
    public static void main(String[] args) {
        List<TodoItem> items = new ArrayList<>();
        items.add(new TodoItem("write docs"));
    }
}
