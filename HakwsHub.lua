--// HAKWS HUB 💎
--// Diamond Edition
--// LocalScript
--// StarterPlayer > StarterPlayerScripts

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")

local Player = Players.LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui")

------------------------------------------------------------
-- CONFIGURACIÓN
------------------------------------------------------------

local STAGE_COUNT = 10

local FLY_SPEED = 300

local ARRIVAL_DISTANCE = 4

local STAGE_Y_OFFSET = -5

local PLATFORM_OFFSET_Y = -52

local PLATFORM_FLIGHT_HEIGHT = 5

local PLATFORM_CHECK_HEIGHT = 10

local RESET_DELAY = 0.5

local RESPAWN_DELAY = 0.75

------------------------------------------------------------
-- PLATAFORMAS
------------------------------------------------------------

local PLATFORM_SIZE =
	Vector3.new(50, 0.5, 50)

------------------------------------------------------------
-- STAGES
------------------------------------------------------------

local STAGES = {

	Vector3.new(
		26.22064971923828,
		75.28422546386719,
		-221.49949645996094
	),

	Vector3.new(
		26.22064971923828,
		75.28422546386719,
		-721.49951171875
	),

	Vector3.new(
		26.22064971923828,
		75.28422546386719,
		-1221.49951171875
	),

	Vector3.new(
		26.22064971923828,
		75.28422546386719,
		-1721.49951171875
	),

	Vector3.new(
		26.22064971923828,
		75.28422546386719,
		-2221.49951171875
	),

	Vector3.new(
		26.22064971923828,
		75.28422546386719,
		-2721.49951171875
	),

	Vector3.new(
		26.22064971923828,
		75.28422546386719,
		-3221.49951171875
	),

	Vector3.new(
		26.22064971923828,
		75.28422546386719,
		-3721.49951171875
	),

	Vector3.new(
		26.22064971923828,
		75.28422546386719,
		-4221.49951171875
	),

	Vector3.new(
		26.22064971923828,
		75.28422546386719,
		-4721.49951171875
	),

}

------------------------------------------------------------
-- ESTADO
------------------------------------------------------------

local farming = false
local farmRunning = false

local currentStage = 0
local cycles = 0

local character
local humanoid
local root

------------------------------------------------------------
-- COLISIONES
------------------------------------------------------------

local originalCollisionStates = {}

------------------------------------------------------------
-- COLORES DIAMOND
------------------------------------------------------------

local DIAMOND_BLUE =
	Color3.fromRGB(
		0,
		150,
		255
	)

local DIAMOND_LIGHT =
	Color3.fromRGB(
		100,
		210,
		255
	)

local DARK =
	Color3.fromRGB(
		8,
		10,
		16
	)

local DARK_2 =
	Color3.fromRGB(
		15,
		20,
		28
	)

local DARK_3 =
	Color3.fromRGB(
		25,
		32,
		42
	)

local WHITE =
	Color3.fromRGB(
		245,
		250,
		255
	)

------------------------------------------------------------
-- GUI PRINCIPAL
------------------------------------------------------------

local gui =
	Instance.new("ScreenGui")

gui.Name =
	"HakwsHub"

gui.ResetOnSpawn =
	false

gui.ZIndexBehavior =
	Enum.ZIndexBehavior.Sibling

gui.Parent =
	PlayerGui

------------------------------------------------------------
-- INTRO
------------------------------------------------------------

task.spawn(function()

	local introGui =
		Instance.new("ScreenGui")

	introGui.Name =
		"HakwsDiamondIntro"

	introGui.ResetOnSpawn =
		false

	introGui.IgnoreGuiInset =
		true

	introGui.DisplayOrder =
		9999

	introGui.ZIndexBehavior =
		Enum.ZIndexBehavior.Global

	introGui.Parent =
		PlayerGui

	--------------------------------------------------------
	-- FONDO
	--------------------------------------------------------

	local background =
		Instance.new("Frame")

	background.Size =
		UDim2.fromScale(
			1,
			1
		)

	background.BackgroundColor3 =
		Color3.fromRGB(
			0,
			0,
			0
		)

	background.BorderSizePixel =
		0

	background.ZIndex =
		1

	background.Parent =
		introGui

	--------------------------------------------------------
	-- CONTENEDOR
	--------------------------------------------------------

	local container =
		Instance.new("Frame")

	container.AnchorPoint =
		Vector2.new(
			0.5,
			0.5
		)

	container.Position =
		UDim2.fromScale(
			0.5,
			0.5
		)

	container.Size =
		UDim2.fromScale(
			0.9,
			0.45
		)

	container.BackgroundTransparency =
		1

	container.ZIndex =
		5

	container.Parent =
		introGui

	--------------------------------------------------------
	-- HAKWS
	--------------------------------------------------------

	local hakws =
		Instance.new("TextLabel")

	hakws.AnchorPoint =
		Vector2.new(
			0.5,
			0.5
		)

	hakws.Position =
		UDim2.fromScale(
			0.5,
			0.25
		)

	hakws.Size =
		UDim2.fromScale(
			0.9,
			0.35
		)

	hakws.BackgroundTransparency =
		1

	hakws.Text =
		"💎Hakws💎"

	hakws.TextColor3 =
		WHITE

	hakws.TextScaled =
		true

	hakws.Font =
		Enum.Font.GothamBlack

	hakws.ZIndex =
		10

	hakws.Parent =
		container

	local titleStroke =
		Instance.new("UIStroke")

	titleStroke.Color =
		DIAMOND_BLUE

	titleStroke.Thickness =
		2

	titleStroke.Transparency =
		0.2

	titleStroke.Parent =
		hakws

	--------------------------------------------------------
	-- TEXTO
	--------------------------------------------------------

	local loadingText =
		Instance.new("TextLabel")

	loadingText.AnchorPoint =
		Vector2.new(
			0.5,
			0.5
		)

	loadingText.Position =
		UDim2.fromScale(
			0.5,
			0.58
		)

	loadingText.Size =
		UDim2.fromScale(
			0.8,
			0.12
		)

	loadingText.BackgroundTransparency =
		1

	loadingText.Text =
		"CARGANDO HAKWS HUB..."

	loadingText.TextColor3 =
		DIAMOND_LIGHT

	loadingText.TextScaled =
		true

	loadingText.Font =
		Enum.Font.GothamBold

	loadingText.ZIndex =
		10

	loadingText.Parent =
		container

	--------------------------------------------------------
	-- CONTENEDOR BARRA
	--------------------------------------------------------

	local barContainer =
		Instance.new("Frame")

	barContainer.AnchorPoint =
		Vector2.new(
			0.5,
			0.5
		)

	barContainer.Position =
		UDim2.fromScale(
			0.5,
			0.78
		)

	barContainer.Size =
		UDim2.fromScale(
			0.85,
			0.13
		)

	barContainer.BackgroundColor3 =
		Color3.fromRGB(
			15,
			20,
			30
		)

	barContainer.BorderSizePixel =
		0

	barContainer.ZIndex =
		10

	barContainer.Parent =
		container

	local barCorner =
		Instance.new("UICorner")

	barCorner.CornerRadius =
		UDim.new(
			0,
			12
		)

	barCorner.Parent =
		barContainer

	local barStroke =
		Instance.new("UIStroke")

	barStroke.Color =
		DIAMOND_BLUE

	barStroke.Thickness =
		2

	barStroke.Transparency =
		0.15

	barStroke.Parent =
		barContainer

	--------------------------------------------------------
	-- PROGRESO
	--------------------------------------------------------

	local progress =
		Instance.new("Frame")

	progress.Size =
		UDim2.new(
			0,
			0,
			1,
			0
		)

	progress.BackgroundColor3 =
		DIAMOND_BLUE

	progress.BorderSizePixel =
		0

	progress.ClipsDescendants =
		true

	progress.ZIndex =
		11

	progress.Parent =
		barContainer

	local progressCorner =
		Instance.new("UICorner")

	progressCorner.CornerRadius =
		UDim.new(
			0,
			12
		)

	progressCorner.Parent =
		progress

	--------------------------------------------------------
	-- GRADIENTE
	--------------------------------------------------------

	local gradient =
		Instance.new("UIGradient")

	gradient.Rotation =
		90

	gradient.Color =
		ColorSequence.new({

			ColorSequenceKeypoint.new(
				0,
				Color3.fromRGB(
					0,
					80,
					190
				)
			),

			ColorSequenceKeypoint.new(
				0.5,
				Color3.fromRGB(
					70,
					200,
					255
				)
			),

			ColorSequenceKeypoint.new(
				1,
				Color3.fromRGB(
					0,
					80,
					190
				)
			)

		})

	gradient.Parent =
		progress

	--------------------------------------------------------
	-- DIAMANTES DE LA BARRA
	--------------------------------------------------------

	local diamondHolder =
		Instance.new("Frame")

	diamondHolder.Size =
		UDim2.fromScale(
			1,
			1
		)

	diamondHolder.BackgroundTransparency =
		1

	diamondHolder.ClipsDescendants =
		true

	diamondHolder.ZIndex =
		12

	diamondHolder.Parent =
		progress

	for i = 1, 18 do

		local diamond =
			Instance.new("TextLabel")

		diamond.AnchorPoint =
			Vector2.new(
				0.5,
				0.5
			)

		diamond.Position =
			UDim2.new(
				0,
				(i - 1) * 42,
				0.5,
				0
			)

		diamond.Size =
			UDim2.fromOffset(
				23,
				23
			)

		diamond.BackgroundTransparency =
			1

		diamond.Text =
			"◇"

		diamond.TextColor3 =
			Color3.fromRGB(
				190,
				240,
				255
			)

		diamond.TextTransparency =
			0.25

		diamond.TextScaled =
			true

		diamond.Font =
			Enum.Font.GothamBold

		diamond.Rotation =
			45

		diamond.ZIndex =
			13

		diamond.Parent =
			diamondHolder

	end

	--------------------------------------------------------
	-- PORCENTAJE
	--------------------------------------------------------

	local percentage =
		Instance.new("TextLabel")

	percentage.AnchorPoint =
		Vector2.new(
			0.5,
			0.5
		)

	percentage.Position =
		UDim2.fromScale(
			0.5,
			0.93
		)

	percentage.Size =
		UDim2.fromScale(
			0.5,
			0.12
		)

	percentage.BackgroundTransparency =
		1

	percentage.Text =
		"0%"

	percentage.TextColor3 =
		WHITE

	percentage.TextScaled =
		true

	percentage.Font =
		Enum.Font.GothamBold

	percentage.ZIndex =
		10

	percentage.Parent =
		container

	--------------------------------------------------------
	-- BRILLITOS
	--------------------------------------------------------

	local function createSparkle()

		local sparkle =
			Instance.new("TextLabel")

		sparkle.AnchorPoint =
			Vector2.new(
				0.5,
				0.5
			)

		sparkle.Position =
			UDim2.fromScale(
				math.random(
					5,
					95
				) / 100,

				math.random(
					5,
					95
				) / 100
			)

		sparkle.Size =
			UDim2.fromOffset(
				math.random(
					12,
					30
				),

				math.random(
					12,
					30
				)
			)

		sparkle.BackgroundTransparency =
			1

		sparkle.Text =
			"✦"

		sparkle.TextColor3 =
			DIAMOND_LIGHT

		sparkle.TextScaled =
			true

		sparkle.Font =
			Enum.Font.GothamBlack

		sparkle.ZIndex =
			40

		sparkle.Parent =
			introGui

		task.spawn(function()

			local start =
				os.clock()

			while
				sparkle.Parent
				and
				os.clock() - start
				<
				0.45
			do

				local alpha =
					(
						os.clock()
						-
						start
					)
					/
					0.45

				sparkle.TextTransparency =
					alpha

				sparkle.Size =
					UDim2.fromOffset(
						15 + alpha * 25,
						15 + alpha * 25
					)

				task.wait()

			end

			if sparkle.Parent then
				sparkle:Destroy()
			end

		end)

	end

	task.spawn(function()

		while
			introGui.Parent
		do

			createSparkle()

			task.wait(
				math.random(
					8,
					18
				) / 100
			)

		end

	end)

	--------------------------------------------------------
	-- GOK
	--------------------------------------------------------

	local function createGok()

		local gok =
			Instance.new("TextLabel")

		gok.AnchorPoint =
			Vector2.new(
				0.5,
				0.5
			)

		gok.Position =
			UDim2.fromScale(
				math.random(
					3,
					97
				) / 100,

				math.random(
					5,
					95
				) / 100
			)

		gok.Size =
			UDim2.fromOffset(
				math.random(
					50,
					140
				),

				math.random(
					30,
					70
				)
			)

		gok.BackgroundTransparency =
			1

		gok.Text =
			"GOK"

		gok.TextColor3 =
			WHITE

		gok.TextStrokeColor3 =
			Color3.fromRGB(
				0,
				100,
				180
			)

		gok.TextStrokeTransparency =
			0

		gok.TextSize =
			math.random(
				18,
				45
			)

		gok.Font =
			Enum.Font.GothamBlack

		gok.Rotation =
			math.random(
				-30,
				30
			)

		gok.ZIndex =
			30

		gok.Parent =
			introGui

		task.delay(
			math.random(
				10,
				30
			) / 100,

			function()

				if gok.Parent then
					gok:Destroy()
				end

			end
		)

	end

	--------------------------------------------------------
	-- CARGA 10 SEGUNDOS
	--------------------------------------------------------

	local startTime =
		os.clock()

	while
		introGui.Parent
		and
		os.clock() - startTime
		<
		10
	do

		local elapsed =
			os.clock()
			-
			startTime

		local amount =
			math.clamp(
				elapsed / 10,
				0,
				1
			)

		progress.Size =
			UDim2.new(
				amount,
				0,
				1,
				0
			)

		percentage.Text =
			tostring(
				math.floor(
					amount * 100
				)
			)
			..
			"%"

		----------------------------------------------------
		-- 0 → 4 HAKWS
		----------------------------------------------------

		if elapsed < 4 then

			hakws.Visible =
				true

			loadingText.Text =
				"CARGANDO HAKWS HUB..."

		----------------------------------------------------
		-- 4 → 10 GOK
		----------------------------------------------------

		else

			hakws.Visible =
				false

			loadingText.Text =
				"GOK GOK GOK GOK GOK..."

			local gokElapsed =
				elapsed - 4

			local gokProgress =
				math.clamp(
					gokElapsed / 6,
					0,
					1
				)

			local amountGok =
				math.floor(
					1
					+
					gokProgress * 5
				)

			for i = 1, amountGok do
				createGok()
			end

		end

		task.wait(
			0.06
		)

	end

	--------------------------------------------------------
	-- 100%
	--------------------------------------------------------

	progress.Size =
		UDim2.new(
			1,
			0,
			1,
			0
		)

	percentage.Text =
		"100%"

	--------------------------------------------------------
	-- GOK FINAL
	--------------------------------------------------------

	for i = 1, 30 do
		createGok()
	end

	task.wait(
		0.18
	)

	if introGui.Parent then
		introGui:Destroy()
	end

end)

------------------------------------------------------------
-- BOTÓN FLOTANTE
------------------------------------------------------------

local floatButton =
	Instance.new("TextButton")

floatButton.Name =
	"OpenButton"

floatButton.Size =
	UDim2.fromOffset(
		50,
		50
	)

floatButton.Position =
	UDim2.new(
		0,
		15,
		0.5,
		-25
	)

floatButton.BackgroundColor3 =
	DARK_2

floatButton.TextColor3 =
	WHITE

floatButton.Text =
	"💎"

floatButton.TextSize =
	23

floatButton.Font =
	Enum.Font.GothamBold

floatButton.ZIndex =
	100

floatButton.Parent =
	gui

local floatCorner =
	Instance.new("UICorner")

floatCorner.CornerRadius =
	UDim.new(
		1,
		0
	)

floatCorner.Parent =
	floatButton

local floatStroke =
	Instance.new("UIStroke")

floatStroke.Color =
	DIAMOND_BLUE

floatStroke.Thickness =
	2

floatStroke.Parent =
	floatButton

------------------------------------------------------------
-- ANIMACIÓN BOTÓN
------------------------------------------------------------

task.spawn(function()

	while
		floatButton.Parent
	do

		local pulse =
			(math.sin(
				os.clock() * 3
			) + 1) / 2

		floatStroke.Transparency =
			0.1
			+
			pulse * 0.45

		task.wait(
			0.04
		)

	end

end)

------------------------------------------------------------
-- PANEL
------------------------------------------------------------

local panel =
	Instance.new("Frame")

panel.Name =
	"MainPanel"

panel.Size =
	UDim2.fromOffset(
		285,
		220
	)

panel.Position =
	UDim2.new(
		0,
		75,
		0.5,
		-110
	)

panel.BackgroundColor3 =
	DARK

panel.BorderSizePixel =
	0

panel.Parent =
	gui

local panelCorner =
	Instance.new("UICorner")

panelCorner.CornerRadius =
	UDim.new(
		0,
		12
	)

panelCorner.Parent =
	panel

local panelStroke =
	Instance.new("UIStroke")

panelStroke.Color =
	DIAMOND_BLUE

panelStroke.Thickness =
	1.5

panelStroke.Transparency =
	0.2

panelStroke.Parent =
	panel

------------------------------------------------------------
-- HEADER
------------------------------------------------------------

local header =
	Instance.new("Frame")

header.Size =
	UDim2.new(
		1,
		0,
		0,
		58
	)

header.BackgroundColor3 =
	DARK_3

header.BorderSizePixel =
	0

header.Parent =
	panel

local headerCorner =
	Instance.new("UICorner")

headerCorner.CornerRadius =
	UDim.new(
		0,
		12
	)

headerCorner.Parent =
	header

------------------------------------------------------------
-- LÍNEA AZUL
------------------------------------------------------------

local headerLine =
	Instance.new("Frame")

headerLine.Size =
	UDim2.new(
		1,
		0,
		0,
		2
	)

headerLine.Position =
	UDim2.new(
		0,
		0,
		1,
		-2
	)

headerLine.BackgroundColor3 =
	DIAMOND_BLUE

headerLine.BorderSizePixel =
	0

headerLine.Parent =
	header

------------------------------------------------------------
-- TÍTULO
------------------------------------------------------------

local title =
	Instance.new("TextLabel")

title.Size =
	UDim2.new(
		1,
		0,
		0,
		32
	)

title.Position =
	UDim2.fromOffset(
		0,
		3
	)

title.BackgroundTransparency =
	1

title.Text =
	"💎 Hakws Hub 💎"

title.TextColor3 =
	WHITE

title.TextSize =
	20

title.Font =
	Enum.Font.GothamBold

title.Parent =
	header

local titleStroke =
	Instance.new("UIStroke")

titleStroke.Color =
	DIAMOND_BLUE

titleStroke.Thickness =
	0.7

titleStroke.Transparency =
	0.35

titleStroke.Parent =
	title

------------------------------------------------------------
-- SUBTÍTULO
------------------------------------------------------------

local subtitle =
	Instance.new("TextLabel")

subtitle.Size =
	UDim2.new(
		1,
		0,
		0,
		20
	)

subtitle.Position =
	UDim2.fromOffset(
		0,
		34
	)

subtitle.BackgroundTransparency =
	1

subtitle.Text =
	"Potentemente 😎"

subtitle.TextColor3 =
	DIAMOND_LIGHT

subtitle.TextSize =
	12

subtitle.Font =
	Enum.Font.Gotham

subtitle.Parent =
	header

------------------------------------------------------------
-- STAGE
------------------------------------------------------------

local stageLabel =
	Instance.new("TextLabel")

stageLabel.Size =
	UDim2.new(
		1,
		-20,
		0,
		25
	)

stageLabel.Position =
	UDim2.fromOffset(
		10,
		68
	)

stageLabel.BackgroundTransparency =
	1

stageLabel.TextColor3 =
	WHITE

stageLabel.TextXAlignment =
	Enum.TextXAlignment.Left

stageLabel.Text =
	"Stage 0/10"

stageLabel.TextSize =
	15

stageLabel.Font =
	Enum.Font.Gotham

stageLabel.Parent =
	panel

------------------------------------------------------------
-- CICLOS
------------------------------------------------------------

local cycleLabel =
	Instance.new("TextLabel")

cycleLabel.Size =
	UDim2.new(
		1,
		-20,
		0,
		25
	)

cycleLabel.Position =
	UDim2.fromOffset(
		10,
		93
	)

cycleLabel.BackgroundTransparency =
	1

cycleLabel.TextColor3 =
	WHITE

cycleLabel.TextXAlignment =
	Enum.TextXAlignment.Left

cycleLabel.Text =
	"✦ Ciclos: 0"

cycleLabel.TextSize =
	15

cycleLabel.Font =
	Enum.Font.Gotham

cycleLabel.Parent =
	panel

------------------------------------------------------------
-- BOTONES
------------------------------------------------------------

local function makeButton(text, y)

	local button =
		Instance.new("TextButton")

	button.Size =
		UDim2.new(
			1,
			-20,
			0,
			42
		)

	button.Position =
		UDim2.fromOffset(
			10,
			y
		)

	button.BackgroundColor3 =
		DARK_3

	button.BorderSizePixel =
		0

	button.TextColor3 =
		WHITE

	button.Text =
		text

	button.TextSize =
		14

	button.Font =
		Enum.Font.GothamBold

	button.AutoButtonColor =
		false

	button.Parent =
		panel

	local corner =
		Instance.new("UICorner")

	corner.CornerRadius =
		UDim.new(
			0,
			8
		)

	corner.Parent =
		button

	local stroke =
		Instance.new("UIStroke")

	stroke.Color =
		Color3.fromRGB(
			50,
			65,
			80
		)

	stroke.Thickness =
		1

	stroke.Transparency =
		0.2

	stroke.Parent =
		button

	button.MouseEnter:Connect(
		function()

			button.BackgroundColor3 =
				Color3.fromRGB(
					20,
					65,
					100
				)

			stroke.Color =
				DIAMOND_BLUE

		end
	)

	button.MouseLeave:Connect(
		function()

			if button == startButton
				and
				farming
			then
				return
			end

			button.BackgroundColor3 =
				DARK_3

			stroke.Color =
				Color3.fromRGB(
					50,
					65,
					80
				)

		end
	)

	return button

end

------------------------------------------------------------
-- BOTONES
------------------------------------------------------------

local startButton =
	makeButton(
		"💎 INICIAR FARM",
		128
	)

local stopButton =
	makeButton(
		"✦ DETENER",
		176
	)

------------------------------------------------------------
-- HUD
------------------------------------------------------------

local function updateHUD()

	stageLabel.Text =
		"Stage "
		..
		tostring(currentStage)
		..
		"/10"

	cycleLabel.Text =
		"✦ Ciclos: "
		..
		tostring(cycles)

	if farming then

		startButton.Text =
			"💎 FARM: ACTIVO"

		startButton.BackgroundColor3 =
			Color3.fromRGB(
				0,
				70,
				115
			)

	else

		startButton.Text =
			"💎 INICIAR FARM"

		startButton.BackgroundColor3 =
			DARK_3

	end

end

------------------------------------------------------------
-- BRILLITOS DEL HUB
------------------------------------------------------------

local sparkleContainer =
	Instance.new("Frame")

sparkleContainer.Size =
	UDim2.fromScale(
		1,
		1
	)

sparkleContainer.BackgroundTransparency =
	1

sparkleContainer.ClipsDescendants =
	true

sparkleContainer.ZIndex =
	20

sparkleContainer.Parent =
	panel

local function createHubSparkle()

	local sparkle =
		Instance.new("TextLabel")

	sparkle.AnchorPoint =
		Vector2.new(
			0.5,
			0.5
		)

	sparkle.Position =
		UDim2.fromScale(
			math.random(
				5,
				95
			) / 100,

			math.random(
				5,
				95
			) / 100
		)

	sparkle.Size =
		UDim2.fromOffset(
			math.random(
				8,
				16
			),

			math.random(
				8,
				16
			)
		)

	sparkle.BackgroundTransparency =
		1

	sparkle.Text =
		"✦"

	sparkle.TextColor3 =
		DIAMOND_LIGHT

	sparkle.TextTransparency =
		0.25

	sparkle.TextScaled =
		true

	sparkle.Font =
		Enum.Font.GothamBold

	sparkle.ZIndex =
		21

	sparkle.Parent =
		sparkleContainer

	task.spawn(function()

		local start =
			os.clock()

		while
			sparkle.Parent
			and
			os.clock() - start
			<
			0.7
		do

			local alpha =
				(
					os.clock()
					-
					start
				)
				/
				0.7

			sparkle.TextTransparency =
				0.2
				+
				alpha * 0.8

			sparkle.Rotation =
				alpha * 45

			task.wait()

		end

		if sparkle.Parent then
			sparkle:Destroy()
		end

	end)

end

task.spawn(function()

	while
		gui.Parent
	do

		if panel.Visible then

			createHubSparkle()

		end

		task.wait(
			math.random(
				8,
				16
			) / 10
		)

	end

end)

------------------------------------------------------------
-- CARPETA DE PLATAFORMAS
------------------------------------------------------------

local platformFolder =
	Instance.new("Folder")

platformFolder.Name =
	"HakwsStagePlatforms"

platformFolder.Parent =
	workspace

local stagePlatforms = {}

------------------------------------------------------------
-- TEXTO DE PLATAFORMA
------------------------------------------------------------

local function createPlatformText(platform)

	local surfaceGui =
		Instance.new("SurfaceGui")

	surfaceGui.Name =
		"EndyText"

	surfaceGui.Face =
		Enum.NormalId.Top

	surfaceGui.AlwaysOnTop =
		true

	surfaceGui.SizingMode =
		Enum.SurfaceGuiSizingMode.PixelsPerStud

	surfaceGui.PixelsPerStud =
		30

	surfaceGui.Parent =
		platform

	local text =
		Instance.new("TextLabel")

	text.Name =
		"EndyGutierrez"

	text.Size =
		UDim2.fromScale(
			1,
			1
		)

	text.BackgroundTransparency =
		1

	text.Text =
		"Endy Gutierrez😎"

	text.TextColor3 =
		Color3.fromRGB(
			255,
			255,
			255
		)

	text.TextStrokeColor3 =
		Color3.fromRGB(
			0,
			0,
			0
		)

	text.TextStrokeTransparency =
		0

	text.TextScaled =
		true

	text.Font =
		Enum.Font.GothamBold

	text.Parent =
		surfaceGui

end

------------------------------------------------------------
-- CREAR PLATAFORMAS
------------------------------------------------------------

for i = 1, STAGE_COUNT do

	local platform =
		Instance.new("Part")

	platform.Name =
		"StagePlatform_" .. i

	platform.Position =
		STAGES[i]
		+
		Vector3.new(
			0,
			STAGE_Y_OFFSET
				+
				PLATFORM_OFFSET_Y,
			0
		)

	platform.Size =
		PLATFORM_SIZE

	platform.Anchored =
		true

	platform.CanCollide =
		true

	platform.CanTouch =
		true

	platform.CanQuery =
		true

	platform.Color =
		Color3.fromRGB(
			0,
			0,
			0
		)

	platform.Material =
		Enum.Material.SmoothPlastic

	platform.Parent =
		platformFolder

	stagePlatforms[i] =
		platform

	createPlatformText(
		platform
	)

end

------------------------------------------------------------
-- PERSONAJE
------------------------------------------------------------

local function setCharacter(char)

	character =
		char

	humanoid =
		char:WaitForChild(
			"Humanoid"
		)

	root =
		char:WaitForChild(
			"HumanoidRootPart"
		)

	if farming then

		task.wait(
			0.1
		)

		for _, object in ipairs(
			char:GetDescendants()
		) do

			if object:IsA("BasePart") then

				originalCollisionStates[object] =
					object.CanCollide

				object.CanCollide =
					false

			end

		end

	end

end

Player.CharacterAdded:Connect(
	function(char)

		setCharacter(
			char
		)

	end
)

if Player.Character then

	setCharacter(
		Player.Character
	)

end

------------------------------------------------------------
-- PERSONAJE DISPONIBLE
------------------------------------------------------------

local function characterAvailable()

	return
		character
		and
		character.Parent
		and
		humanoid
		and
		humanoid.Parent
		and
		root
		and
		root.Parent
		and
		humanoid.Health > 0

end

------------------------------------------------------------
-- ACTIVAR NO COLLISION
------------------------------------------------------------

local function enableNoCollision()

	if not character then
		return
	end

	table.clear(
		originalCollisionStates
	)

	for _, object in ipairs(
		character:GetDescendants()
	) do

		if object:IsA("BasePart") then

			originalCollisionStates[object] =
				object.CanCollide

			object.CanCollide =
				false

		end

	end

end

------------------------------------------------------------
-- RESTAURAR COLISIONES
------------------------------------------------------------

local function restoreCollision()

	for part, oldState in pairs(
		originalCollisionStates
	) do

		if part
			and
			part.Parent
			and
			part:IsA("BasePart")
		then

			part.CanCollide =
				oldState

		end

	end

	table.clear(
		originalCollisionStates
	)

end

------------------------------------------------------------
-- DETENER FLY
------------------------------------------------------------

local function stopFly()

	if not root then
		return
	end

	if not root.Parent then
		return
	end

	root.AssemblyLinearVelocity =
		Vector3.zero

	root.AssemblyAngularVelocity =
		Vector3.zero

end

------------------------------------------------------------
-- OBJETIVO
-- CAMBIO: AHORA APUNTA AL FINAL DE LA PLATAFORMA
------------------------------------------------------------

local function getPlatformTarget(stageIndex)

	local platform =
		stagePlatforms[
			stageIndex
		]

	if not platform then
		return nil
	end

	-- Las stages avanzan hacia -Z.
	-- El objetivo se coloca cerca del extremo
	-- final de cada plataforma.

	local END_MARGIN = 5

	return platform.Position
		+
		Vector3.new(
			0,
			PLATFORM_FLIGHT_HEIGHT,
			-(PLATFORM_SIZE.Z / 2) + END_MARGIN
		)

end

------------------------------------------------------------
-- CHECK PLATAFORMA
-- CAMBIO: YA NO ACEPTA CUALQUIER PARTE DE LA PLATAFORMA
------------------------------------------------------------

local function isOnStagePlatform(stageIndex)

	if not characterAvailable() then
		return false
	end

	local platform =
		stagePlatforms[
			stageIndex
		]

	if not platform then
		return false
	end

	local rootPosition =
		root.Position

	local target =
		getPlatformTarget(
			stageIndex
		)

	if not target then
		return false
	end

	local horizontalDifference =
		Vector3.new(
			rootPosition.X,
			0,
			rootPosition.Z
		)
		-
		Vector3.new(
			target.X,
			0,
			target.Z
		)

	local horizontalDistance =
		horizontalDifference.Magnitude

	local verticalDifference =
		math.abs(
			rootPosition.Y
			-
			target.Y
		)

	return
		horizontalDistance <= ARRIVAL_DISTANCE
		and
		verticalDifference <= PLATFORM_CHECK_HEIGHT

end

------------------------------------------------------------
-- FLY
------------------------------------------------------------

local function flyToPlatform(stageIndex)

	if not farming then
		return false
	end

	if not characterAvailable() then
		return false
	end

	local target =
		getPlatformTarget(
			stageIndex
		)

	if not target then
		return false
	end

	enableNoCollision()
	stopFly()

	while
		farming
		and
		characterAvailable()
	do

		local currentPosition =
			root.Position

		if isOnStagePlatform(
			stageIndex
		) then

			stopFly()

			return true

		end

		local difference =
			target
			-
			currentPosition

		local distance =
			difference.Magnitude

		if distance <=
			ARRIVAL_DISTANCE then

			stopFly()

			task.wait(
				0.1
			)

			if isOnStagePlatform(
				stageIndex
			) then

				return true

			end

		end

		if distance > 0 then

			local direction =
				difference.Unit

			root.AssemblyLinearVelocity =
				direction
				*
				FLY_SPEED

			root.AssemblyAngularVelocity =
				Vector3.zero

		end

		task.wait()

	end

	stopFly()

	return false

end

------------------------------------------------------------
-- IR A STAGE
------------------------------------------------------------

local function goToStage(stageIndex)

	local success =
		flyToPlatform(
			stageIndex
		)

	if not success then
		return false
	end

	stopFly()

	task.wait(
		0.25
	)

	return true

end

------------------------------------------------------------
-- RECORRIDO 1 → 10
------------------------------------------------------------

local function runStages()

	for i = 1, STAGE_COUNT do

		if not farming then
			return false
		end

		if not characterAvailable() then
			return false
		end

		currentStage =
			i

		updateHUD()

		enableNoCollision()

		local reached =
			goToStage(
				i
			)

		if not reached then
			return false
		end

		stopFly()

		task.wait(
			0.4
		)

	end

	return true

end

------------------------------------------------------------
-- ESPERAR RESPAWN
------------------------------------------------------------

local function waitForNewCharacter(oldCharacter)

	while farming do

		if
			character
			and
			character ~= oldCharacter
			and
			character.Parent
			and
			humanoid
			and
			humanoid.Parent
			and
			root
			and
			root.Parent
			and
			humanoid.Health > 0
		then

			task.wait(
				RESPAWN_DELAY
			)

			enableNoCollision()
			stopFly()

			return true

		end

		task.wait(
			0.1
		)

	end

	return false

end

------------------------------------------------------------
-- CICLO
------------------------------------------------------------

local function runOneCycle()

	local cycleCharacter =
		character

	enableNoCollision()

	local completed =
		runStages()

	if not completed then
		return false
	end

	if character ~=
		cycleCharacter then

		return false

	end

	currentStage =
		10

	updateHUD()

	stopFly()

	task.wait(
		RESET_DELAY
	)

	if not farming then
		return false
	end

	local oldCharacter =
		character

	if humanoid
		and
		humanoid.Parent
	then

		stopFly()

		humanoid.Health =
			0

	end

	local respawned =
		waitForNewCharacter(
			oldCharacter
		)

	if not respawned then
		return false
	end

	cycles +=
		1

	currentStage =
		0

	updateHUD()

	return true

end

------------------------------------------------------------
-- FARM LOOP
------------------------------------------------------------

local function farmLoop()

	if farmRunning then
		return
	end

	farmRunning =
		true

	while farming do

		if not characterAvailable() then

			local oldCharacter =
				character

			if not waitForNewCharacter(
				oldCharacter
			) then

				break

			end

		end

		enableNoCollision()

		local success =
			runOneCycle()

		if not farming then
			break
		end

		if not success then

			stopFly()

			local deadCharacter =
				character

			while farming do

				if
					character
					and
					character ~= deadCharacter
					and
					character.Parent
					and
					humanoid
					and
					humanoid.Parent
					and
					root
					and
					root.Parent
					and
					humanoid.Health > 0
				then

					break

				end

				task.wait(
					0.1
				)

			end

			if not farming then
				break
			end

			currentStage =
				0

			updateHUD()

			enableNoCollision()
			stopFly()

			task.wait(
				RESPAWN_DELAY
			)

		end

	end

	stopFly()

	restoreCollision()

	farmRunning =
		false

end

------------------------------------------------------------
-- INICIAR FARM
------------------------------------------------------------

startButton.Activated:Connect(
	function()

		if farming then
			return
		end

		if not characterAvailable() then
			return
		end

		farming =
			true

		currentStage =
			0

		enableNoCollision()

		updateHUD()

		task.spawn(
			farmLoop
		)

	end
)

------------------------------------------------------------
-- DETENER FARM
------------------------------------------------------------

stopButton.Activated:Connect(
	function()

		farming =
			false

		stopFly()

		restoreCollision()

		currentStage =
			0

		updateHUD()

	end
)

------------------------------------------------------------
-- BOTÓN FLOTANTE MOVIBLE
------------------------------------------------------------

local floatingDragging =
	false

local floatingMoved =
	false

local floatingDragStart

local floatingStartPosition

floatButton.InputBegan:Connect(
	function(input)

		if
			input.UserInputType ==
				Enum.UserInputType.Touch
			or
			input.UserInputType ==
				Enum.UserInputType.MouseButton1
		then

			floatingDragging =
				true

			floatingMoved =
				false

			floatingDragStart =
				input.Position

			floatingStartPosition =
				floatButton.Position

		end

	end
)

UserInputService.InputChanged:Connect(
	function(input)

		if not floatingDragging then
			return
		end

		if
			input.UserInputType ==
				Enum.UserInputType.Touch
			or
			input.UserInputType ==
				Enum.UserInputType.MouseMovement
		then

			local delta =
				input.Position
				-
				floatingDragStart

			if delta.Magnitude > 8 then

				floatingMoved =
					true

			end

			floatButton.Position =
				UDim2.new(
					floatingStartPosition.X.Scale,
					floatingStartPosition.X.Offset
						+
						delta.X,

					floatingStartPosition.Y.Scale,
					floatingStartPosition.Y.Offset
						+
						delta.Y
				)

		end

	end
)

UserInputService.InputEnded:Connect(
	function(input)

		if
			input.UserInputType ==
				Enum.UserInputType.Touch
			or
			input.UserInputType ==
				Enum.UserInputType.MouseButton1
		then

			floatingDragging =
				false

		end

	end
)

------------------------------------------------------------
-- ABRIR / CERRAR
------------------------------------------------------------

floatButton.Activated:Connect(
	function()

		if floatingMoved then
			return
		end

		panel.Visible =
			not panel.Visible

	end
)

------------------------------------------------------------
-- PANEL ARRASTRABLE
------------------------------------------------------------

local panelDragging =
	false

local panelDragStart

local panelStartPosition

header.InputBegan:Connect(
	function(input)

		if
			input.UserInputType ==
				Enum.UserInputType.Touch
			or
			input.UserInputType ==
				Enum.UserInputType.MouseButton1
		then

			panelDragging =
				true

			panelDragStart =
				input.Position

			panelStartPosition =
				panel.Position

		end

	end
)

UserInputService.InputChanged:Connect(
	function(input)

		if not panelDragging then
			return
		end

		if
			input.UserInputType ==
				Enum.UserInputType.Touch
			or
			input.UserInputType ==
				Enum.UserInputType.MouseMovement
		then

			local delta =
				input.Position
				-
				panelDragStart

			panel.Position =
				UDim2.new(
					panelStartPosition.X.Scale,

					panelStartPosition.X.Offset
						+
						delta.X,

					panelStartPosition.Y.Scale,

					panelStartPosition.Y.Offset
						+
						delta.Y
				)

		end

	end
)

UserInputService.InputEnded:Connect(
	function(input)

		if
			input.UserInputType ==
				Enum.UserInputType.Touch
			or
			input.UserInputType ==
				Enum.UserInputType.MouseButton1
		then

			panelDragging =
				false

		end

	end
)

------------------------------------------------------------
-- ACTUALIZAR HUD
------------------------------------------------------------

task.spawn(
	function()

		while gui.Parent do

			updateHUD()

			task.wait(
				0.5
			)

		end

	end
)

------------------------------------------------------------
-- INICIALIZAR
------------------------------------------------------------

updateHUD()
