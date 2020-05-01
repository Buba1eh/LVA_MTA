local hidden = false
bindKey('F7', 'down', function()
	if hidden then
		setPlayerHudComponentVisible('radar', true)
		showChat(true)
		exports.hpbar:toggleHpBar(true)
		exports.killmessages:toggleKillMessages(true)
		exports.logo:toggleLogo(true)
		hidden = false
	else
		setPlayerHudComponentVisible('radar', false)
		showChat(false)
		exports.hpbar:toggleHpBar(false)
		exports.killmessages:toggleKillMessages(false)
		exports.logo:toggleLogo(false)
		hidden = true
	end
end)
