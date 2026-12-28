#!/bin/bash
set -e
cat > ShopUI.client.luau <<'END_OF_FILE'
local gui = Instance.new("ScreenGui", game.Players.LocalPlayer.PlayerGui)
local main = Instance.new("Frame", gui)
main.Size = UDim2.new(0, 600, 0, 400)
main.Position = UDim2.new(0.5, -300, 0.5, -200)
main.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
Instance.new("UICorner", main).CornerRadius = UDim.new(0, 12)
local title = Instance.new("TextLabel", main)
title.Text = "🛒 Welcome to the Shop!"
title.Font = Enum.Font.Gotham
title.TextColor3 = Color3.fromRGB(200, 200, 200)
title.Size = UDim2.new(1, 0, 0, 50)
title.BackgroundTransparency = 1
for i, name in { "⚔️ Epic Sword", "🛡️ Legendary Shield", "🧪 Magic Potion" } do
	local card = Instance.new("TextButton", main)
	card.Text = name
	card.Font = Enum.Font.Gotham
	card.Size = UDim2.new(0, 180, 0, 250)
	card.Position = UDim2.new(0, 10 + (i - 1) * 195, 0, 70)
	card.BackgroundColor3 = Color3.fromRGB(88, 101, 242)
	card.TextColor3 = Color3.new(1, 1, 1)
	Instance.new("UICorner", card).CornerRadius = UDim.new(0, 12)
end
END_OF_FILE
