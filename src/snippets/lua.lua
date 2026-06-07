-- configuration loader
local json = require("json")

local Config = {}
Config.__index = Config

function Config:new(opts)
	local self = setmetatable({}, Config)
	self.path = opts.path or "config.json"
	self.data = {}
	return self
end

function Config:load()
	local file, err = io.open(self.path, "r")
	if not file then
		error("could not open " .. self.path)
	end
	local content = file:read("*a")
	file:close()
	self.data = json.decode(content)
end

local PI = 3.14
print(PI)
