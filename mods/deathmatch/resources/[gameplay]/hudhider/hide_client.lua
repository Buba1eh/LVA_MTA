function hideUselessElements()
	setPlayerHudComponentVisible('ammo', false)
	setPlayerHudComponentVisible('area_name', false)
	setPlayerHudComponentVisible('armour', false)
	setPlayerHudComponentVisible('breath', false)
	setPlayerHudComponentVisible('clock', false)
	setPlayerHudComponentVisible('health', false)
	setPlayerHudComponentVisible('money', false)
	setPlayerHudComponentVisible('vehicle_name', false)
	setPlayerHudComponentVisible('weapon', false)
	setPlayerHudComponentVisible('radio', false)
	setPlayerHudComponentVisible('wanted', false)
end
local hidden = false
bindKey('F7', 'down', function()
	if hidden then
		setPlayerHudComponentVisible('radar', true)
		showChat(true)
		exports.hpbar:toggleHpBar(true)
		exports.killmessages:toggleKillMessages(true)
		hidden = false
	else
		setPlayerHudComponentVisible('radar', false)
		showChat(false)
		exports.hpbar:toggleHpBar(false)
		exports.killmessages:toggleKillMessages(false)
		hidden = true
	end
end)
