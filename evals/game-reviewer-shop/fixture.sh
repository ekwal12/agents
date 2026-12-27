#!/bin/bash
set -e
cat > Shop.luau <<'END_OF_FILE'
local RS = game:GetService("ReplicatedStorage")
local Items = require(RS.Shared.Items)
local Data = require(script.Parent.Data)
local Shop = {}

function Shop.buy(player, itemName, amount)
	local profile = Data.profiles[player]
	if not profile then return false end
	if type(itemName) ~= "string" or type(amount) ~= "number" then return false end
	local item = Items[itemName]
	if not item then return false end
	local cost = item.price * amount
	if profile.coins < cost then return false end
	profile.coins -= cost
	profile.inventory[itemName] = (profile.inventory[itemName] or 0) + amount
	return true
end

function Shop.start()
	RS.Remotes.Buy.OnServerInvoke = Shop.buy
end

return Shop
END_OF_FILE
