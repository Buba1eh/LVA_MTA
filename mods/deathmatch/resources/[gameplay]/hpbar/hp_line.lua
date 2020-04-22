--drawing function
function dxDrawRing (posX, posY, radius, width, startAngle, amount, color, postGUI, absoluteAmount, anglesPerLine)
	if (type (posX) ~= "number") or (type (posY) ~= "number") or (type (startAngle) ~= "number") or (type (amount) ~= "number") then
		return false
	end
	
	if absoluteAmount then
		stopAngle = amount + startAngle
	else
		stopAngle = (amount * 360) + startAngle
	end
	
	anglesPerLine = type (anglesPerLine) == "number" and anglesPerLine or 1
	radius = type (radius) == "number" and radius or 50
	width = type (width) == "number" and width or 5
	color = color or tocolor (255, 255, 255, 255)
	postGUI = type (postGUI) == "boolean" and postGUI or false
	absoluteAmount = type (absoluteAmount) == "boolean" and absoluteAmount or false
	
	for i = startAngle, stopAngle, anglesPerLine do
		local startX = math.cos (math.rad (i)) * (radius - width)
		local startY = math.sin (math.rad (i)) * (radius - width)
		local endX = math.cos (math.rad (i)) * (radius + width)
		local endY = math.sin (math.rad (i)) * (radius + width)
		dxDrawLine (startX + posX, startY + posY, endX + posX, endY + posY, color, width, postGUI)
	end
	return math.floor ((stopAngle - startAngle)/anglesPerLine)
end

local sX, sY = guiGetScreenSize()
local offsetX = sX/7.4

function drawHpLine()
	dxDrawRing(offsetX, sY-offsetX/1.23, sX*0.105, 14, 139, 101, tocolor(0, 0, 0), false, true, 0.5)
	dxDrawRing(offsetX, sY-offsetX/1.23, sX*0.105, 8, 140, getElementHealth(localPlayer)-1, tocolor(255, 0, 0), false, true, 0.5)
end
addEventHandler("onClientRender", root, drawHpLine)

function toggleHpBar(show)
	if show then
		addEventHandler("onClientRender", root, drawHpLine)
	else
		removeEventHandler("onClientRender", root, drawHpLine)
	end
	return true
end
