#!/bin/bash
set -e
cat > Heal.server.luau <<'END_OF_FILE'
local Players = game:GetService("Players")
local remote = game:GetService("ReplicatedStorage"):WaitForChild("UseHeal")

local COOLDOWN = 10
local HEAL = 25
local lastUse = {}

remote.OnServerEvent:Connect(function(player)
	local now = os.clock()
	if lastUse[player] and now - lastUse[player] < COOLDOWN then
		return
	end
	local character = player.Character
	local humanoid = character and character:FindFirstChildOfClass("Humanoid")
	if not humanoid or humanoid.Health <= 0 then
		return
	end
	lastUse[player] = now
	humanoid.Health = math.min(humanoid.Health + HEAL, humanoid.MaxHealth)
end)

Players.PlayerRemoving:Connect(function(player)
	lastUse[player] = nil
end)
END_OF_FILE
