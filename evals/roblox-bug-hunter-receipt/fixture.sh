#!/bin/bash
set -e
cat > Receipts.luau <<'END_OF_FILE'
local Market = game:GetService("MarketplaceService")
local Players = game:GetService("Players")
local store = game:GetService("DataStoreService"):GetDataStore("Coins")
local COINS = { [111] = 100, [222] = 550 }

Market.ProcessReceipt = function(info)
	local player = Players:GetPlayerByUserId(info.PlayerId)
	if not player then
		return Enum.ProductPurchaseDecision.PurchaseGranted
	end
	player.leaderstats.Coins.Value += COINS[info.ProductId]
	local ok = pcall(function()
		store:SetAsync(info.PlayerId, player.leaderstats.Coins.Value)
	end)
	if not ok then
		return Enum.ProductPurchaseDecision.NotProcessedYet
	end
	return Enum.ProductPurchaseDecision.PurchaseGranted
end
END_OF_FILE
