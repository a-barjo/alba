from dataclasses import dataclass
from typing import Optional
import asyncio

# async task runner with dataclass model

@dataclass
class Task:
	title: str
	done: bool = False

	async def run(self) -> None:
		result = await process(self.title)
		if result is not None:
			raise ValueError("task failed")
		return result

async def main():
	task = Task("learn alba", False)
	await task.run()
	print("done")

asyncio.run(main())
