function createLoginWindow()
	--Создаем родительское окно
	local X = 0.375
	local Y = 0.375
	local Width = 0.25
	local Height = 0.25
	wdwLogin = guiCreateWindow(X, Y, Width, Height, "Вход", true)
	--Создаем поля для ввода логина и пароля
	X = 0.0825
	Y = 0.2
	Width = 0.25
	Height = 0.25
	guiCreateLabel(X, Y, Width, Height, "Логин:", true, wdwLogin)
	Y = 0.5
	guiCreateLabel(X, Y, Width, Height, "Пароль:", true, wdwLogin)

	X = 0.415
	Y = 0.2
	Width = 0.5
	Height = 0.2
	edtUser = guiCreateEdit(X, Y, Width, Height, "", true, wdwLogin)
	Y = 0.5
	edtPass = guiCreateEdit(X, Y, Width, Height, "", true, wdwLogin)
	guiEditSetMaxLength(edtUser, 50)
	guiEditSetMaxLength(edtPass, 50)

	X = 0.415
	Y = 0.7
	Width = 0.25
	Height = 0.2
	btnLogin = guiCreateButton(X, Y, Width, Height, "Войти", true, wdwLogin)

	guiSetVisible(wdwLogin, false)

	addEventHandler("onClientGUIClick", btnLogin, clientSubmitLogin, false)
end
addEventHandler("onClientResourceStart", getResourceRootElement(), function()
	local localPlayer = getLocalPlayer()
	
	--Authorization background
	setPlayerHudComponentVisible("radar", false)
	fadeCamera(true)
	setCameraTarget(localPlayer)
	setElementPosition(localPlayer, 1833.0, -1397.0, 130.5)
	localPlayer.alpha = 0
	localPlayer.frozen = true

	createLoginWindow()
	outputChatBox("#00FF00Добро пожаловать на LAV MTA:SA", 255, 255, 255, true)
	if(wdwLogin ~= nil) then
		guiSetVisible(wdwLogin, true)
	else
		outputChatBox("#FF0000Ошибка отображения пользовательского интерфейса. Перезайдите", 255, 255, 255, true)
	end
	showCursor(true)
	guiSetInputEnabled(true)
end)
function clientSubmitLogin(button, state)
	if button == 'left' and state == 'up' then
		local username = guiGetText(edtUser)
		local password = guiGetText(edtPass)
		if username ~= '' and password ~= '' then
			triggerServerEvent("submitLogin", getRootElement(), username, password)
		else
			outputChatBox("#FF0000Введите логин и пароль", 255, 255, 255, true)
		end
	end
end
addEvent("onSuccessfulLogin", true)
addEventHandler("onSuccessfulLogin", root, function()
	local localPlayer = getLocalPlayer()
	--removing authorization background
	setPlayerHudComponentVisible("radar", true)
	localPlayer.alpha = 255
	localPlayer.frozen = false
	--hide login interface
	guiSetInputEnabled(false)
	guiSetVisible(wdwLogin, false)
	showCursor(false)
	--show hud components
	exports.hpbar:toggleHpBar(true)
	exports.killmessages:toggleKillMessages(true)
	exports.logo:toggleLogo(true)
end)
