-- Esc > Options > AddOns > Bag Assistant: the bags' sorting on or off, and
-- whether Auctionator is there for the auction prices.
local _, ns = ...
if ns.off then return end -- the old addon is on (Guard.lua)

local function DB()
	if type(BagAssistantDB) ~= "table" then BagAssistantDB = {} end
	return BagAssistantDB
end

local function Make()
	local f = CreateFrame("Frame")
	f:Hide()
	local head = f:CreateFontString(nil, "ARTWORK", "GameFontNormalLarge")
	head:SetPoint("TOPLEFT", 16, -16)
	head:SetText("Bag Assistant")

	local sort = CreateFrame("CheckButton", nil, f, "UICheckButtonTemplate")
	sort:SetPoint("TOPLEFT", head, "BOTTOMLEFT", -4, -14)
	local label = f:CreateFontString(nil, "ARTWORK", "GameFontHighlight")
	label:SetPoint("LEFT", sort, "RIGHT", 4, 1)
	label:SetText("Bags by price")
	local note = f:CreateFontString(nil, "ARTWORK", "GameFontDisableSmall")
	note:SetPoint("TOPLEFT", label, "BOTTOMLEFT", 0, -4)
	note:SetText("On: the bags sort themselves by section and price. Off: the prices stay, nothing moves.")
	sort:SetScript("OnClick", function(self)
		DB().noBagSort = not self:GetChecked() or nil
	end)

	local ah = f:CreateFontString(nil, "ARTWORK", "GameFontHighlight")
	ah:SetPoint("TOPLEFT", sort, "BOTTOMLEFT", 4, -24)

	f:SetScript("OnShow", function()
		sort:SetChecked(not DB().noBagSort)
		local IsLoaded = (C_AddOns and C_AddOns.IsAddOnLoaded) or IsAddOnLoaded
		local on = IsLoaded and IsLoaded("Auctionator")
		ah:SetText("Auctionator: " .. (on and "|cff66ff66on|r, auction prices shown"
			or "|cffff6060off|r, vendor prices only"))
	end)

	if Settings and Settings.RegisterCanvasLayoutCategory then
		local cat = Settings.RegisterCanvasLayoutCategory(f, "Bag Assistant")
		Settings.RegisterAddOnCategory(cat)
	elseif InterfaceOptions_AddCategory then
		f.name = "Bag Assistant"
		InterfaceOptions_AddCategory(f)
	end
end

local ok, err = pcall(Make)
if not ok and BagAssistant_ReportError then BagAssistant_ReportError("Options", err) end
