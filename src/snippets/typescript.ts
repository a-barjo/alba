import { readFile } from "fs/promises";

interface Config {
	host: string;
	port?: number;
	readonly timeout: number;
}

type JsonValue =
	| string
	| number
	| boolean
	| null
	| JsonValue[]
	| { [key: string]: JsonValue };

async function loadConfig(path: string): Promise<Config> {
	const data = await readFile(path, "utf-8");
	return JSON.parse(data) as Config;
}

let x: number = 42;
