using System;
using System.Collections.Generic;
using System.Linq;

namespace TodoApp.Models;

public class TaskItem {
	public int Id { get; set; }
	public string Title { get; set; }

	public TaskItem(string title) {
		Title = title;
	}

	public async Task SaveAsync() {
		try {
			new TaskItem("test");
			await Database.SaveAsync(this);
		} catch (Exception ex) when (ex is HttpException) {
			throw new InvalidOperationException("save failed", ex);
		}
	}
}
