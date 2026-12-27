#!/bin/bash
set -e
cat > Trade.luau <<'END_OF_FILE'
local Players = game:GetService("Players")
local RS = game:GetService("ReplicatedStorage")
local Data = require(script.Parent.Data)
local Trade = {}
local pending = {}

function Trade.offer(player, target, itemName)
	if typeof(target) ~= "Instance" or not target:IsA("Player") or target == player then return end
	if type(itemName) ~= "string" then return end
	local profile = Data.profiles[player]
	if not profile or (profile.inventory[itemName] or 0) < 1 then return end
	pending[target] = { from = player, item = itemName }
end

function Trade.accept(player)
	local offer = pending[player]
	if not offer then return end
	local from, to = Data.profiles[offer.from], Data.profiles[player]
	if not from or not to then return end
	if (from.inventory[offer.item] or 0) < 1 then return end
	RS.Remotes.TradeAnim:InvokeClient(offer.from)
	from.inventory[offer.item] -= 1
	to.inventory[offer.item] = (to.inventory[offer.item] or 0) + 1
	pending[player] = nil
end

function Trade.start()
	RS.Remotes.Offer.OnServerEvent:Connect(Trade.offer)
	RS.Remotes.Accept.OnServerEvent:Connect(Trade.accept)
	Players.PlayerRemoving:Connect(function(p) pending[p] = nil end)
end

return Trade
END_OF_FILE
cat > Data.luau <<'END_OF_FILE'
local Players = game:GetService("Players")
local store = game:GetService("DataStoreService"):GetDataStore("PlayerData")
local Data = { profiles = {} }

function Data.load(player)
	local ok, saved = pcall(store.GetAsync, store, "p_" .. player.UserId)
	if not ok then
		warn("load failed", saved)
	end
	Data.profiles[player] = saved and ok and saved or { coins = 0, inventory = {} }
end

function Data.save(player)
	local profile = Data.profiles[player]
	if not profile then return end
	local ok, err = pcall(store.SetAsync, store, "p_" .. player.UserId, profile)
	if not ok then warn("save failed", err) end
end

function Data.start()
	Players.PlayerAdded:Connect(Data.load)
	for _, p in Players:GetPlayers() do task.spawn(Data.load, p) end
	Players.PlayerRemoving:Connect(function(p)
		Data.save(p)
		Data.profiles[p] = nil
	end)
	game:BindToClose(function()
		for _, p in Players:GetPlayers() do Data.save(p) end
	end)
end

return Data
END_OF_FILE
