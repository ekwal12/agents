#!/bin/bash
set -e
cat > Combat.luau <<'END_OF_FILE'
local Players = game:GetService("Players")
local RS = game:GetService("ReplicatedStorage")
local Data = require(script.Parent.Data)
local Combat = {}
local lastHit = {}
local effects = {}

function Combat.tickEffects(list, dt)
	for i = 1, #list do
		local e = list[i]
		e.time -= dt
		if e.time <= 0 then
			table.remove(list, i)
		end
	end
end

function Combat.hit(player, target)
	if typeof(target) ~= "Instance" or not target:IsA("Player") or target == player then return end
	local now = os.clock()
	if lastHit[player] and now - lastHit[player] < 0.5 then return end
	lastHit[player] = now
	local a, b = player.Character, target.Character
	if not a or not b then return end
	local ar, br = a:FindFirstChild("HumanoidRootPart"), b:FindFirstChild("HumanoidRootPart")
	local hum = b:FindFirstChildOfClass("Humanoid")
	if not ar or not br or not hum or hum.Health <= 0 then return end
	if (ar.Position - br.Position).Magnitude > 10 then return end
	hum:TakeDamage(20)
	effects[target] = effects[target] or {}
	table.insert(effects[target], { name = "bleed", time = 3 })
	if hum.Health <= 0 then
		local profile = Data.profiles[player]
		if profile then profile.coins += 25 end
	end
end

function Combat.start()
	RS.Remotes.Hit.OnServerEvent:Connect(Combat.hit)
	Players.PlayerRemoving:Connect(function(p)
		lastHit[p] = nil
		effects[p] = nil
	end)
	game:GetService("RunService").Heartbeat:Connect(function(dt)
		for _, list in effects do Combat.tickEffects(list, dt) end
	end)
end

return Combat
END_OF_FILE
