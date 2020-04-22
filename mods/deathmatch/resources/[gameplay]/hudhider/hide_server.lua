components = {
	"ammo",
	"area_name",
	"armour",
	"breath",
	"clock",
	"health",
	"money",
	"vehicle_name",
	"weapon",
	"radio",
	"wanted"
}
addEventHandler("onPlayerJoin", getRootElement(), function()
	for k, v in ipairs(components) do
		setPlayerHudComponentVisible(source, v, false)
	end
end)
