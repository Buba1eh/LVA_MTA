addEventHandler('onClientResourceStart', getResourceRootElement(getThisResource()), function()
	logo = guiCreateStaticImage(x-500, 10, 500, 250, 'images/logo.png', false)
	toggleLogo(false)
end)

x, y = guiGetScreenSize()
function toggleLogo(state)
	if state then
		guiSetAlpha(logo, 1)	
	else
		guiSetAlpha(logo, 0)
	end
end
