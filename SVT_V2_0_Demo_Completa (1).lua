--//====================================================
--// SVT - Sistema de Visión Táctica V2.0 Demo Completa
--// LocalScript en StarterPlayer > StarterPlayerScripts
--// Demo completa portable: UI + Visual Engine + Target/Filter/Color/Profile/Theme/Save + Debug
--//====================================================

--// Changelog V1.3.1-A:
--// - Mantiene todo lo funcional de V1.3.0-C.
--// - Agrega Regla #5: controles numéricos con ajuste rápido, campo manual y slider.
--// - Agrega sliders para distancia, transparencia y grosor de caja 3D.
--// - Agrega campos manuales inteligentes que aceptan números, studs y porcentajes.
--// - Agrega botones Aplicar y Restablecer ajustes base.
--//
--// Changelog V1.3.1-B:
--// - Corrige controles que sobresalían de la interfaz.
--// - Convierte el área de opciones en ScrollingFrame para poder bajar/subir.
--// - Reacomoda botones Aplicar/Restablecer y ayudas ⓘ dentro del panel.
--//
--// Changelog V1.3.1-C:
--// - Ajusta posición del slider de Grosor Caja 3D.
--// - Todas las funciones visuales vienen desactivadas por defecto.
--// - Agrega cierre total con confirmación y advertencia de cambios sin guardar.
--// - El cierre total destruye la interfaz, desactiva funciones y limpia visuales.
--//
--// Changelog V1.3.2-A:
--// - Agrega Color Engine inicial con más colores predefinidos.
--// - Permite cambiar color manual, color visible y color oculto desde la pestaña Colores.
--// - Mantiene color por equipo y reglas para evitar contradicciones.
--//
--// Changelog V1.3.5-A:
--// - Agrega Tracers iniciales al Visual Engine.
--// - Corrige scroll horizontal/vertical y acomodo de controles visuales.
--// - Tracers activables/desactivables desde Visual.
--// - Grosor de Tracer configurable.
--// - Origen de Tracer alternable: Cámara, Centro o Abajo.
--// - Compatible con Color Engine y visibilidad por Raycast.
--//
--// Changelog V1.3.5-C:
--// - Agrega Health Bar visual inicial sobre objetivos.
--// - Barra de vida activable/desactivable desde Visual.
--// - Color automático según porcentaje de vida: verde, amarillo, naranja y rojo.
--// - Agrega Caja 2D inicial al Visual Engine.
--// - Mantiene Tracers, Caja 3D, Color Engine, Debug y visibilidad.
--//
--// Changelog V1.4.0-A:
--// - Agrega Skeleton inicial compatible con rigs R6 y R15.
--// - Reorganiza controles visuales con sliders laterales inteligentes.
--// - Inicia pausa de mantenimiento UI para reducir encimamientos.
--// - Compatible con Color Engine y visibilidad por Raycast.
--//
--// Changelog V1.4.1-A:
--// - Agrega prioridad visual inicial por cercanía.
--// - Agrega límite máximo de objetivos renderizados.
--// - Agrega slider/campo manual para objetivos máximos.
--// - Mejora el panel Rendimiento para preparar optimización avanzada.
--//
--// Changelog V1.4.3-A:
--// - Agrega Filter Engine inicial.
--// - Clasifica objetivos como Player, Ally, Enemy, NPC, Dummy, Boss u Objective.
--// - Agrega filtros para Dummies, Bosses y Objetivos.
--// - Soporta Attributes/Tags para clasificar modelos sin romper si no existen.
--//
--// Changelog V1.4.4-A:
--// - Agrega Filter Engine inicial.
--// - Filtros avanzados para aliados, enemigos y neutrales.
--// - Filtro por nombre de objetivo.
--// - Distancia mínima configurable.
--// - Botones aplicar/restablecer filtros.
--//
--// Changelog V1.4.5-A:
--// - Agrega Profile Engine inicial.
--// - Perfiles rápidos: Predeterminado, PvP, Exploración, Eventos y Francotirador.
--// - Cada perfil ajusta visuales, filtros, colores y rendimiento sin romper funciones existentes.
--//

--// Changelog V1.5.5-A:
--// - Pausa de optimización general sin agregar funciones visuales nuevas.
--// - Agrega cache de escaneo de objetivos no jugadores para evitar workspace:GetDescendants() en cada actualización.
--// - Reduce actualizaciones de UI cuando el menú está cerrado.
--// - Mantiene Debug activo solo cuando corresponde.
--// - Añade parámetros internos para frecuencia de escaneo y limpieza de cache.

--// Changelog V1.4.6-A:
--// - Agrega Theme Engine avanzado inicial portable.
--// - Permite exportar la configuración actual como código JSON.
--// - Permite importar configuración pegando un código de exportación.
--// - El guardado real permanente con DataStore queda para versión cliente/servidor.

--// Changelog V2.0 Demo Completa:
--// - Consolida todas las funciones desarrolladas hasta V1.5.5-C Demo Review.
--// - Mantiene la versión portable en un solo LocalScript para copiar/pegar/probar.
--// - Base lista para iniciar la siguiente etapa: versión Library modular.

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local CollectionService = game:GetService("CollectionService")
local HttpService = game:GetService("HttpService")

local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera

local SVT = {}

SVT.Config = {
	ShowBox3D = false,
	Box3DTransparency = 0.35,
	Box3DColor = Color3.fromRGB(0, 220, 255),
	Box3DThickness = 0.035,
	Box3DPadding = 0.25,

	ShowBox2D = false,
	Box2DThickness = 2,
	Box2DMode = "Completa", -- "Completa" o "Esquinas"

	ShowTracers = false,
	TracerThickness = 0.035,
	TracerOrigin = "Abajo", -- "Camara", "Centro", "Abajo"

	ShowHealthBar = false,
	HealthBarWidth = 110,
	HealthBarHeight = 8,

	ShowSkeleton = false,
	SkeletonThickness = 0.035,

	ShowArrows = false,
	ArrowSize = 32,
	ArrowMargin = 60,

	ShowSplashScreen = true,
	ShowDebugPanel = false,
	DebugPanelCompact = true,
	
	Enabled = false,
	MenuOpen = false,

	LogoImage = "",

	MaxDistance = 500,
	MaxRenderTargets = 40,
	TargetPriorityMode = "Cercanos", -- "Cercanos" o "Ninguna"
	UpdateRate = 0.05,
	TargetScanRate = 0.75,
	UIStatsRate = 0.5,

	ShowPlayers = false,
	ShowNPCs = false,
	ShowDummies = false,
	ShowBosses = false,
	ShowObjectives = false,

	--// FILTER ENGINE
	FilterAllies = false,
	FilterEnemies = false,
	FilterNeutralPlayers = false,
	NameFilter = "",
	MinDistance = 0,

	ShowName = false,
	ShowDistance = false,
	ShowHealth = false,

	HighlightEnabled = false,
	FillTransparency = 0.65,
	OutlineTransparency = 0,

	ManualColor = Color3.fromRGB(0, 200, 255),
	UseTeamColor = false,

	--// COLOR ENGINE
	--// Visibilidad: Visible/Oculto domina si el raycast está activo.
	--// Manual: usa ManualColor.
	--// Equipo: usa TeamColor si existe.
	--// Tipo: usa colores por jugador/NPC/aliado/enemigo/neutral.
	ColorMode = "Visibilidad", -- "Visibilidad", "Manual", "Equipo", "Tipo"
	PlayerColor = Color3.fromRGB(0, 200, 255),
	NPCColor = Color3.fromRGB(255, 190, 80),
	DummyColor = Color3.fromRGB(190, 190, 255),
	BossColor = Color3.fromRGB(255, 80, 200),
	ObjectiveColor = Color3.fromRGB(255, 230, 80),
	AllyColor = Color3.fromRGB(90, 255, 150),
	EnemyColor = Color3.fromRGB(255, 90, 90),
	NeutralColor = Color3.fromRGB(220, 220, 230),

	VisibilityCheck = false,
	OnlyVisible = false,
	VisibilityMode = "Partes", -- "Basico" o "Partes"
	VisibilityUpdateRate = 0.25,
	VisibleColor = Color3.fromRGB(0, 220, 255),
	HiddenColor = Color3.fromRGB(60, 80, 100),
	ShowBodyPartBoxes = false,
	BodyPartBoxTransparency = 0.45,

	AutoSave = false,
	CurrentTheme = "Azul",
	CurrentProfile = "Personalizado",

	MenuKey = Enum.KeyCode.RightShift,
	ToggleKey = Enum.KeyCode.V,
	DebugKey = Enum.KeyCode.F8,
}

SVT.Runtime = {
	LastUpdate = 0,
	LastUIStatsUpdate = 0,
	Visuals = {},
	DetectedTargets = 0,
	CurrentPage = "Inicio",
	SearchText = "",
	UnsavedChanges = false,
	HelpText = nil,
	HelpPage = nil,
	VisibilityCache = {},

	FPS = 0,
	FrameCounter = 0,
	LastFPSUpdate = 0,
	RaycastsThisSecond = 0,
	RaycastsPerSecond = 0,
	LastRaycastCounterReset = 0,
	VisualUpdateTimeMs = 0,
	Destroyed = false,
	Connections = {},
	LastExportText = "",
	TargetCandidateCache = {},
	LastTargetScan = 0,
}

local Themes = {
	Azul = {
		Background = Color3.fromRGB(12, 14, 18),
		Panel = Color3.fromRGB(20, 24, 31),
		PanelLight = Color3.fromRGB(30, 36, 46),
		Accent = Color3.fromRGB(0, 145, 255),
		Text = Color3.fromRGB(240, 245, 255),
		MutedText = Color3.fromRGB(165, 175, 190),
	},

	Morado = {
		Background = Color3.fromRGB(15, 12, 22),
		Panel = Color3.fromRGB(25, 20, 38),
		PanelLight = Color3.fromRGB(40, 30, 58),
		Accent = Color3.fromRGB(145, 90, 255),
		Text = Color3.fromRGB(245, 240, 255),
		MutedText = Color3.fromRGB(180, 170, 205),
	},

	Verde = {
		Background = Color3.fromRGB(10, 18, 15),
		Panel = Color3.fromRGB(18, 30, 25),
		PanelLight = Color3.fromRGB(28, 45, 38),
		Accent = Color3.fromRGB(70, 230, 150),
		Text = Color3.fromRGB(235, 255, 245),
		MutedText = Color3.fromRGB(160, 195, 175),
	},

	Rojo = {
		Background = Color3.fromRGB(22, 12, 12),
		Panel = Color3.fromRGB(34, 20, 20),
		PanelLight = Color3.fromRGB(52, 30, 30),
		Accent = Color3.fromRGB(255, 90, 90),
		Text = Color3.fromRGB(255, 240, 240),
		MutedText = Color3.fromRGB(210, 165, 165),
	},

	OLED = {
		Background = Color3.fromRGB(0, 0, 0),
		Panel = Color3.fromRGB(8, 10, 14),
		PanelLight = Color3.fromRGB(18, 22, 30),
		Accent = Color3.fromRGB(0, 255, 255),
		Text = Color3.fromRGB(255, 255, 255),
		MutedText = Color3.fromRGB(150, 165, 180),
	},

	Claro = {
		Background = Color3.fromRGB(230, 235, 245),
		Panel = Color3.fromRGB(245, 248, 255),
		PanelLight = Color3.fromRGB(220, 228, 240),
		Accent = Color3.fromRGB(0, 120, 255),
		Text = Color3.fromRGB(22, 28, 38),
		MutedText = Color3.fromRGB(80, 90, 110),
	},

	Arena = {
		Background = Color3.fromRGB(24, 21, 16),
		Panel = Color3.fromRGB(38, 32, 24),
		PanelLight = Color3.fromRGB(58, 48, 35),
		Accent = Color3.fromRGB(255, 180, 80),
		Text = Color3.fromRGB(255, 245, 225),
		MutedText = Color3.fromRGB(205, 185, 150),
	}
}

local Theme = Themes[SVT.Config.CurrentTheme]

local ColorEnginePalette = {
	Color3.fromRGB(0, 220, 255),
	Color3.fromRGB(0, 120, 255),
	Color3.fromRGB(90, 255, 150),
	Color3.fromRGB(255, 225, 80),
	Color3.fromRGB(255, 150, 60),
	Color3.fromRGB(255, 90, 90),
	Color3.fromRGB(180, 120, 255),
	Color3.fromRGB(245, 245, 255),
}

local ColorModeOrder = {
	"Visibilidad",
	"Manual",
	"Equipo",
	"Tipo",
}

local function create(className, props, parent)
	local obj = Instance.new(className)

	for prop, value in pairs(props or {}) do
		obj[prop] = value
	end

	obj.Parent = parent
	return obj
end

local function markChanged()
	SVT.Runtime.UnsavedChanges = true
end

local function parseNumberFromText(text)
	if typeof(text) ~= "string" then
		return nil
	end

	local cleaned = string.lower(text)
	cleaned = string.gsub(cleaned, ",", ".")

	local numberText = string.match(cleaned, "%-?%d+%.?%d*")
	if not numberText then
		return nil
	end

	local value = tonumber(numberText)
	if not value then
		return nil
	end

	if string.find(cleaned, "%%") then
		value = value / 100
	end

	return value
end

local function clampNumber(value, minValue, maxValue)
	if value == nil then
		return nil
	end

	return math.clamp(value, minValue, maxValue)
end

local function getDeviceType()
	if UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled then
		return "Móvil"
	end

	if UserInputService.GamepadEnabled and not UserInputService.KeyboardEnabled then
		return "Consola"
	end

	return "PC"
end

local function hasTagSafe(instance, tagName)
	local ok, result = pcall(function()
		return CollectionService:HasTag(instance, tagName)
	end)
	return ok and result
end

local function readTargetClassFromModel(model)
	local attrType = model:GetAttribute("SVT_TargetType") or model:GetAttribute("TargetType")
	if typeof(attrType) == "string" then
		local lowered = string.lower(attrType)
		if lowered == "boss" or lowered == "jefe" then
			return "Boss"
		elseif lowered == "objective" or lowered == "objetivo" then
			return "Objective"
		elseif lowered == "dummy" or lowered == "dummie" then
			return "Dummy"
		elseif lowered == "npc" then
			return "NPC"
		end
	end

	if model:GetAttribute("IsBoss") == true or hasTagSafe(model, "Boss") or hasTagSafe(model, "SVT_Boss") then
		return "Boss"
	end

	if model:GetAttribute("IsObjective") == true or hasTagSafe(model, "Objective") or hasTagSafe(model, "SVT_Objective") then
		return "Objective"
	end

	if model:GetAttribute("IsDummy") == true or hasTagSafe(model, "Dummy") or hasTagSafe(model, "SVT_Dummy") then
		return "Dummy"
	end

	local loweredName = string.lower(model.Name)
	if string.find(loweredName, "boss") or string.find(loweredName, "jefe") then
		return "Boss"
	end

	if string.find(loweredName, "objective") or string.find(loweredName, "objetivo") then
		return "Objective"
	end

	if string.find(loweredName, "dummy") or string.find(loweredName, "dummie") then
		return "Dummy"
	end

	return "NPC"
end

local function getPlayerTargetClass(player)
	if not player then
		return "Player"
	end

	if LocalPlayer.Team and player.Team then
		if player.Team == LocalPlayer.Team then
			return "Ally"
		else
			return "Enemy"
		end
	end

	return "Player"
end

local function getModelData(model)
	if not model or not model:IsA("Model") then
		return nil
	end

	local humanoid = model:FindFirstChildOfClass("Humanoid")
	local root = model:FindFirstChild("HumanoidRootPart")
	local head = model:FindFirstChild("Head")

	if not humanoid or not root or humanoid.Health <= 0 then
		return nil
	end

	local targetClass = readTargetClassFromModel(model)

	return {
		Model = model,
		Humanoid = humanoid,
		Root = root,
		Head = head or root,
		Name = model.Name,
		Type = targetClass,
		TargetClass = targetClass,
		Player = nil,
		Team = nil,
	}
end

local function getTargetColor(target)
	local mode = SVT.Config.ColorMode

	if (mode == "Equipo" or SVT.Config.UseTeamColor) and target.Player and target.Player.TeamColor then
		return target.Player.TeamColor.Color
	end

	if mode == "Tipo" then
		if target.Player then
			if LocalPlayer.Team and target.Player.Team then
				if target.Player.Team == LocalPlayer.Team then
					return SVT.Config.AllyColor
				else
					return SVT.Config.EnemyColor
				end
			end

			return SVT.Config.PlayerColor
		end

		if target.Type == "Ally" then
			return SVT.Config.AllyColor
		end

		if target.Type == "Enemy" then
			return SVT.Config.EnemyColor
		end

		if target.Type == "Boss" then
			return SVT.Config.BossColor
		end

		if target.Type == "Objective" then
			return SVT.Config.ObjectiveColor
		end

		if target.Type == "Dummy" then
			return SVT.Config.DummyColor
		end

		if target.Type == "NPC" then
			return SVT.Config.NPCColor
		end

		return SVT.Config.NeutralColor
	end

	return SVT.Config.ManualColor
end

local function getBodyParts(model)
	local parts = {}

	local possibleNames = {
		"Head",
		"HumanoidRootPart",
		"UpperTorso",
		"LowerTorso",
		"Torso",

		"LeftUpperArm",
		"LeftLowerArm",
		"LeftHand",
		"RightUpperArm",
		"RightLowerArm",
		"RightHand",

		"LeftUpperLeg",
		"LeftLowerLeg",
		"LeftFoot",
		"RightUpperLeg",
		"RightLowerLeg",
		"RightFoot",

		"Left Arm",
		"Right Arm",
		"Left Leg",
		"Right Leg",
	}

	for _, name in ipairs(possibleNames) do
		local part = model:FindFirstChild(name)

		if part and part:IsA("BasePart") then
			table.insert(parts, part)
		end
	end

	return parts
end

function SVT:IsPartVisible(part, targetModel)
	if not part or not Camera then
		return false
	end

	local origin = Camera.CFrame.Position
	local direction = part.Position - origin

	local params = RaycastParams.new()
	params.FilterType = Enum.RaycastFilterType.Exclude
	params.FilterDescendantsInstances = {
		LocalPlayer.Character,
		Camera,
	}
	params.IgnoreWater = true

	SVT.Runtime.RaycastsThisSecond += 1
	local result = workspace:Raycast(origin, direction, params)

	if not result then
		return true
	end

	if result.Instance and result.Instance:IsDescendantOf(targetModel) then
		return true
	end

	return false
end

function SVT:GetVisibilityData(target)
	if not self.Config.VisibilityCheck then
		return {
			AnyVisible = true,
			Parts = {},
		}
	end

	local cached = self.Runtime.VisibilityCache[target.Model]
	local now = os.clock()

	if cached and now - cached.Time < self.Config.VisibilityUpdateRate then
		return cached.Data
	end

	local data = {
		AnyVisible = false,
		Parts = {},
	}

	if self.Config.VisibilityMode == "Basico" then
		local visible = self:IsPartVisible(target.Root, target.Model)
		data.AnyVisible = visible
		data.Parts[target.Root] = visible
	else
		for _, part in ipairs(getBodyParts(target.Model)) do
			local visible = self:IsPartVisible(part, target.Model)
			data.Parts[part] = visible

			if visible then
				data.AnyVisible = true
			end
		end
	end

	self.Runtime.VisibilityCache[target.Model] = {
		Time = now,
		Data = data,
	}

	return data
end


function SVT:PassesFilterEngine(target)
	--// Si ningún filtro de relación está activo, no limitamos por aliado/enemigo/neutral.
	local relationFilterActive = self.Config.FilterAllies or self.Config.FilterEnemies or self.Config.FilterNeutralPlayers

	if relationFilterActive and target.Player then
		local class = target.TargetClass or target.Type or "Player"
		local allowed = false

		if class == "Ally" and self.Config.FilterAllies then
			allowed = true
		elseif class == "Enemy" and self.Config.FilterEnemies then
			allowed = true
		elseif class == "Player" and self.Config.FilterNeutralPlayers then
			allowed = true
		end

		if not allowed then
			return false
		end
	end

	local nameFilter = self.Config.NameFilter
	if typeof(nameFilter) == "string" and nameFilter ~= "" then
		local targetName = string.lower(tostring(target.Name or ""))
		local wanted = string.lower(nameFilter)

		if not string.find(targetName, wanted, 1, true) then
			return false
		end
	end

	local minDistance = tonumber(self.Config.MinDistance) or 0
	if minDistance > 0 and target.Distance and target.Distance < minDistance then
		return false
	end

	return true
end


function SVT:RefreshTargetCandidateCache(force)
	local now = os.clock()
	local scanRate = tonumber(self.Config.TargetScanRate) or 0.75

	if not force and now - (self.Runtime.LastTargetScan or 0) < scanRate then
		return
	end

	self.Runtime.LastTargetScan = now

	local cache = {}

	if self.Config.ShowNPCs or self.Config.ShowDummies or self.Config.ShowBosses or self.Config.ShowObjectives then
		for _, item in ipairs(workspace:GetDescendants()) do
			if item:IsA("Model") and not Players:GetPlayerFromCharacter(item) then
				local humanoid = item:FindFirstChildOfClass("Humanoid")
				local root = item:FindFirstChild("HumanoidRootPart")

				if humanoid and root then
					table.insert(cache, item)
				end
			end
		end
	end

	self.Runtime.TargetCandidateCache = cache
end

function SVT:GetTargets()
	local targets = {}

	if self.Config.ShowPlayers then
		for _, player in ipairs(Players:GetPlayers()) do
			if player ~= LocalPlayer and player.Character then
				local data = getModelData(player.Character)

				if data then
					data.Type = getPlayerTargetClass(player)
					data.TargetClass = data.Type
					data.Player = player
					data.Name = player.Name
					data.Team = player.Team
					table.insert(targets, data)
				end
			end
		end
	end

	if self.Config.ShowNPCs or self.Config.ShowDummies or self.Config.ShowBosses or self.Config.ShowObjectives then
		self:RefreshTargetCandidateCache(false)

		for _, item in ipairs(self.Runtime.TargetCandidateCache) do
			if item and item.Parent and not Players:GetPlayerFromCharacter(item) then
				local data = getModelData(item)

				if data then
					local class = data.TargetClass or data.Type or "NPC"
					local allowed = false

					if class == "NPC" and self.Config.ShowNPCs then
						allowed = true
					elseif class == "Dummy" and self.Config.ShowDummies then
						allowed = true
					elseif class == "Boss" and self.Config.ShowBosses then
						allowed = true
					elseif class == "Objective" and self.Config.ShowObjectives then
						allowed = true
					end

					if allowed then
						table.insert(targets, data)
					end
				end
			end
		end
	end

	local filtered = {}

	for _, target in ipairs(targets) do
		local distance = (Camera.CFrame.Position - target.Root.Position).Magnitude

		if distance <= self.Config.MaxDistance then
			target.Distance = math.floor(distance)

			if self:PassesFilterEngine(target) then
				table.insert(filtered, target)
			end
		end
	end

	if self.Config.TargetPriorityMode == "Cercanos" then
		table.sort(filtered, function(a, b)
			return (a.Distance or math.huge) < (b.Distance or math.huge)
		end)
	end

	local maxTargets = self.Config.MaxRenderTargets or #filtered
	if #filtered > maxTargets then
		local limited = {}
		for index = 1, maxTargets do
			limited[index] = filtered[index]
		end
		filtered = limited
	end

	self.Runtime.DetectedTargets = #filtered
	return filtered
end

function SVT:CreateVisual(target)
	local folder = create("Folder", {
		Name = "SVT_Visual_" .. target.Model.Name,
	}, workspace)

	local highlight = create("Highlight", {
		Name = "SVT_Highlight",
		Adornee = target.Model,
		Enabled = true,
		FillColor = self.Config.ManualColor,
		OutlineColor = self.Config.ManualColor,
		FillTransparency = self.Config.FillTransparency,
		OutlineTransparency = self.Config.OutlineTransparency,
		DepthMode = Enum.HighlightDepthMode.AlwaysOnTop,
	}, folder)

	local billboard = create("BillboardGui", {
		Name = "SVT_Info",
		Adornee = target.Head,
		AlwaysOnTop = true,
		Size = UDim2.fromOffset(220, 85),
		StudsOffset = Vector3.new(0, 2.8, 0),
		MaxDistance = self.Config.MaxDistance,
	}, folder)

	local text = create("TextLabel", {
		Name = "InfoText",
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		Text = "",
		TextColor3 = Color3.fromRGB(255, 255, 255),
		TextStrokeTransparency = 0.35,
		Font = Enum.Font.GothamSemibold,
		TextSize = 13,
		TextWrapped = true,
	}, billboard)

	self.Runtime.Visuals[target.Model] = {
		Folder = folder,
		Highlight = highlight,
		Billboard = billboard,
		Text = text,
		PartBoxes = {},
		Box3D = nil,
		Box3DPart = nil,
		Box2DFrame = nil,
		Box2DStroke = nil,
		Box2DCorners = nil,
		TracerBeam = nil,
		TracerStartPart = nil,
		TracerEndPart = nil,
		TracerStartAttachment = nil,
		TracerEndAttachment = nil,
		HealthBarBackground = nil,
		HealthBarFill = nil,
		SkeletonLines = {},
		ArrowLabel = nil,
	}
end

function SVT:RemoveVisual(model)
	local visual = self.Runtime.Visuals[model]

	if visual then
		if visual.Box2DFrame then
			visual.Box2DFrame:Destroy()
		end

		if visual.ArrowLabel then
			visual.ArrowLabel:Destroy()
		end

		visual.Folder:Destroy()
		self.Runtime.Visuals[model] = nil
		self.Runtime.VisibilityCache[model] = nil
	end
end

function SVT:ClearVisuals()
	for model in pairs(self.Runtime.Visuals) do
		self:RemoveVisual(model)
	end
end

function SVT:UpdateBox3D(target, visual, color)
	if not self.Config.ShowBox3D then
		if visual.Box3D then
			visual.Box3D.Visible = false
		end
		return
	end

	if not visual.Box3DPart then
		local boxPart = create("Part", {
			Name = "SVT_Box3D_Part",
			Anchored = true,
			CanCollide = false,
			CanTouch = false,
			CanQuery = false,
			Transparency = 1,
			Size = Vector3.new(4, 6, 2),
		}, visual.Folder)

		local box = create("SelectionBox", {
			Name = "SVT_Box3D",
			Adornee = boxPart,
			LineThickness = self.Config.Box3DThickness,
			SurfaceTransparency = 1,
			Color3 = color,
			Visible = true,
		}, visual.Folder)

		visual.Box3DPart = boxPart
		visual.Box3D = box
	end

	local cf, size = target.Model:GetBoundingBox()

	visual.Box3DPart.CFrame = cf
	local padding = self.Config.Box3DPadding
	visual.Box3DPart.Size = size + Vector3.new(padding, padding, padding)

	visual.Box3D.Color3 = color
	visual.Box3D.LineThickness = self.Config.Box3DThickness
	visual.Box3D.SurfaceTransparency = 1
	visual.Box3D.Visible = true
end



function SVT:GetBox2DBounds(target)
	local cf, size = target.Model:GetBoundingBox()
	local half = size / 2

	local corners = {
		Vector3.new(-half.X, -half.Y, -half.Z),
		Vector3.new(-half.X, -half.Y, half.Z),
		Vector3.new(-half.X, half.Y, -half.Z),
		Vector3.new(-half.X, half.Y, half.Z),
		Vector3.new(half.X, -half.Y, -half.Z),
		Vector3.new(half.X, -half.Y, half.Z),
		Vector3.new(half.X, half.Y, -half.Z),
		Vector3.new(half.X, half.Y, half.Z),
	}

	local minX, minY = math.huge, math.huge
	local maxX, maxY = -math.huge, -math.huge
	local anyVisible = false

	for _, corner in ipairs(corners) do
		local worldPoint = cf:PointToWorldSpace(corner)
		local screenPoint, onScreen = Camera:WorldToViewportPoint(worldPoint)

		if screenPoint.Z > 0 then
			anyVisible = anyVisible or onScreen
			minX = math.min(minX, screenPoint.X)
			minY = math.min(minY, screenPoint.Y)
			maxX = math.max(maxX, screenPoint.X)
			maxY = math.max(maxY, screenPoint.Y)
		end
	end

	if minX == math.huge or maxX == -math.huge then
		return nil
	end

	return {
		Visible = anyVisible,
		X = minX,
		Y = minY,
		Width = math.max(maxX - minX, 4),
		Height = math.max(maxY - minY, 4),
	}
end

function SVT:CreateBox2DCorners(parent)
	local corners = {}
	local names = { "TL_H", "TL_V", "TR_H", "TR_V", "BL_H", "BL_V", "BR_H", "BR_V" }

	for _, name in ipairs(names) do
		local part = create("Frame", {
			Name = name,
			BackgroundColor3 = Color3.fromRGB(0, 220, 255),
			BorderSizePixel = 0,
			Visible = true,
		}, parent)

		corners[name] = part
	end

	return corners
end

function SVT:UpdateBox2DCorners(visual, color, width, height)
	local corners = visual.Box2DCorners
	if not corners then
		return
	end

	local thickness = self.Config.Box2DThickness
	local cornerLength = math.max(math.min(width, height) * 0.24, 12)

	for _, frame in pairs(corners) do
		frame.BackgroundColor3 = color
		frame.Visible = self.Config.Box2DMode == "Esquinas"
	end

	corners.TL_H.Size = UDim2.fromOffset(cornerLength, thickness)
	corners.TL_H.Position = UDim2.fromOffset(0, 0)
	corners.TL_V.Size = UDim2.fromOffset(thickness, cornerLength)
	corners.TL_V.Position = UDim2.fromOffset(0, 0)

	corners.TR_H.Size = UDim2.fromOffset(cornerLength, thickness)
	corners.TR_H.Position = UDim2.fromOffset(width - cornerLength, 0)
	corners.TR_V.Size = UDim2.fromOffset(thickness, cornerLength)
	corners.TR_V.Position = UDim2.fromOffset(width - thickness, 0)

	corners.BL_H.Size = UDim2.fromOffset(cornerLength, thickness)
	corners.BL_H.Position = UDim2.fromOffset(0, height - thickness)
	corners.BL_V.Size = UDim2.fromOffset(thickness, cornerLength)
	corners.BL_V.Position = UDim2.fromOffset(0, height - cornerLength)

	corners.BR_H.Size = UDim2.fromOffset(cornerLength, thickness)
	corners.BR_H.Position = UDim2.fromOffset(width - cornerLength, height - thickness)
	corners.BR_V.Size = UDim2.fromOffset(thickness, cornerLength)
	corners.BR_V.Position = UDim2.fromOffset(width - thickness, height - cornerLength)
end

function SVT:UpdateBox2D(target, visual, color)
	if not self.Config.ShowBox2D then
		if visual.Box2DFrame then
			visual.Box2DFrame.Visible = false
		end
		return
	end

	if not self.UI or not self.UI.Gui then
		return
	end

	local bounds = self:GetBox2DBounds(target)
	if not bounds then
		if visual.Box2DFrame then
			visual.Box2DFrame.Visible = false
		end
		return
	end

	if not visual.Box2DFrame then
		local frame = create("Frame", {
			Name = "SVT_Box2D",
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			Visible = true,
			ZIndex = 20,
		}, self.UI.Gui)

		local stroke = create("UIStroke", {
			Color = color,
			Thickness = self.Config.Box2DThickness,
			Transparency = 0,
			Enabled = true,
		}, frame)

		visual.Box2DFrame = frame
		visual.Box2DStroke = stroke
		visual.Box2DCorners = self:CreateBox2DCorners(frame)
	end

	visual.Box2DFrame.Position = UDim2.fromOffset(bounds.X, bounds.Y)
	visual.Box2DFrame.Size = UDim2.fromOffset(bounds.Width, bounds.Height)
	visual.Box2DFrame.Visible = true

	visual.Box2DStroke.Color = color
	visual.Box2DStroke.Thickness = self.Config.Box2DThickness
	visual.Box2DStroke.Enabled = self.Config.Box2DMode == "Completa"

	self:UpdateBox2DCorners(visual, color, bounds.Width, bounds.Height)
end

function SVT:GetTracerStartPosition()
	if not Camera then
		return Vector3.zero
	end

	if self.Config.TracerOrigin == "Camara" then
		return Camera.CFrame.Position
	end

	local viewportSize = Camera.ViewportSize
	local x = viewportSize.X * 0.5
	local y = viewportSize.Y * 0.5

	if self.Config.TracerOrigin == "Abajo" then
		y = viewportSize.Y - 35
	end

	local ray = Camera:ViewportPointToRay(x, y)
	return ray.Origin + (ray.Direction * 5)
end

function SVT:UpdateTracer(target, visual, color)
	if not self.Config.ShowTracers then
		if visual.TracerBeam then
			visual.TracerBeam.Enabled = false
		end
		return
	end

	if not visual.TracerBeam then
		local startPart = create("Part", {
			Name = "SVT_Tracer_Start",
			Anchored = true,
			CanCollide = false,
			CanTouch = false,
			CanQuery = false,
			Transparency = 1,
			Size = Vector3.new(0.1, 0.1, 0.1),
		}, visual.Folder)

		local endPart = create("Part", {
			Name = "SVT_Tracer_End",
			Anchored = true,
			CanCollide = false,
			CanTouch = false,
			CanQuery = false,
			Transparency = 1,
			Size = Vector3.new(0.1, 0.1, 0.1),
		}, visual.Folder)

		local startAttachment = create("Attachment", {
			Name = "SVT_Tracer_Start_Attachment",
		}, startPart)

		local endAttachment = create("Attachment", {
			Name = "SVT_Tracer_End_Attachment",
		}, endPart)

		local beam = create("Beam", {
			Name = "SVT_Tracer_Beam",
			Attachment0 = startAttachment,
			Attachment1 = endAttachment,
			FaceCamera = true,
			LightEmission = 0.35,
			LightInfluence = 0,
			Width0 = self.Config.TracerThickness,
			Width1 = self.Config.TracerThickness,
			Color = ColorSequence.new(color),
			Transparency = NumberSequence.new(0.15),
			Enabled = true,
		}, visual.Folder)

		visual.TracerStartPart = startPart
		visual.TracerEndPart = endPart
		visual.TracerStartAttachment = startAttachment
		visual.TracerEndAttachment = endAttachment
		visual.TracerBeam = beam
	end

	visual.TracerStartPart.CFrame = CFrame.new(self:GetTracerStartPosition())
	visual.TracerEndPart.CFrame = CFrame.new(target.Root.Position)
	visual.TracerBeam.Width0 = self.Config.TracerThickness
	visual.TracerBeam.Width1 = self.Config.TracerThickness
	visual.TracerBeam.Color = ColorSequence.new(color)
	visual.TracerBeam.Enabled = true
end

function SVT:UpdatePartVisibilityBoxes(target, visibilityData)

	local visual = self.Runtime.Visuals[target.Model]
	if not visual then
		return
	end

	if not self.Config.ShowBodyPartBoxes or not self.Config.VisibilityCheck then
		for _, box in pairs(visual.PartBoxes) do
			box.Visible = false
		end
		return
	end

	for part, visible in pairs(visibilityData.Parts) do
		if part and part:IsA("BasePart") then
			local box = visual.PartBoxes[part]

			if not box then
				box = create("BoxHandleAdornment", {
					Name = "SVT_PartBox_" .. part.Name,
					Adornee = part,
					AlwaysOnTop = true,
					ZIndex = 5,
					Size = part.Size + Vector3.new(0.04, 0.04, 0.04),
					Transparency = self.Config.BodyPartBoxTransparency,
					Visible = true,
				}, visual.Folder)

				visual.PartBoxes[part] = box
			end

			box.Adornee = part
			box.Size = part.Size + Vector3.new(0.04, 0.04, 0.04)
			box.Color3 = visible and self.Config.VisibleColor or self.Config.HiddenColor
			box.Transparency = self.Config.BodyPartBoxTransparency
			box.Visible = true
		end
	end
end


function SVT:GetHealthColor(ratio)
	if ratio >= 0.65 then
		return Color3.fromRGB(90, 255, 150)
	elseif ratio >= 0.35 then
		return Color3.fromRGB(255, 225, 80)
	elseif ratio >= 0.18 then
		return Color3.fromRGB(255, 150, 60)
	else
		return Color3.fromRGB(255, 70, 70)
	end
end

function SVT:UpdateHealthBar(target, visual)
	if not self.Config.ShowHealthBar then
		if visual.HealthBarBackground then
			visual.HealthBarBackground.Visible = false
		end
		if visual.HealthBarFill then
			visual.HealthBarFill.Visible = false
		end
		return
	end

	if not visual.HealthBarBackground then
		local bg = create("Frame", {
			Name = "SVT_HealthBar_Background",
			Size = UDim2.fromOffset(self.Config.HealthBarWidth, self.Config.HealthBarHeight),
			Position = UDim2.new(0.5, -self.Config.HealthBarWidth / 2, 1, -12),
			BackgroundColor3 = Color3.fromRGB(20, 24, 31),
			BackgroundTransparency = 0.15,
			BorderSizePixel = 0,
			Visible = true,
		}, visual.Billboard)

		create("UICorner", { CornerRadius = UDim.new(1, 0) }, bg)

		local fill = create("Frame", {
			Name = "SVT_HealthBar_Fill",
			Size = UDim2.fromScale(1, 1),
			Position = UDim2.fromScale(0, 0),
			BackgroundColor3 = Color3.fromRGB(90, 255, 150),
			BorderSizePixel = 0,
			Visible = true,
		}, bg)

		create("UICorner", { CornerRadius = UDim.new(1, 0) }, fill)

		visual.HealthBarBackground = bg
		visual.HealthBarFill = fill
	end

	local maxHealth = math.max(target.Humanoid.MaxHealth, 1)
	local ratio = math.clamp(target.Humanoid.Health / maxHealth, 0, 1)

	visual.HealthBarBackground.Size = UDim2.fromOffset(self.Config.HealthBarWidth, self.Config.HealthBarHeight)
	visual.HealthBarBackground.Position = UDim2.new(0.5, -self.Config.HealthBarWidth / 2, 1, -12)
	visual.HealthBarBackground.Visible = true

	visual.HealthBarFill.Size = UDim2.fromScale(ratio, 1)
	visual.HealthBarFill.BackgroundColor3 = self:GetHealthColor(ratio)
	visual.HealthBarFill.Visible = true
end


function SVT:GetSkeletonPairs(model)
	local pairs = {}

	local function add(startName, endName)
		local a = model:FindFirstChild(startName)
		local b = model:FindFirstChild(endName)

		if a and b and a:IsA("BasePart") and b:IsA("BasePart") then
			table.insert(pairs, {
				Key = startName .. "_to_" .. endName,
				A = a,
				B = b,
			})
		end
	end

	-- R15
	add("Head", "UpperTorso")
	add("UpperTorso", "LowerTorso")
	add("UpperTorso", "LeftUpperArm")
	add("LeftUpperArm", "LeftLowerArm")
	add("LeftLowerArm", "LeftHand")
	add("UpperTorso", "RightUpperArm")
	add("RightUpperArm", "RightLowerArm")
	add("RightLowerArm", "RightHand")
	add("LowerTorso", "LeftUpperLeg")
	add("LeftUpperLeg", "LeftLowerLeg")
	add("LeftLowerLeg", "LeftFoot")
	add("LowerTorso", "RightUpperLeg")
	add("RightUpperLeg", "RightLowerLeg")
	add("RightLowerLeg", "RightFoot")

	-- R6
	add("Head", "Torso")
	add("Torso", "Left Arm")
	add("Torso", "Right Arm")
	add("Torso", "Left Leg")
	add("Torso", "Right Leg")

	return pairs
end

function SVT:UpdateSkeleton(target, visual, color)
	if not self.Config.ShowSkeleton then
		for _, line in pairs(visual.SkeletonLines or {}) do
			if line.Beam then
				line.Beam.Enabled = false
			end
		end
		return
	end

	visual.SkeletonLines = visual.SkeletonLines or {}

	local activeLines = {}
	local pairsData = self:GetSkeletonPairs(target.Model)

	for _, pairData in ipairs(pairsData) do
		local key = pairData.Key
		activeLines[key] = true

		local line = visual.SkeletonLines[key]

		if not line then
			local startPart = create("Part", {
				Name = "SVT_Skeleton_Start_" .. key,
				Anchored = true,
				CanCollide = false,
				CanTouch = false,
				CanQuery = false,
				Transparency = 1,
				Size = Vector3.new(0.08, 0.08, 0.08),
			}, visual.Folder)

			local endPart = create("Part", {
				Name = "SVT_Skeleton_End_" .. key,
				Anchored = true,
				CanCollide = false,
				CanTouch = false,
				CanQuery = false,
				Transparency = 1,
				Size = Vector3.new(0.08, 0.08, 0.08),
			}, visual.Folder)

			local a0 = create("Attachment", {
				Name = "SVT_Skeleton_A0",
			}, startPart)

			local a1 = create("Attachment", {
				Name = "SVT_Skeleton_A1",
			}, endPart)

			local beam = create("Beam", {
				Name = "SVT_Skeleton_Beam_" .. key,
				Attachment0 = a0,
				Attachment1 = a1,
				FaceCamera = true,
				LightEmission = 0.35,
				Width0 = self.Config.SkeletonThickness,
				Width1 = self.Config.SkeletonThickness,
				Color = ColorSequence.new(color),
				Enabled = true,
			}, visual.Folder)

			line = {
				StartPart = startPart,
				EndPart = endPart,
				Beam = beam,
			}

			visual.SkeletonLines[key] = line
		end

		line.StartPart.CFrame = CFrame.new(pairData.A.Position)
		line.EndPart.CFrame = CFrame.new(pairData.B.Position)
		line.Beam.Width0 = self.Config.SkeletonThickness
		line.Beam.Width1 = self.Config.SkeletonThickness
		line.Beam.Color = ColorSequence.new(color)
		line.Beam.Enabled = true
	end

	for key, line in pairs(visual.SkeletonLines) do
		if not activeLines[key] and line.Beam then
			line.Beam.Enabled = false
		end
	end
end


function SVT:UpdateArrow(target, visual, color)
	if not self.Config.ShowArrows then
		if visual.ArrowLabel then
			visual.ArrowLabel.Visible = false
		end
		return
	end

	if not self.UI or not self.UI.Gui or not Camera or not target.Root then
		return
	end

	local viewportSize = Camera.ViewportSize
	local center = Vector2.new(viewportSize.X * 0.5, viewportSize.Y * 0.5)
	local screenPosition, onScreen = Camera:WorldToViewportPoint(target.Root.Position)
	local screenPoint = Vector2.new(screenPosition.X, screenPosition.Y)

	-- Si está en pantalla y frente a la cámara, no necesita flecha.
	if onScreen and screenPosition.Z > 0 then
		if visual.ArrowLabel then
			visual.ArrowLabel.Visible = false
		end
		return
	end

	if not visual.ArrowLabel then
		visual.ArrowLabel = create("TextLabel", {
			Name = "SVT_OffscreenArrow",
			Size = UDim2.fromOffset(self.Config.ArrowSize, self.Config.ArrowSize),
			BackgroundTransparency = 1,
			Text = "▲",
			TextColor3 = color,
			TextStrokeTransparency = 0.25,
			Font = Enum.Font.GothamBold,
			TextSize = self.Config.ArrowSize,
			ZIndex = 35,
			Visible = false,
		}, self.UI.Gui)
	end

	local direction = screenPoint - center

	-- Si el objetivo queda detrás de la cámara, invertimos la dirección para que la flecha apunte al borde correcto.
	if screenPosition.Z < 0 then
		direction = -direction
	end

	if direction.Magnitude < 1 then
		direction = Vector2.new(0, -1)
	else
		direction = direction.Unit
	end

	local margin = self.Config.ArrowMargin
	local halfSize = self.Config.ArrowSize * 0.5
	local maxX = (viewportSize.X * 0.5) - margin
	local maxY = (viewportSize.Y * 0.5) - margin

	local scale = math.min(
		math.abs(maxX / math.max(math.abs(direction.X), 0.001)),
		math.abs(maxY / math.max(math.abs(direction.Y), 0.001))
	)

	local finalPosition = center + (direction * scale)
	local angle = math.deg(math.atan2(direction.Y, direction.X)) + 90

	visual.ArrowLabel.Size = UDim2.fromOffset(self.Config.ArrowSize, self.Config.ArrowSize)
	visual.ArrowLabel.Position = UDim2.fromOffset(finalPosition.X - halfSize, finalPosition.Y - halfSize)
	visual.ArrowLabel.TextSize = self.Config.ArrowSize
	visual.ArrowLabel.TextColor3 = color
	visual.ArrowLabel.Rotation = angle
	visual.ArrowLabel.Visible = true
end

function SVT:UpdateVisual(target)
	local visibilityData = self:GetVisibilityData(target)

	if self.Config.OnlyVisible and not visibilityData.AnyVisible then
		self:RemoveVisual(target.Model)
		return
	end

	local visual = self.Runtime.Visuals[target.Model]

	if not visual then
		self:CreateVisual(target)
		visual = self.Runtime.Visuals[target.Model]
	end

	local color = getTargetColor(target)

	if self.Config.VisibilityCheck and self.Config.ColorMode == "Visibilidad" then
		color = visibilityData.AnyVisible and self.Config.VisibleColor or self.Config.HiddenColor
	end

	visual.Highlight.Enabled = self.Config.HighlightEnabled
	visual.Highlight.FillColor = color
	visual.Highlight.OutlineColor = color
	visual.Highlight.FillTransparency = self.Config.FillTransparency
	visual.Highlight.OutlineTransparency = self.Config.OutlineTransparency

	visual.Billboard.Adornee = target.Head
	visual.Billboard.MaxDistance = self.Config.MaxDistance

	local lines = {}

	if self.Config.ShowName then
		table.insert(lines, target.Name)
	end

	if self.Config.ShowDistance then
		table.insert(lines, target.Distance .. " studs")
	end

	if self.Config.ShowHealth then
		local hp = math.floor(target.Humanoid.Health)
		local maxHp = math.floor(target.Humanoid.MaxHealth)
		table.insert(lines, "Vida: " .. hp .. "/" .. maxHp)
	end

	if self.Config.VisibilityCheck then
		table.insert(lines, visibilityData.AnyVisible and "Visible" or "Oculto")
	end

	visual.Text.Text = table.concat(lines, "\n")
	visual.Billboard.Enabled = #lines > 0
	
	self:UpdateBox3D(target, visual, color)
	self:UpdateBox2D(target, visual, color)
	self:UpdateTracer(target, visual, color)
	self:UpdateSkeleton(target, visual, color)
	self:UpdateArrow(target, visual, color)
	self:UpdateHealthBar(target, visual)
	self:UpdatePartVisibilityBoxes(target, visibilityData)
end

function SVT:ApplyTheme()
	Theme = Themes[self.Config.CurrentTheme]

	if not self.UI then
		return
	end

	self.UI.Main.BackgroundColor3 = Theme.Background
	self.UI.Sidebar.BackgroundColor3 = Theme.Panel
	self.UI.Content.BackgroundColor3 = Theme.Panel
	self.UI.SearchBox.BackgroundColor3 = Theme.PanelLight
	self.UI.SearchBox.TextColor3 = Theme.Text
	self.UI.SearchBox.PlaceholderColor3 = Theme.MutedText
	self.UI.Title.TextColor3 = Theme.Text
	self.UI.InfoText.TextColor3 = Theme.MutedText
	self.UI.StatusLabel.TextColor3 = Theme.MutedText
	self.UI.Floating.BackgroundColor3 = Theme.Accent

	if self.UI.ShutdownBox then
		self.UI.ShutdownBox.BackgroundColor3 = Theme.Panel
	end

	if self.UI.ShutdownMessage then
		self.UI.ShutdownMessage.TextColor3 = Theme.MutedText
	end

	for _, button in pairs(self.UI.AllButtons) do
		if typeof(button) == "Instance" then
			if button:IsA("TextButton") or button:IsA("TextBox") then
				button.BackgroundColor3 = Theme.PanelLight
				button.TextColor3 = Theme.Text
			end
		end
	end

	if self.UI.Sliders then
		for _, slider in pairs(self.UI.Sliders) do
			slider.Fill.BackgroundColor3 = Theme.Accent
			slider.Knob.BackgroundColor3 = Theme.Text
		end
	end
end

function SVT:GetColorText(color)
	return "RGB(" .. math.floor(color.R * 255) .. ", " .. math.floor(color.G * 255) .. ", " .. math.floor(color.B * 255) .. ")"
end

function SVT:CycleColorMode()
	local currentIndex = 1

	for index, mode in ipairs(ColorModeOrder) do
		if mode == self.Config.ColorMode then
			currentIndex = index
			break
		end
	end

	local nextIndex = currentIndex + 1
	if nextIndex > #ColorModeOrder then
		nextIndex = 1
	end

	self.Config.ColorMode = ColorModeOrder[nextIndex]
	self.Config.UseTeamColor = self.Config.ColorMode == "Equipo"
end

function SVT:CycleColorKey(key)
	local current = self.Config[key]
	local nextColor = ColorEnginePalette[1]

	for index, color in ipairs(ColorEnginePalette) do
		if math.floor(color.R * 255) == math.floor(current.R * 255)
			and math.floor(color.G * 255) == math.floor(current.G * 255)
			and math.floor(color.B * 255) == math.floor(current.B * 255) then
			local nextIndex = index + 1
			if nextIndex > #ColorEnginePalette then
				nextIndex = 1
			end
			nextColor = ColorEnginePalette[nextIndex]
			break
		end
	end

	self.Config[key] = nextColor

	if key == "ManualColor" then
		self.Config.UseTeamColor = false
		if self.Config.ColorMode == "Equipo" then
			self.Config.ColorMode = "Manual"
		end
	end
end

function SVT:CreateUI()
	local playerGui = LocalPlayer:WaitForChild("PlayerGui")

	local gui = create("ScreenGui", {
		Name = "SVT_Interface",
		ResetOnSpawn = false,
		IgnoreGuiInset = true,
	}, playerGui)

	local main = create("Frame", {
		Name = "MainPanel",
		Size = UDim2.fromOffset(860, 570),
		Position = UDim2.fromScale(0.5, 0.5),
		AnchorPoint = Vector2.new(0.5, 0.5),
		BackgroundColor3 = Theme.Background,
		Visible = false,
	}, gui)

	create("UICorner", { CornerRadius = UDim.new(0, 18) }, main)

	local topBar = create("Frame", {
		Name = "TopBar",
		Size = UDim2.new(1, 0, 0, 44),
		BackgroundTransparency = 1,
	}, main)

	local closeBtn = create("TextButton", {
		Name = "CloseButton",
		Size = UDim2.fromOffset(34, 34),
		Position = UDim2.new(1, -42, 0, 6),
		BackgroundColor3 = Theme.PanelLight,
		Text = "X",
		TextColor3 = Theme.Text,
		Font = Enum.Font.GothamBold,
		TextSize = 14,
		AutoButtonColor = false,
	}, topBar)

	create("UICorner", { CornerRadius = UDim.new(1, 0) }, closeBtn)

	closeBtn.MouseButton1Click:Connect(function()
		self:ShowShutdownConfirm()
	end)


	local shutdownOverlay = create("Frame", {
		Name = "ShutdownConfirm",
		Size = UDim2.fromScale(1, 1),
		BackgroundColor3 = Color3.fromRGB(0, 0, 0),
		BackgroundTransparency = 0.25,
		Visible = false,
		ZIndex = 80,
	}, main)

	create("UICorner", { CornerRadius = UDim.new(0, 18) }, shutdownOverlay)

	local shutdownBox = create("Frame", {
		Name = "Box",
		Size = UDim2.fromOffset(430, 220),
		Position = UDim2.fromScale(0.5, 0.5),
		AnchorPoint = Vector2.new(0.5, 0.5),
		BackgroundColor3 = Theme.Panel,
		ZIndex = 81,
	}, shutdownOverlay)

	create("UICorner", { CornerRadius = UDim.new(0, 16) }, shutdownBox)

	local shutdownTitle = create("TextLabel", {
		Name = "Title",
		Size = UDim2.new(1, -30, 0, 36),
		Position = UDim2.fromOffset(15, 15),
		BackgroundTransparency = 1,
		Text = "Cerrar SVT totalmente",
		TextColor3 = Theme.Text,
		Font = Enum.Font.GothamBold,
		TextSize = 20,
		TextXAlignment = Enum.TextXAlignment.Left,
		ZIndex = 82,
	}, shutdownBox)

	local shutdownMessage = create("TextLabel", {
		Name = "Message",
		Size = UDim2.new(1, -30, 0, 95),
		Position = UDim2.fromOffset(15, 58),
		BackgroundTransparency = 1,
		Text = "",
		TextColor3 = Theme.MutedText,
		Font = Enum.Font.Gotham,
		TextSize = 14,
		TextWrapped = true,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextYAlignment = Enum.TextYAlignment.Top,
		ZIndex = 82,
	}, shutdownBox)

	local cancelShutdown = create("TextButton", {
		Name = "CancelShutdown",
		Size = UDim2.fromOffset(175, 36),
		Position = UDim2.fromOffset(30, 165),
		BackgroundColor3 = Theme.PanelLight,
		Text = "Cancelar",
		TextColor3 = Theme.Text,
		Font = Enum.Font.GothamSemibold,
		TextSize = 14,
		AutoButtonColor = false,
		ZIndex = 82,
	}, shutdownBox)

	create("UICorner", { CornerRadius = UDim.new(0, 8) }, cancelShutdown)

	local confirmShutdown = create("TextButton", {
		Name = "ConfirmShutdown",
		Size = UDim2.fromOffset(175, 36),
		Position = UDim2.fromOffset(225, 165),
		BackgroundColor3 = Color3.fromRGB(180, 55, 65),
		Text = "Cerrar todo",
		TextColor3 = Color3.fromRGB(255, 255, 255),
		Font = Enum.Font.GothamBold,
		TextSize = 14,
		AutoButtonColor = false,
		ZIndex = 82,
	}, shutdownBox)

	create("UICorner", { CornerRadius = UDim.new(0, 8) }, confirmShutdown)

	cancelShutdown.MouseButton1Click:Connect(function()
		self:HideShutdownConfirm()
	end)

	confirmShutdown.MouseButton1Click:Connect(function()
		self:Shutdown()
	end)

	local sidebar = create("Frame", {
		Name = "Sidebar",
		Size = UDim2.new(0, 210, 1, 0),
		BackgroundColor3 = Theme.Panel,
	}, main)

	create("UICorner", { CornerRadius = UDim.new(0, 18) }, sidebar)

	local logoImage = create("ImageLabel", {
		Size = UDim2.fromOffset(52, 52),
		Position = UDim2.fromOffset(14, 12),
		BackgroundTransparency = 1,
		Image = self.Config.LogoImage,
		Visible = self.Config.LogoImage ~= "",
		ScaleType = Enum.ScaleType.Fit,
	}, sidebar)

	local logoText = create("TextLabel", {
		Size = UDim2.new(1, -80, 0, 60),
		Position = UDim2.fromOffset(74, 10),
		BackgroundTransparency = 1,
		Text = "SVT\nVisión Táctica",
		TextColor3 = Theme.Text,
		Font = Enum.Font.GothamBold,
		TextSize = 15,
		TextXAlignment = Enum.TextXAlignment.Left,
	}, sidebar)

	local statusDot = create("Frame", {
		Size = UDim2.fromOffset(10, 10),
		Position = UDim2.fromOffset(16, 84),
		BackgroundColor3 = Color3.fromRGB(255, 90, 90),
	}, sidebar)

	create("UICorner", { CornerRadius = UDim.new(1, 0) }, statusDot)

	local statusLabel = create("TextLabel", {
		Size = UDim2.new(1, -35, 0, 20),
		Position = UDim2.fromOffset(34, 79),
		BackgroundTransparency = 1,
		Text = "Desactivado",
		TextColor3 = Theme.MutedText,
		Font = Enum.Font.Gotham,
		TextSize = 12,
		TextXAlignment = Enum.TextXAlignment.Left,
	}, sidebar)

	local content = create("Frame", {
		Name = "Content",
		Size = UDim2.new(1, -230, 1, -20),
		Position = UDim2.fromOffset(220, 10),
		BackgroundColor3 = Theme.Panel,
	}, main)

	create("UICorner", { CornerRadius = UDim.new(0, 14) }, content)

	local title = create("TextLabel", {
		Size = UDim2.new(1, -60, 0, 42),
		Position = UDim2.fromOffset(15, 10),
		BackgroundTransparency = 1,
		Text = "Inicio",
		TextColor3 = Theme.Text,
		Font = Enum.Font.GothamBold,
		TextSize = 24,
		TextXAlignment = Enum.TextXAlignment.Left,
	}, content)

	local searchBox = create("TextBox", {
		Name = "SearchBox",
		Size = UDim2.new(1, -30, 0, 36),
		Position = UDim2.fromOffset(15, 55),
		BackgroundColor3 = Theme.PanelLight,
		Text = "",
		PlaceholderText = "Buscar opciones...",
		PlaceholderColor3 = Theme.MutedText,
		TextColor3 = Theme.Text,
		Font = Enum.Font.Gotham,
		TextSize = 14,
		ClearTextOnFocus = false,
	}, content)

	create("UICorner", { CornerRadius = UDim.new(0, 10) }, searchBox)

	local body = create("Frame", {
		Size = UDim2.new(1, -30, 1, -110),
		Position = UDim2.fromOffset(15, 100),
		BackgroundTransparency = 1,
	}, content)

	local infoText = create("TextLabel", {
		Size = UDim2.new(1, 0, 0, 130),
		Position = UDim2.fromOffset(0, 0),
		BackgroundTransparency = 1,
		TextColor3 = Theme.MutedText,
		Font = Enum.Font.Gotham,
		TextSize = 15,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextYAlignment = Enum.TextYAlignment.Top,
		TextWrapped = true,
		Text = "",
	}, body)

	local buttonsFolder = create("ScrollingFrame", {
		Name = "ButtonsFolder",
		Size = UDim2.new(1, 0, 1, -140),
		Position = UDim2.fromOffset(0, 150),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ScrollBarThickness = 6,
		ScrollingDirection = Enum.ScrollingDirection.XY,
		CanvasSize = UDim2.fromOffset(1250, 980),
		AutomaticCanvasSize = Enum.AutomaticSize.None,
		ClipsDescendants = true,
		Active = true,
	}, body)

	local allButtons = {}
	local uiButtons = {}

	-- Indicadores visuales para opciones activables.
	-- Si el valor de Config está en false, el círculo se ve oscuro; si está true, se ve verde.
	local toggleButtonKeys = {
		ToggleSVT = "Enabled",
		ShowName = "ShowName",
		ShowDistance = "ShowDistance",
		ShowHealth = "ShowHealth",
		ShowHealthBar = "ShowHealthBar",
		HighlightEnabled = "HighlightEnabled",
		ShowBox3D = "ShowBox3D",
		ShowBox2D = "ShowBox2D",
		ShowTracers = "ShowTracers",
		ShowSkeleton = "ShowSkeleton",
		ShowArrows = "ShowArrows",
		ShowPlayers = "ShowPlayers",
		ShowNPCs = "ShowNPCs",
		ShowDummies = "ShowDummies",
		ShowBosses = "ShowBosses",
		ShowObjectives = "ShowObjectives",
		FilterAllies = "FilterAllies",
		FilterEnemies = "FilterEnemies",
		FilterNeutralPlayers = "FilterNeutralPlayers",
		VisibilityCheck = "VisibilityCheck",
		OnlyVisible = "OnlyVisible",
		ShowBodyPartBoxes = "ShowBodyPartBoxes",
		TeamColor = "UseTeamColor",
		AutoSave = "AutoSave",
		PriorityMode = "TargetPriorityMode",
		ToggleDebug = "DebugVisible",
		DebugCompact = "DebugCompact",
	}


	local function makeButton(id, text, pos, callback, helpText)
		local btn = create("TextButton", {
			Name = id,
			Size = UDim2.fromOffset(270, 34),
			Position = pos,
			BackgroundColor3 = Theme.PanelLight,
			Text = text,
			TextColor3 = Theme.Text,
			Font = Enum.Font.GothamSemibold,
			TextSize = 14,
			TextXAlignment = Enum.TextXAlignment.Left,
			AutoButtonColor = false,
			Visible = false,
		}, buttonsFolder)

		create("UICorner", { CornerRadius = UDim.new(0, 8) }, btn)
		create("UIPadding", { PaddingLeft = UDim.new(0, 12), PaddingRight = UDim.new(0, 38) }, btn)

		local stateDot = nil
		if toggleButtonKeys[id] then
			stateDot = create("Frame", {
				Name = id .. "_State",
				Size = UDim2.fromOffset(12, 12),
				Position = UDim2.fromOffset(pos.X.Offset + 244, pos.Y.Offset + 11),
				BackgroundColor3 = Color3.fromRGB(30, 35, 42),
				Visible = false,
			}, buttonsFolder)
			create("UICorner", { CornerRadius = UDim.new(1, 0) }, stateDot)
			allButtons[id .. "_State"] = stateDot
		end

		local help = create("TextButton", {
			Name = id .. "_Help",
			Size = UDim2.fromOffset(28, 28),
			Position = UDim2.fromOffset(pos.X.Offset + 278, pos.Y.Offset + 3),
			BackgroundColor3 = Theme.PanelLight,
			Text = "ⓘ",
			TextColor3 = Theme.MutedText,
			Font = Enum.Font.GothamBold,
			TextSize = 14,
			AutoButtonColor = false,
			Visible = false,
		}, buttonsFolder)

		create("UICorner", { CornerRadius = UDim.new(1, 0) }, help)

		btn.MouseButton1Click:Connect(function()
			callback()
			markChanged()
			self.Runtime.HelpText = nil
			self.Runtime.HelpPage = nil
			self:RefreshUI(true)
		end)

		help.MouseButton1Click:Connect(function()
			self.Runtime.HelpText = "ⓘ " .. text .. "\n\n" .. (helpText or "Sin descripción.")
			self.Runtime.HelpPage = self.Runtime.CurrentPage
			self:RefreshUI(true)
		end)

		allButtons[id] = btn
		allButtons[id .. "_Help"] = help
		uiButtons[id] = btn

		return btn
	end


	local advancedControls = {}

	local function makeInput(id, placeholder, pos, helpText)
		local box = create("TextBox", {
			Name = id,
			Size = UDim2.fromOffset(170, 34),
			Position = pos,
			BackgroundColor3 = Theme.PanelLight,
			Text = "",
			PlaceholderText = placeholder,
			PlaceholderColor3 = Theme.MutedText,
			TextColor3 = Theme.Text,
			Font = Enum.Font.GothamSemibold,
			TextSize = 14,
			ClearTextOnFocus = false,
			Visible = false,
		}, buttonsFolder)

		create("UICorner", { CornerRadius = UDim.new(0, 8) }, box)

		local help = create("TextButton", {
			Name = id .. "_Help",
			Size = UDim2.fromOffset(28, 28),
			Position = UDim2.fromOffset(pos.X.Offset + 178, pos.Y.Offset + 3),
			BackgroundColor3 = Theme.PanelLight,
			Text = "ⓘ",
			TextColor3 = Theme.MutedText,
			Font = Enum.Font.GothamBold,
			TextSize = 14,
			AutoButtonColor = false,
			Visible = false,
		}, buttonsFolder)

		create("UICorner", { CornerRadius = UDim.new(1, 0) }, help)

		help.MouseButton1Click:Connect(function()
			self.Runtime.HelpText = "ⓘ " .. placeholder .. "\n\n" .. (helpText or "Escribe un valor numérico válido.")
			self.Runtime.HelpPage = self.Runtime.CurrentPage
			self:RefreshUI(true)
		end)

		advancedControls[id] = box
		advancedControls[id .. "_Help"] = help
		allButtons[id] = box
		allButtons[id .. "_Help"] = help

		return box
	end

	local function makeSmallButton(id, text, pos, callback, helpText)
		local btn = makeButton(id, text, pos, callback, helpText)
		btn.Size = UDim2.fromOffset(130, 34)

		local help = allButtons[id .. "_Help"]
		if help then
			help.Position = UDim2.fromOffset(pos.X.Offset + 138, pos.Y.Offset + 3)
		end

		return btn
	end

	local function makeSlider(id, labelText, pos, key, minValue, maxValue, helpText)
		local container = create("Frame", {
			Name = id,
			Size = UDim2.fromOffset(300, 50),
			Position = pos,
			BackgroundTransparency = 1,
			Visible = false,
		}, buttonsFolder)

		local label = create("TextLabel", {
			Name = "Label",
			Size = UDim2.fromOffset(170, 20),
			Position = UDim2.fromOffset(0, 0),
			BackgroundTransparency = 1,
			Text = labelText,
			TextColor3 = Theme.Text,
			Font = Enum.Font.GothamSemibold,
			TextSize = 13,
			TextXAlignment = Enum.TextXAlignment.Left,
		}, container)

		local valueLabel = create("TextLabel", {
			Name = "Value",
			Size = UDim2.fromOffset(100, 20),
			Position = UDim2.fromOffset(180, 0),
			BackgroundTransparency = 1,
			Text = "",
			TextColor3 = Theme.MutedText,
			Font = Enum.Font.Gotham,
			TextSize = 13,
			TextXAlignment = Enum.TextXAlignment.Right,
		}, container)

		local track = create("Frame", {
			Name = "Track",
			Size = UDim2.fromOffset(280, 8),
			Position = UDim2.fromOffset(0, 30),
			BackgroundColor3 = Theme.PanelLight,
		}, container)

		create("UICorner", { CornerRadius = UDim.new(1, 0) }, track)

		local fill = create("Frame", {
			Name = "Fill",
			Size = UDim2.fromScale(0, 1),
			BackgroundColor3 = Theme.Accent,
		}, track)

		create("UICorner", { CornerRadius = UDim.new(1, 0) }, fill)

		local knob = create("TextButton", {
			Name = "Knob",
			Size = UDim2.fromOffset(18, 18),
			Position = UDim2.fromOffset(-9, -5),
			BackgroundColor3 = Theme.Text,
			Text = "",
			AutoButtonColor = false,
		}, track)

		create("UICorner", { CornerRadius = UDim.new(1, 0) }, knob)

		local help = create("TextButton", {
			Name = id .. "_Help",
			Size = UDim2.fromOffset(28, 28),
			Position = UDim2.fromOffset(288, 20),
			BackgroundColor3 = Theme.PanelLight,
			Text = "ⓘ",
			TextColor3 = Theme.MutedText,
			Font = Enum.Font.GothamBold,
			TextSize = 14,
			AutoButtonColor = false,
		}, container)

		create("UICorner", { CornerRadius = UDim.new(1, 0) }, help)

		local dragging = false

		local function setFromAlpha(alpha)
			alpha = math.clamp(alpha, 0, 1)
			self.Config[key] = minValue + ((maxValue - minValue) * alpha)
			markChanged()
			self:RefreshUI(true)
		end

		local function inputToAlpha(input)
			local rel = (input.Position.X - track.AbsolutePosition.X) / math.max(track.AbsoluteSize.X, 1)
			return math.clamp(rel, 0, 1)
		end

		track.InputBegan:Connect(function(input)
			if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
				dragging = true
				setFromAlpha(inputToAlpha(input))
			end
		end)

		knob.InputBegan:Connect(function(input)
			if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
				dragging = true
			end
		end)

		UserInputService.InputChanged:Connect(function(input)
			if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
				setFromAlpha(inputToAlpha(input))
			end
		end)

		UserInputService.InputEnded:Connect(function(input)
			if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
				dragging = false
			end
		end)

		help.MouseButton1Click:Connect(function()
			self.Runtime.HelpText = "ⓘ " .. labelText .. "\n\n" .. (helpText or "Arrastra el slider para cambiar el valor.")
			self.Runtime.HelpPage = self.Runtime.CurrentPage
			self:RefreshUI(true)
		end)

		advancedControls[id] = container
		advancedControls[id .. "_Help"] = help
		allButtons[id] = container
		allButtons[id .. "_Help"] = help

		return {
			Container = container,
			Fill = fill,
			Knob = knob,
			ValueLabel = valueLabel,
			Key = key,
			Min = minValue,
			Max = maxValue,
		}
	end

	local sliders = {}
	local inputs = {}

	inputs.MaxDistance = makeInput("MaxDistanceInput", "Distancia manual", UDim2.fromOffset(150, 20), "Acepta valores como 500 o 500 studs. Rango permitido: 100 a 3000.")
	inputs.FillTransparency = makeInput("TransparencyInput", "Transparencia manual", UDim2.fromOffset(150, 60), "Acepta valores como 0.45 o 45%. Rango permitido: 0 a 1.")
	inputs.MaxRenderTargets = makeInput("MaxTargetsInput", "Objetivos máximos", UDim2.fromOffset(150, 100), "Define cuántos objetivos puede renderizar como máximo. Rango permitido: 1 a 150.")
	inputs.FilterName = makeInput("FilterNameInput", "Nombre objetivo", UDim2.fromOffset(310, 150), "Escribe parte del nombre del objetivo que quieres mostrar. Déjalo vacío para mostrar todos.")
	inputs.MinDistance = makeInput("MinDistanceInput", "Distancia mínima", UDim2.fromOffset(310, 190), "Oculta objetivos más cercanos que esta distancia. Usa 0 para desactivar este filtro.")
	inputs.Box3DThickness = makeInput("Box3DThicknessInput", "Grosor manual", UDim2.fromOffset(910, 220), "Acepta valores como 0.035. Rango permitido: 0.01 a 0.15.")

	sliders.MaxDistance = makeSlider("MaxDistanceSlider", "Distancia máxima", UDim2.fromOffset(0, 180), "MaxDistance", 100, 3000, "Controla hasta qué distancia se renderizan los objetivos.")
	sliders.FillTransparency = makeSlider("TransparencySlider", "Transparencia Highlight", UDim2.fromOffset(0, 240), "FillTransparency", 0, 1, "Controla la transparencia del relleno del Highlight.")
	sliders.MaxRenderTargets = makeSlider("MaxTargetsSlider", "Objetivos máximos", UDim2.fromOffset(0, 300), "MaxRenderTargets", 1, 150, "Limita cuántos objetivos puede renderizar el SVT para cuidar rendimiento.")
	sliders.MinDistance = makeSlider("MinDistanceSlider", "Distancia mínima", UDim2.fromOffset(310, 220), "MinDistance", 0, 3000, "Oculta objetivos más cercanos que esta distancia. 0 desactiva el filtro.")
	sliders.Box3DThickness = makeSlider("Box3DThicknessSlider", "Grosor Caja 3D", UDim2.fromOffset(310, 220), "Box3DThickness", 0.01, 0.15, "Controla el grosor de las líneas de la caja 3D.")
	sliders.Box2DThickness = makeSlider("Box2DThicknessSlider", "Grosor Caja 2D", UDim2.fromOffset(610, 260), "Box2DThickness", 1, 8, "Controla el grosor de la caja 2D.")
	sliders.TracerThickness = makeSlider("TracerThicknessSlider", "Grosor Tracer", UDim2.fromOffset(610, 300), "TracerThickness", 0.01, 0.18, "Controla el grosor de los tracers.")
	sliders.SkeletonThickness = makeSlider("SkeletonThicknessSlider", "Grosor Skeleton", UDim2.fromOffset(310, 340), "SkeletonThickness", 0.01, 0.18, "Controla el grosor de las líneas del skeleton.")
	sliders.ArrowSize = makeSlider("ArrowSizeSlider", "Tamaño Flechas", UDim2.fromOffset(310, 380), "ArrowSize", 18, 64, "Controla el tamaño de las flechas fuera de pantalla.")

	makeSmallButton("ApplyPerformanceValues", "Aplicar", UDim2.fromOffset(330, 20), function()
		local distanceValue = clampNumber(parseNumberFromText(inputs.MaxDistance.Text), 100, 3000)
		if distanceValue then
			self.Config.MaxDistance = distanceValue
		end

		local transparencyValue = clampNumber(parseNumberFromText(inputs.FillTransparency.Text), 0, 1)
		if transparencyValue then
			self.Config.FillTransparency = transparencyValue
		end

		local maxTargetsValue = clampNumber(parseNumberFromText(inputs.MaxRenderTargets.Text), 1, 150)
		if maxTargetsValue then
			self.Config.MaxRenderTargets = math.floor(maxTargetsValue)
		end
	end, "Aplica distancia, transparencia y máximo de objetivos escritos manualmente.")

	makeSmallButton("ResetPerformanceValues", "Restablecer", UDim2.fromOffset(330, 60), function()
		self.Config.MaxDistance = 500
		self.Config.FillTransparency = 0.65
		self.Config.MaxRenderTargets = 40
		self.Config.TargetPriorityMode = "Cercanos"
	end, "Restablece distancia, transparencia, prioridad y máximo de objetivos a los valores base.")

	makeButton("PriorityMode", "Prioridad: cercanos", UDim2.fromOffset(330, 130), function()
		if self.Config.TargetPriorityMode == "Cercanos" then
			self.Config.TargetPriorityMode = "Ninguna"
		else
			self.Config.TargetPriorityMode = "Cercanos"
		end
	end, "Cuando está en Cercanos, el SVT renderiza primero los objetivos más cercanos si se alcanza el límite máximo.")

	makeSmallButton("ApplyVisualValues", "Aplicar", UDim2.fromOffset(910, 300), function()
		local thicknessValue = clampNumber(parseNumberFromText(inputs.Box3DThickness.Text), 0.01, 0.15)
		if thicknessValue then
			self.Config.Box3DThickness = thicknessValue
		end
	end, "Aplica el grosor de Caja 3D escrito manualmente.")

	makeSmallButton("ResetVisualValues", "Restablecer", UDim2.fromOffset(1050, 300), function()
		self.Config.Box3DThickness = 0.035
		self.Config.Box3DPadding = 0.25
	end, "Restablece los valores visuales avanzados.")

	makeButton("ToggleSVT", "Activar / Desactivar SVT", UDim2.fromOffset(0, 20), function()
		self:Toggle()
	end, "Activa o desactiva todo el sistema visual SVT.")

	makeButton("ShowName", "Mostrar nombre", UDim2.fromOffset(0, 20), function()
		self.Config.ShowName = not self.Config.ShowName
	end, "Muestra el nombre del jugador o NPC sobre el objetivo.")

	makeButton("ShowDistance", "Mostrar distancia", UDim2.fromOffset(0, 60), function()
		self.Config.ShowDistance = not self.Config.ShowDistance
	end, "Muestra la distancia en studs desde la cámara hasta el objetivo.")

	makeButton("ShowHealth", "Mostrar vida", UDim2.fromOffset(0, 100), function()
		self.Config.ShowHealth = not self.Config.ShowHealth
	end, "Muestra la vida actual y máxima del objetivo.")

	makeButton("ShowHealthBar", "Barra de vida", UDim2.fromOffset(0, 140), function()
		self.Config.ShowHealthBar = not self.Config.ShowHealthBar
	end, "Muestra una barra visual de vida que cambia de color según el porcentaje de salud.")

	makeButton("HighlightEnabled", "Resaltado Highlight", UDim2.fromOffset(0, 180), function()
		self.Config.HighlightEnabled = not self.Config.HighlightEnabled
	end, "Activa o desactiva el contorno/relleno del objetivo.")

	makeButton("ShowBox3D", "Caja 3D", UDim2.fromOffset(0, 220), function()
		self.Config.ShowBox3D = not self.Config.ShowBox3D
	end, "Activa o desactiva la caja 3D alrededor del objetivo.")

	makeButton("ShowBox2D", "Caja 2D", UDim2.fromOffset(0, 260), function()
		self.Config.ShowBox2D = not self.Config.ShowBox2D
	end, "Activa o desactiva la caja 2D proyectada en pantalla.")

	makeButton("Box2DMode", "Modo Caja 2D", UDim2.fromOffset(310, 260), function()
		if self.Config.Box2DMode == "Completa" then
			self.Config.Box2DMode = "Esquinas"
		else
			self.Config.Box2DMode = "Completa"
		end
	end, "Cambia la Caja 2D entre modo completo y modo esquinas.")

	makeButton("Box2DThicknessPlus", "Grosor caja 2D +", UDim2.fromOffset(910, 260), function()
		self.Config.Box2DThickness = math.clamp(self.Config.Box2DThickness + 1, 1, 8)
	end, "Aumenta el grosor de la Caja 2D.")

	makeButton("Box2DThicknessMinus", "Grosor caja 2D -", UDim2.fromOffset(1050, 260), function()
		self.Config.Box2DThickness = math.clamp(self.Config.Box2DThickness - 1, 1, 8)
	end, "Reduce el grosor de la Caja 2D.")

	makeButton("Box3DThicknessPlus", "Grosor caja 3D +", UDim2.fromOffset(910, 220), function()
		self.Config.Box3DThickness = math.clamp(self.Config.Box3DThickness + 0.01, 0.01, 0.15)
	end, "Aumenta el grosor de las líneas de la caja 3D.")

	makeButton("Box3DThicknessMinus", "Grosor caja 3D -", UDim2.fromOffset(1050, 220), function()
		self.Config.Box3DThickness = math.clamp(self.Config.Box3DThickness - 0.01, 0.01, 0.15)
	end, "Reduce el grosor de las líneas de la caja 3D.")

	makeButton("ShowTracers", "Tracers", UDim2.fromOffset(0, 300), function()
		self.Config.ShowTracers = not self.Config.ShowTracers
	end, "Activa o desactiva líneas tácticas desde la pantalla/cámara hacia los objetivos.")

	makeButton("TracerThicknessPlus", "Grosor tracer +", UDim2.fromOffset(910, 300), function()
		self.Config.TracerThickness = math.clamp(self.Config.TracerThickness + 0.01, 0.01, 0.18)
	end, "Aumenta el grosor de los tracers.")

	makeButton("TracerThicknessMinus", "Grosor tracer -", UDim2.fromOffset(1050, 300), function()
		self.Config.TracerThickness = math.clamp(self.Config.TracerThickness - 0.01, 0.01, 0.18)
	end, "Reduce el grosor de los tracers.")

	makeButton("TracerOrigin", "Origen tracer", UDim2.fromOffset(310, 300), function()
		if self.Config.TracerOrigin == "Abajo" then
			self.Config.TracerOrigin = "Centro"
		elseif self.Config.TracerOrigin == "Centro" then
			self.Config.TracerOrigin = "Camara"
		else
			self.Config.TracerOrigin = "Abajo"
		end
	end, "Cambia el origen del tracer entre Abajo, Centro y Cámara.")

	makeButton("ShowSkeleton", "Skeleton", UDim2.fromOffset(0, 340), function()
		self.Config.ShowSkeleton = not self.Config.ShowSkeleton
	end, "Activa o desactiva el esqueleto táctico. Detecta automáticamente rigs R6 y R15 cuando las partes existen.")

	makeButton("SkeletonThicknessPlus", "Grosor skeleton +", UDim2.fromOffset(910, 340), function()
		self.Config.SkeletonThickness = math.clamp(self.Config.SkeletonThickness + 0.01, 0.01, 0.18)
	end, "Aumenta el grosor de las líneas del skeleton.")

	makeButton("SkeletonThicknessMinus", "Grosor skeleton -", UDim2.fromOffset(1050, 340), function()
		self.Config.SkeletonThickness = math.clamp(self.Config.SkeletonThickness - 0.01, 0.01, 0.18)
	end, "Reduce el grosor de las líneas del skeleton.")

	makeButton("ShowArrows", "Flechas fuera de pantalla", UDim2.fromOffset(0, 380), function()
		self.Config.ShowArrows = not self.Config.ShowArrows
	end, "Muestra una flecha en el borde de la pantalla cuando el objetivo está fuera de vista.")

	makeButton("ShowPlayers", "Mostrar jugadores", UDim2.fromOffset(0, 20), function()
		self.Config.ShowPlayers = not self.Config.ShowPlayers
	end, "Incluye jugadores como objetivos del SVT.")

	makeButton("ShowNPCs", "Mostrar NPCs", UDim2.fromOffset(0, 60), function()
		self.Config.ShowNPCs = not self.Config.ShowNPCs
	end, "Incluye modelos con Humanoid como NPCs detectables.")

	makeButton("ShowDummies", "Mostrar Dummies", UDim2.fromOffset(0, 100), function()
		self.Config.ShowDummies = not self.Config.ShowDummies
	end, "Incluye modelos tipo Dummy. Se detectan por nombre, Attributes o Tags.")

	makeButton("ShowBosses", "Mostrar Bosses", UDim2.fromOffset(0, 140), function()
		self.Config.ShowBosses = not self.Config.ShowBosses
	end, "Incluye modelos marcados como Boss/Jefe por nombre, Attributes o Tags.")

	makeButton("ShowObjectives", "Mostrar Objetivos", UDim2.fromOffset(0, 180), function()
		self.Config.ShowObjectives = not self.Config.ShowObjectives
	end, "Incluye modelos marcados como Objective/Objetivo por nombre, Attributes o Tags.")

	makeButton("FilterAllies", "Filtrar aliados", UDim2.fromOffset(310, 20), function()
		self.Config.FilterAllies = not self.Config.FilterAllies
	end, "Si está activo junto con otros filtros de relación, permite mostrar aliados.")

	makeButton("FilterEnemies", "Filtrar enemigos", UDim2.fromOffset(310, 60), function()
		self.Config.FilterEnemies = not self.Config.FilterEnemies
	end, "Si está activo junto con otros filtros de relación, permite mostrar enemigos.")

	makeButton("FilterNeutralPlayers", "Filtrar neutrales", UDim2.fromOffset(310, 100), function()
		self.Config.FilterNeutralPlayers = not self.Config.FilterNeutralPlayers
	end, "Permite mostrar jugadores neutrales, sin equipo o sin clasificación aliado/enemigo.")

	makeSmallButton("ApplyFilters", "Aplicar", UDim2.fromOffset(620, 150), function()
		self.Config.NameFilter = inputs.FilterName.Text or ""

		local minDistanceValue = clampNumber(parseNumberFromText(inputs.MinDistance.Text), 0, 3000)
		if minDistanceValue then
			self.Config.MinDistance = minDistanceValue
		end
	end, "Aplica el filtro por nombre y distancia mínima.")

	makeSmallButton("ResetFilters", "Restablecer", UDim2.fromOffset(760, 150), function()
		self.Config.FilterAllies = false
		self.Config.FilterEnemies = false
		self.Config.FilterNeutralPlayers = false
		self.Config.NameFilter = ""
		self.Config.MinDistance = 0
		if inputs.FilterName then inputs.FilterName.Text = "" end
		if inputs.MinDistance then inputs.MinDistance.Text = "" end
	end, "Restablece los filtros avanzados.")

	makeButton("VisibilityCheck", "Detectar visibilidad", UDim2.fromOffset(0, 20), function()
		self.Config.VisibilityCheck = not self.Config.VisibilityCheck
	end, "Usa raycast para saber si el objetivo está visible o detrás de una pared.")

	makeButton("OnlyVisible", "Solo visibles", UDim2.fromOffset(0, 60), function()
		self.Config.OnlyVisible = not self.Config.OnlyVisible
	end, "Si está activo, oculta objetivos completamente tapados.")

	makeButton("VisibilityMode", "Modo visibilidad", UDim2.fromOffset(0, 100), function()
		if self.Config.VisibilityMode == "Basico" then
			self.Config.VisibilityMode = "Partes"
		else
			self.Config.VisibilityMode = "Basico"
		end
	end, "Básico revisa HumanoidRootPart. Partes revisa cabeza, torso, brazos y piernas.")

	makeButton("ShowBodyPartBoxes", "Marcar partes visibles", UDim2.fromOffset(0, 140), function()
		self.Config.ShowBodyPartBoxes = not self.Config.ShowBodyPartBoxes
	end, "Dibuja cajas sobre partes visibles u ocultas.")

	makeButton("ColorModeCycle", "Modo de color", UDim2.fromOffset(0, 20), function()
		self:CycleColorMode()
	end, "Cambia el modo central del Color Engine: Visibilidad, Manual, Equipo o Tipo.")

	makeButton("TeamColor", "Color por equipo", UDim2.fromOffset(0, 60), function()
		self.Config.UseTeamColor = not self.Config.UseTeamColor
		self.Config.ColorMode = self.Config.UseTeamColor and "Equipo" or "Manual"
	end, "Usa el color del equipo del jugador. Si eliges un color manual, esta opción se desactiva automáticamente.")

	makeButton("CycleManualColor", "Ciclar color manual", UDim2.fromOffset(0, 100), function()
		self:CycleColorKey("ManualColor")
	end, "Cambia el color manual global usando la paleta central del Color Engine.")

	makeButton("CycleVisibleColor", "Ciclar color visible", UDim2.fromOffset(310, 20), function()
		self:CycleColorKey("VisibleColor")
	end, "Cambia el color usado cuando el objetivo está visible.")

	makeButton("CycleHiddenColor", "Ciclar color oculto", UDim2.fromOffset(310, 60), function()
		self:CycleColorKey("HiddenColor")
	end, "Cambia el color usado cuando el objetivo está oculto detrás de algo.")

	makeButton("CycleAllyColor", "Ciclar color aliado", UDim2.fromOffset(620, 20), function()
		self:CycleColorKey("AllyColor")
	end, "Cambia el color para aliados cuando el modo de color es Tipo.")

	makeButton("CycleEnemyColor", "Ciclar color enemigo", UDim2.fromOffset(620, 60), function()
		self:CycleColorKey("EnemyColor")
	end, "Cambia el color para enemigos cuando el modo de color es Tipo.")

	makeButton("CycleNPCColor", "Ciclar color NPC", UDim2.fromOffset(620, 100), function()
		self:CycleColorKey("NPCColor")
	end, "Cambia el color para NPCs cuando el modo de color es Tipo.")

	--// Color Engine inicial: colores manuales globales
	makeButton("ManualCyan", "Manual: celeste", UDim2.fromOffset(0, 380), function()
		self.Config.ManualColor = Color3.fromRGB(0, 220, 255)
		self.Config.UseTeamColor = false
	end, "Color manual global celeste. Desactiva color por equipo.")

	makeButton("ManualBlue", "Manual: azul", UDim2.fromOffset(0, 340), function()
		self.Config.ManualColor = Color3.fromRGB(0, 120, 255)
		self.Config.UseTeamColor = false
	end, "Color manual global azul. Desactiva color por equipo.")

	makeButton("ManualGreen", "Manual: verde", UDim2.fromOffset(0, 140), function()
		self.Config.ManualColor = Color3.fromRGB(90, 255, 150)
		self.Config.UseTeamColor = false
	end, "Color manual global verde. Desactiva color por equipo.")

	makeButton("ManualYellow", "Manual: amarillo", UDim2.fromOffset(0, 180), function()
		self.Config.ManualColor = Color3.fromRGB(255, 225, 80)
		self.Config.UseTeamColor = false
	end, "Color manual global amarillo. Desactiva color por equipo.")

	makeButton("ManualRed", "Manual: rojo", UDim2.fromOffset(0, 220), function()
		self.Config.ManualColor = Color3.fromRGB(255, 90, 90)
		self.Config.UseTeamColor = false
	end, "Color manual global rojo. Desactiva color por equipo.")

	makeButton("ManualPurple", "Manual: morado", UDim2.fromOffset(0, 260), function()
		self.Config.ManualColor = Color3.fromRGB(180, 120, 255)
		self.Config.UseTeamColor = false
	end, "Color manual global morado. Desactiva color por equipo.")

	makeButton("ManualWhite", "Manual: blanco", UDim2.fromOffset(0, 300), function()
		self.Config.ManualColor = Color3.fromRGB(245, 245, 255)
		self.Config.UseTeamColor = false
	end, "Color manual global blanco. Desactiva color por equipo.")

	--// Colores usados cuando la visibilidad por raycast está activa
	makeButton("VisibleCyan", "Visible: celeste", UDim2.fromOffset(310, 20), function()
		self.Config.VisibleColor = Color3.fromRGB(0, 220, 255)
	end, "Color usado cuando una parte u objetivo está visible.")

	makeButton("VisibleGreen", "Visible: verde", UDim2.fromOffset(310, 60), function()
		self.Config.VisibleColor = Color3.fromRGB(90, 255, 150)
	end, "Color usado cuando una parte u objetivo está visible.")

	makeButton("VisibleYellow", "Visible: amarillo", UDim2.fromOffset(310, 100), function()
		self.Config.VisibleColor = Color3.fromRGB(255, 225, 80)
	end, "Color usado cuando una parte u objetivo está visible.")

	makeButton("VisibleRed", "Visible: rojo", UDim2.fromOffset(310, 140), function()
		self.Config.VisibleColor = Color3.fromRGB(255, 90, 90)
	end, "Color usado cuando una parte u objetivo está visible.")

	makeButton("VisiblePurple", "Visible: morado", UDim2.fromOffset(310, 180), function()
		self.Config.VisibleColor = Color3.fromRGB(180, 120, 255)
	end, "Color usado cuando una parte u objetivo está visible.")

	makeButton("HiddenBlueGray", "Oculto: gris azul", UDim2.fromOffset(310, 240), function()
		self.Config.HiddenColor = Color3.fromRGB(60, 80, 100)
	end, "Color usado cuando una parte u objetivo está oculto detrás de algo.")

	makeButton("HiddenDarkRed", "Oculto: rojo oscuro", UDim2.fromOffset(310, 280), function()
		self.Config.HiddenColor = Color3.fromRGB(110, 45, 45)
	end, "Color usado cuando una parte u objetivo está oculto detrás de algo.")

	makeButton("HiddenDarkPurple", "Oculto: morado oscuro", UDim2.fromOffset(310, 320), function()
		self.Config.HiddenColor = Color3.fromRGB(75, 55, 110)
	end, "Color usado cuando una parte u objetivo está oculto detrás de algo.")

	makeButton("DistancePlus", "Distancia +100", UDim2.fromOffset(0, 20), function()
		self.Config.MaxDistance = math.clamp(self.Config.MaxDistance + 100, 100, 3000)
	end, "Aumenta la distancia máxima de renderizado.")

	makeButton("DistanceMinus", "Distancia -100", UDim2.fromOffset(0, 60), function()
		self.Config.MaxDistance = math.clamp(self.Config.MaxDistance - 100, 100, 3000)
	end, "Reduce la distancia máxima de renderizado.")

	makeButton("TransparencyPlus", "Transparencia +", UDim2.fromOffset(0, 100), function()
		self.Config.FillTransparency = math.clamp(self.Config.FillTransparency + 0.1, 0, 1)
	end, "Hace el Highlight más transparente.")

	makeButton("TransparencyMinus", "Transparencia -", UDim2.fromOffset(0, 140), function()
		self.Config.FillTransparency = math.clamp(self.Config.FillTransparency - 0.1, 0, 1)
	end, "Hace el Highlight menos transparente.")

	makeButton("ThemeBlue", "Tema: Azul", UDim2.fromOffset(0, 20), function()
		self.Config.CurrentTheme = "Azul"
		self:ApplyTheme()
	end, "Aplica el tema azul eléctrico.")

	makeButton("ThemePurple", "Tema: Morado", UDim2.fromOffset(0, 60), function()
		self.Config.CurrentTheme = "Morado"
		self:ApplyTheme()
	end, "Aplica el tema morado.")

	makeButton("ThemeGreen", "Tema: Verde", UDim2.fromOffset(0, 100), function()
		self.Config.CurrentTheme = "Verde"
		self:ApplyTheme()
	end, "Aplica el tema verde táctico.")

	makeButton("ThemeRed", "Tema: Rojo", UDim2.fromOffset(0, 140), function()
		self.Config.CurrentTheme = "Rojo"
		self:ApplyTheme()
	end, "Aplica un tema rojo táctico.")

	makeButton("ThemeOLED", "Tema: OLED", UDim2.fromOffset(310, 20), function()
		self.Config.CurrentTheme = "OLED"
		self:ApplyTheme()
	end, "Aplica un tema negro profundo para pantallas OLED.")

	makeButton("ThemeLight", "Tema: Claro", UDim2.fromOffset(310, 60), function()
		self.Config.CurrentTheme = "Claro"
		self:ApplyTheme()
	end, "Aplica un tema claro para edición y pruebas.")

	makeButton("ThemeSand", "Tema: Arena", UDim2.fromOffset(310, 100), function()
		self.Config.CurrentTheme = "Arena"
		self:ApplyTheme()
	end, "Aplica un tema cálido tipo arena/táctico.")

	makeButton("AutoSave", "Auto guardado", UDim2.fromOffset(0, 20), function()
		self.Config.AutoSave = not self.Config.AutoSave
	end, "Guardado experimental. El guardado real se hará después con DataStore.")

	makeButton("SaveProfile", "Guardar configuración", UDim2.fromOffset(0, 60), function()
		self:SaveSettings()
	end, "Guarda configuración básica durante la sesión.")

	makeButton("LoadProfile", "Cargar configuración", UDim2.fromOffset(0, 100), function()
		self:LoadSettings()
	end, "Carga configuración básica durante la sesión.")

	makeButton("ProfileDefault", "Perfil: Predeterminado", UDim2.fromOffset(0, 150), function()
		self:ApplyProfile("Predeterminado")
	end, "Restablece el SVT a un perfil limpio con funciones visuales desactivadas.")

	makeButton("ProfilePvP", "Perfil: PvP", UDim2.fromOffset(0, 190), function()
		self:ApplyProfile("PvP")
	end, "Perfil pensado para combate PvP en juegos propios: enemigos, información, cajas, tracers y skeleton.")

	makeButton("ProfileExplore", "Perfil: Exploración", UDim2.fromOffset(0, 230), function()
		self:ApplyProfile("Exploración")
	end, "Perfil para explorar mapas: mayor distancia, NPCs, objetivos y cajas 3D.")

	makeButton("ProfileEvents", "Perfil: Eventos", UDim2.fromOffset(310, 150), function()
		self:ApplyProfile("Eventos")
	end, "Perfil mixto para eventos: jugadores, NPCs, bosses, objetivos y visuales equilibrados.")

	makeButton("ProfileSniper", "Perfil: Francotirador", UDim2.fromOffset(310, 190), function()
		self:ApplyProfile("Francotirador")
	end, "Perfil de larga distancia: solo visibles, distancia alta y flechas fuera de pantalla.")

	makeButton("ExportProfileCode", "Exportar código", UDim2.fromOffset(0, 270), function()
		self:ExportSettingsToBox()
	end, "Genera un código portable con la configuración actual para copiarlo y guardarlo fuera del juego.")

	makeButton("ImportProfileCode", "Importar código", UDim2.fromOffset(310, 270), function()
		self:ImportSettingsFromBox()
	end, "Pega un código exportado en el campo de importación y aplícalo al SVT.")

	local exportCodeBox = create("TextBox", {
		Name = "ExportCodeBox",
		Size = UDim2.fromOffset(585, 56),
		Position = UDim2.fromOffset(0, 315),
		BackgroundColor3 = Theme.PanelLight,
		Text = "",
		PlaceholderText = "Aquí aparecerá el código exportado...",
		PlaceholderColor3 = Theme.MutedText,
		TextColor3 = Theme.Text,
		Font = Enum.Font.Code,
		TextSize = 12,
		TextWrapped = true,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextYAlignment = Enum.TextYAlignment.Top,
		ClearTextOnFocus = false,
		Visible = false,
	}, buttonsFolder)
	create("UICorner", { CornerRadius = UDim.new(0, 8) }, exportCodeBox)

	local importCodeBox = create("TextBox", {
		Name = "ImportCodeBox",
		Size = UDim2.fromOffset(585, 56),
		Position = UDim2.fromOffset(0, 385),
		BackgroundColor3 = Theme.PanelLight,
		Text = "",
		PlaceholderText = "Pega aquí un código SVT exportado...",
		PlaceholderColor3 = Theme.MutedText,
		TextColor3 = Theme.Text,
		Font = Enum.Font.Code,
		TextSize = 12,
		TextWrapped = true,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextYAlignment = Enum.TextYAlignment.Top,
		ClearTextOnFocus = false,
		Visible = false,
	}, buttonsFolder)
	create("UICorner", { CornerRadius = UDim.new(0, 8) }, importCodeBox)

	advancedControls.ExportCodeBox = exportCodeBox
	advancedControls.ImportCodeBox = importCodeBox
	allButtons.ExportCodeBox = exportCodeBox
	allButtons.ImportCodeBox = importCodeBox

	makeButton("ToggleDebug", "Panel Debug", UDim2.fromOffset(0, 20), function()
		self.Config.ShowDebugPanel = not self.Config.ShowDebugPanel
		if self.DebugUI and self.DebugUI.Panel then
			self.DebugUI.Panel.Visible = self.Config.ShowDebugPanel
		end
	end, "Muestra u oculta un recuadro pequeño con FPS, targets, raycasts y visuales activos.")

	makeButton("DebugCompact", "Modo compacto", UDim2.fromOffset(0, 60), function()
		self.Config.DebugPanelCompact = not self.Config.DebugPanelCompact
	end, "Alterna entre un panel Debug compacto y uno con más información.")

	local tabs = {
		"Inicio",
		"Visual",
		"Filtros",
		"Visibilidad",
		"Colores",
		"Rendimiento",
		"Interfaz",
		"Perfiles",
		"Debug",
		"Ayuda",
		"Acerca de",
	}

	for i, tab in ipairs(tabs) do
		local btn = create("TextButton", {
			Size = UDim2.new(1, -20, 0, 30),
			Position = UDim2.fromOffset(10, 110 + ((i - 1) * 34)),
			BackgroundColor3 = Theme.PanelLight,
			Text = tab,
			TextColor3 = Theme.Text,
			Font = Enum.Font.GothamSemibold,
			TextSize = 13,
			AutoButtonColor = false,
		}, sidebar)

		create("UICorner", { CornerRadius = UDim.new(0, 8) }, btn)

		btn.MouseButton1Click:Connect(function()
			self.Runtime.CurrentPage = tab
			self.Runtime.HelpText = nil
			self.Runtime.HelpPage = nil
			self:RefreshUI(true)
		end)

		table.insert(allButtons, btn)
	end

	local floating = create("TextButton", {
		Name = "SVT_FloatingButton",
		Size = UDim2.fromOffset(58, 58),
		Position = UDim2.new(0, 25, 0.5, -29),
		BackgroundColor3 = Theme.Accent,
		Text = "👁",
		TextColor3 = Theme.Text,
		Font = Enum.Font.GothamBold,
		TextSize = 24,
		AutoButtonColor = false,
	}, gui)

	create("UICorner", { CornerRadius = UDim.new(1, 0) }, floating)

	floating.MouseButton1Click:Connect(function()
		self:ToggleMenu()
	end)

	searchBox:GetPropertyChangedSignal("Text"):Connect(function()
		self.Runtime.SearchText = string.lower(searchBox.Text)
		self:RefreshUI(true)
	end)

	local draggingFloating = false
	local floatingStart
	local floatingPos

	floating.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
			draggingFloating = true
			floatingStart = input.Position
			floatingPos = floating.Position
		end
	end)

	local draggingMain = false
	local mainStart
	local mainPos

	topBar.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
			draggingMain = true
			mainStart = input.Position
			mainPos = main.Position
		end
	end)

	UserInputService.InputChanged:Connect(function(input)
		if draggingFloating and (input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseMovement) then
			local delta = input.Position - floatingStart
			floating.Position = UDim2.new(
				floatingPos.X.Scale,
				floatingPos.X.Offset + delta.X,
				floatingPos.Y.Scale,
				floatingPos.Y.Offset + delta.Y
			)
		end

		if draggingMain and (input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseMovement) then
			local delta = input.Position - mainStart
			main.Position = UDim2.new(
				mainPos.X.Scale,
				mainPos.X.Offset + delta.X,
				mainPos.Y.Scale,
				mainPos.Y.Offset + delta.Y
			)
		end
	end)

	UserInputService.InputEnded:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
			draggingFloating = false
			draggingMain = false
		end
	end)

	self.UI = {
		Gui = gui,
		Main = main,
		Sidebar = sidebar,
		Content = content,
		Title = title,
		InfoText = infoText,
		SearchBox = searchBox,
		Buttons = uiButtons,
		AllButtons = allButtons,
		Floating = floating,
		StatusDot = statusDot,
		StatusLabel = statusLabel,
		LogoImage = logoImage,
		LogoText = logoText,
		AdvancedControls = advancedControls,
		Sliders = sliders,
		Inputs = inputs,
		ToggleButtonKeys = toggleButtonKeys,
		ShutdownOverlay = shutdownOverlay,
		ShutdownMessage = shutdownMessage,
		ShutdownBox = shutdownBox,
	}

	self:CreateDebugPanel(gui)
	self:RefreshUI(true)
end

function SVT:SetButtonsVisible(list)
	local search = self.Runtime.SearchText or ""

	for _, button in pairs(self.UI.Buttons) do
		button.Visible = false

		local help = self.UI.AllButtons[button.Name .. "_Help"]
		if help then
			help.Visible = false
		end

		local stateDot = self.UI.AllButtons[button.Name .. "_State"]
		if stateDot then
			stateDot.Visible = false
		end
	end

	for _, name in ipairs(list) do
		local button = self.UI.Buttons[name]

		if button then
			local allowedBySearch = search == "" or string.find(string.lower(button.Text), search)

			button.Visible = allowedBySearch

			local help = self.UI.AllButtons[name .. "_Help"]
			if help then
				help.Visible = allowedBySearch
			end

			local stateDot = self.UI.AllButtons[name .. "_State"]
			if stateDot then
				stateDot.Visible = allowedBySearch
				local key = self.UI.ToggleButtonKeys and self.UI.ToggleButtonKeys[name]
				local active = false
				if key == "TargetPriorityMode" then
					active = self.Config.TargetPriorityMode == "Cercanos"
				else
					active = self.Config[key] == true
				end
				stateDot.BackgroundColor3 = active and Color3.fromRGB(90, 255, 150) or Color3.fromRGB(30, 35, 42)
			end
		end
	end
end


function SVT:SetAdvancedVisible(list)
	if not self.UI or not self.UI.AdvancedControls then
		return
	end

	local allowed = {}
	for _, name in ipairs(list or {}) do
		allowed[name] = true
	end

	for name, control in pairs(self.UI.AdvancedControls) do
		if typeof(control) == "Instance" then
			control.Visible = allowed[name] == true
		end
	end
end

function SVT:UpdateAdvancedControls()
	if not self.UI then
		return
	end

	if self.UI.Inputs then
		if self.UI.Inputs.MaxDistance and not self.UI.Inputs.MaxDistance:IsFocused() then
			self.UI.Inputs.MaxDistance.Text = tostring(math.floor(self.Config.MaxDistance))
		end

		if self.UI.Inputs.FillTransparency and not self.UI.Inputs.FillTransparency:IsFocused() then
			self.UI.Inputs.FillTransparency.Text = string.format("%.2f", self.Config.FillTransparency)
		end

		if self.UI.Inputs.MaxRenderTargets and not self.UI.Inputs.MaxRenderTargets:IsFocused() then
			self.UI.Inputs.MaxRenderTargets.Text = tostring(math.floor(self.Config.MaxRenderTargets))
		end

		if self.UI.Inputs.Box3DThickness and not self.UI.Inputs.Box3DThickness:IsFocused() then
			self.UI.Inputs.Box3DThickness.Text = string.format("%.3f", self.Config.Box3DThickness)
		end
	end

	if self.UI.Sliders then
		for _, slider in pairs(self.UI.Sliders) do
			local value = self.Config[slider.Key]
			local alpha = 0

			if value ~= nil then
				alpha = math.clamp((value - slider.Min) / (slider.Max - slider.Min), 0, 1)
			end

			slider.Fill.Size = UDim2.fromScale(alpha, 1)
			slider.Knob.Position = UDim2.new(alpha, -9, 0, -5)

			if slider.Key == "MaxDistance" then
				slider.ValueLabel.Text = tostring(math.floor(value)) .. " studs"
			elseif slider.Key == "MaxRenderTargets" then
				slider.ValueLabel.Text = tostring(math.floor(value))
			elseif slider.Key == "FillTransparency" then
				slider.ValueLabel.Text = string.format("%.0f%%", value * 100)
			elseif slider.Key == "Box2DThickness" then
				slider.ValueLabel.Text = tostring(math.floor(value))
			elseif slider.Key == "Box3DThickness" or slider.Key == "TracerThickness" or slider.Key == "SkeletonThickness" then
				slider.ValueLabel.Text = string.format("%.3f", value)
			else
				slider.ValueLabel.Text = tostring(value)
			end
		end
	end
end


--//====================================================
--// SAVE ENGINE INICIAL PORTABLE
--// Exporta/importa configuración por código JSON.
--// Esto sí funciona en LocalScript sin servidor.
--//====================================================

function SVT:SerializeValue(value)
	if typeof(value) == "Color3" then
		return {
			__type = "Color3",
			r = math.floor(value.R * 255 + 0.5),
			g = math.floor(value.G * 255 + 0.5),
			b = math.floor(value.B * 255 + 0.5),
		}
	end

	if typeof(value) == "EnumItem" then
		return nil
	end

	if typeof(value) == "number" or typeof(value) == "boolean" or typeof(value) == "string" then
		return value
	end

	return nil
end

function SVT:DeserializeValue(value)
	if typeof(value) == "table" and value.__type == "Color3" then
		return Color3.fromRGB(
			math.clamp(tonumber(value.r) or 255, 0, 255),
			math.clamp(tonumber(value.g) or 255, 0, 255),
			math.clamp(tonumber(value.b) or 255, 0, 255)
		)
	end

	return value
end

function SVT:GetExportableConfig()
	local data = {
		SVTVersion = "2.0.0-Demo",
		ExportedAt = os.time(),
		Config = {},
	}

	for key, value in pairs(self.Config) do
		if key ~= "MenuKey" and key ~= "ToggleKey" and key ~= "DebugKey" then
			local serialized = self:SerializeValue(value)
			if serialized ~= nil then
				data.Config[key] = serialized
			end
		end
	end

	return data
end

function SVT:ExportSettingsText()
	local ok, encoded = pcall(function()
		return HttpService:JSONEncode(self:GetExportableConfig())
	end)

	if ok and encoded then
		return encoded
	end

	return ""
end

function SVT:ExportSettingsToBox()
	local text = self:ExportSettingsText()
	self.Runtime.LastExportText = text

	if self.UI and self.UI.AdvancedControls and self.UI.AdvancedControls.ExportCodeBox then
		self.UI.AdvancedControls.ExportCodeBox.Text = text
	end

	self.Runtime.HelpText = "Código de configuración generado.\n\nCopia el texto del cuadro superior y guárdalo. Luego podrás pegarlo en Importar código."
	self.Runtime.HelpPage = "Perfiles"
	self:RefreshUI(true)
end

function SVT:ApplyImportedConfig(data)
	if typeof(data) ~= "table" or typeof(data.Config) ~= "table" then
		return false, "El código no tiene formato SVT válido."
	end

	for key, value in pairs(data.Config) do
		if self.Config[key] ~= nil and key ~= "MenuKey" and key ~= "ToggleKey" and key ~= "DebugKey" then
			self.Config[key] = self:DeserializeValue(value)
		end
	end

	if Themes[self.Config.CurrentTheme] then
		self:ApplyTheme()
	end

	self.Runtime.UnsavedChanges = true
	self:ClearVisuals()
	self:RefreshUI(true)

	return true, "Configuración importada correctamente."
end

function SVT:ImportSettingsText(text)
	if typeof(text) ~= "string" or text == "" then
		return false, "No hay código para importar."
	end

	local ok, decoded = pcall(function()
		return HttpService:JSONDecode(text)
	end)

	if not ok or typeof(decoded) ~= "table" then
		return false, "El código no pudo leerse. Verifica que esté completo."
	end

	return self:ApplyImportedConfig(decoded)
end

function SVT:ImportSettingsFromBox()
	local text = ""

	if self.UI and self.UI.AdvancedControls and self.UI.AdvancedControls.ImportCodeBox then
		text = self.UI.AdvancedControls.ImportCodeBox.Text
	end

	local ok, message = self:ImportSettingsText(text)
	self.Runtime.HelpText = message
	self.Runtime.HelpPage = "Perfiles"

	if ok then
		markChanged()
	end

	self:RefreshUI(true)
end

function SVT:SaveSettings()
	LocalPlayer:SetAttribute("SVT_MaxDistance", self.Config.MaxDistance)
	LocalPlayer:SetAttribute("SVT_ShowName", self.Config.ShowName)
	LocalPlayer:SetAttribute("SVT_ShowDistance", self.Config.ShowDistance)
	LocalPlayer:SetAttribute("SVT_ShowHealth", self.Config.ShowHealth)
	LocalPlayer:SetAttribute("SVT_ShowPlayers", self.Config.ShowPlayers)
	LocalPlayer:SetAttribute("SVT_ShowNPCs", self.Config.ShowNPCs)
	LocalPlayer:SetAttribute("SVT_FilterAllies", self.Config.FilterAllies)
	LocalPlayer:SetAttribute("SVT_FilterEnemies", self.Config.FilterEnemies)
	LocalPlayer:SetAttribute("SVT_FilterNeutralPlayers", self.Config.FilterNeutralPlayers)
	LocalPlayer:SetAttribute("SVT_NameFilter", self.Config.NameFilter)
	LocalPlayer:SetAttribute("SVT_MinDistance", self.Config.MinDistance)
	LocalPlayer:SetAttribute("SVT_FillTransparency", self.Config.FillTransparency)
	LocalPlayer:SetAttribute("SVT_MaxRenderTargets", self.Config.MaxRenderTargets)
	LocalPlayer:SetAttribute("SVT_TargetPriorityMode", self.Config.TargetPriorityMode)
	LocalPlayer:SetAttribute("SVT_CurrentTheme", self.Config.CurrentTheme)
	LocalPlayer:SetAttribute("SVT_CurrentProfile", self.Config.CurrentProfile)
	LocalPlayer:SetAttribute("SVT_ColorMode", self.Config.ColorMode)
	LocalPlayer:SetAttribute("SVT_ManualColor", self.Config.ManualColor)
	LocalPlayer:SetAttribute("SVT_VisibleColor", self.Config.VisibleColor)
	LocalPlayer:SetAttribute("SVT_HiddenColor", self.Config.HiddenColor)
	LocalPlayer:SetAttribute("SVT_AllyColor", self.Config.AllyColor)
	LocalPlayer:SetAttribute("SVT_EnemyColor", self.Config.EnemyColor)
	LocalPlayer:SetAttribute("SVT_NPCColor", self.Config.NPCColor)

	self.Runtime.UnsavedChanges = false
	self:RefreshUI(true)
end

function SVT:LoadSettings()
	local maxDistance = LocalPlayer:GetAttribute("SVT_MaxDistance")
	if maxDistance then
		self.Config.MaxDistance = maxDistance
	end

	local fillTransparency = LocalPlayer:GetAttribute("SVT_FillTransparency")
	if fillTransparency then
		self.Config.FillTransparency = fillTransparency
	end

	local maxRenderTargets = LocalPlayer:GetAttribute("SVT_MaxRenderTargets")
	if maxRenderTargets then
		self.Config.MaxRenderTargets = maxRenderTargets
	end

	local targetPriorityMode = LocalPlayer:GetAttribute("SVT_TargetPriorityMode")
	if targetPriorityMode == "Cercanos" or targetPriorityMode == "Ninguna" then
		self.Config.TargetPriorityMode = targetPriorityMode
	end

	local savedMinDistance = LocalPlayer:GetAttribute("SVT_MinDistance")
	if savedMinDistance then
		self.Config.MinDistance = savedMinDistance
	end

	local savedNameFilter = LocalPlayer:GetAttribute("SVT_NameFilter")
	if typeof(savedNameFilter) == "string" then
		self.Config.NameFilter = savedNameFilter
	end

	local currentTheme = LocalPlayer:GetAttribute("SVT_CurrentTheme")
	if currentTheme and Themes[currentTheme] then
		self.Config.CurrentTheme = currentTheme
		self:ApplyTheme()
	end

	local currentProfile = LocalPlayer:GetAttribute("SVT_CurrentProfile")
	if typeof(currentProfile) == "string" and currentProfile ~= "" then
		self.Config.CurrentProfile = currentProfile
	end

	local colorMode = LocalPlayer:GetAttribute("SVT_ColorMode")
	if colorMode then
		self.Config.ColorMode = colorMode
	end

	local colorKeys = {
		"ManualColor",
		"VisibleColor",
		"HiddenColor",
		"AllyColor",
		"EnemyColor",
		"NPCColor",
	}

	for _, key in ipairs(colorKeys) do
		local value = LocalPlayer:GetAttribute("SVT_" .. key)
		if value ~= nil then
			self.Config[key] = value
		end
	end

	local boolKeys = {
		"ShowName",
		"ShowDistance",
		"ShowHealth",
		"ShowPlayers",
		"ShowNPCs",
		"ShowDummies",
		"ShowBosses",
		"ShowObjectives",
	}

	for _, key in ipairs(boolKeys) do
		local value = LocalPlayer:GetAttribute("SVT_" .. key)
		if value ~= nil then
			self.Config[key] = value
		end
	end

	self.Runtime.UnsavedChanges = false
	self:RefreshUI(true)
end


--//====================================================
--// PROFILE ENGINE INICIAL
--// Aplica conjuntos rápidos de configuración.
--// Nota: por ahora son presets locales de prueba; el guardado real será con DataStore después.
--//====================================================

function SVT:ApplyProfile(profileName)
	local presets = {
		["Predeterminado"] = {
			ShowName = false,
			ShowDistance = false,
			ShowHealth = false,
			ShowHealthBar = false,
			HighlightEnabled = false,
			ShowBox3D = false,
			ShowBox2D = false,
			ShowTracers = false,
			ShowSkeleton = false,
			ShowArrows = false,
			ShowPlayers = false,
			ShowNPCs = false,
			ShowDummies = false,
			ShowBosses = false,
			ShowObjectives = false,
			FilterAllies = false,
			FilterEnemies = false,
			FilterNeutralPlayers = false,
			VisibilityCheck = false,
			ShowBodyPartBoxes = false,
			ColorMode = "Visibilidad",
			MaxDistance = 500,
			MinDistance = 0,
			MaxRenderTargets = 40,
			TargetPriorityMode = "Cercanos",
		},

		["PvP"] = {
			ShowPlayers = true,
			ShowNPCs = false,
			FilterEnemies = true,
			FilterAllies = false,
			FilterNeutralPlayers = false,
			ShowName = true,
			ShowDistance = true,
			ShowHealth = true,
			ShowHealthBar = true,
			HighlightEnabled = true,
			ShowBox2D = true,
			ShowBox3D = false,
			ShowTracers = true,
			ShowSkeleton = true,
			ShowArrows = true,
			VisibilityCheck = true,
			OnlyVisible = false,
			ColorMode = "Tipo",
			MaxDistance = 1200,
			MaxRenderTargets = 35,
			TargetPriorityMode = "Cercanos",
		},

		["Exploración"] = {
			ShowPlayers = false,
			ShowNPCs = true,
			ShowDummies = true,
			ShowBosses = true,
			ShowObjectives = true,
			ShowName = true,
			ShowDistance = true,
			ShowHealth = false,
			ShowHealthBar = false,
			HighlightEnabled = true,
			ShowBox3D = true,
			ShowBox2D = false,
			ShowTracers = false,
			ShowSkeleton = false,
			ShowArrows = false,
			VisibilityCheck = false,
			ColorMode = "Tipo",
			MaxDistance = 2000,
			MaxRenderTargets = 60,
		},

		["Eventos"] = {
			ShowPlayers = true,
			ShowNPCs = true,
			ShowDummies = true,
			ShowBosses = true,
			ShowObjectives = true,
			ShowName = true,
			ShowDistance = true,
			ShowHealth = true,
			ShowHealthBar = true,
			HighlightEnabled = true,
			ShowBox3D = true,
			ShowBox2D = true,
			ShowTracers = false,
			ShowSkeleton = false,
			ShowArrows = true,
			VisibilityCheck = true,
			ColorMode = "Tipo",
			MaxDistance = 1600,
			MaxRenderTargets = 50,
		},

		["Francotirador"] = {
			ShowPlayers = true,
			ShowNPCs = false,
			FilterEnemies = true,
			ShowName = true,
			ShowDistance = true,
			ShowHealth = false,
			ShowHealthBar = false,
			HighlightEnabled = true,
			ShowBox2D = true,
			ShowBox3D = false,
			ShowTracers = false,
			ShowSkeleton = false,
			ShowArrows = true,
			VisibilityCheck = true,
			OnlyVisible = true,
			ColorMode = "Visibilidad",
			MaxDistance = 3000,
			MaxRenderTargets = 25,
			TargetPriorityMode = "Cercanos",
		},
	}

	local profile = presets[profileName]
	if not profile then
		return
	end

	for key, value in pairs(profile) do
		self.Config[key] = value
	end

	self.Config.CurrentProfile = profileName
	self.Runtime.UnsavedChanges = true
	self.Runtime.HelpText = "Perfil aplicado: " .. profileName .. "\n\nPuedes modificarlo y después guardarlo desde esta misma pestaña."
	self.Runtime.HelpPage = "Perfiles"
	self:RefreshUI(true)
end

function SVT:GetPageText()
	local page = self.Runtime.CurrentPage
	local unsaved = self.Runtime.UnsavedChanges and "Sí" or "No"

	if self.Runtime.HelpText and self.Runtime.HelpPage == page then
		return self.Runtime.HelpText
	end

	if page == "Inicio" then
		return
			"Panel principal del SVT." ..
			"\n\nEstado: " .. (self.Config.Enabled and "ACTIVO" or "DESACTIVADO") ..
			"\nDispositivo: " .. getDeviceType() ..
			"\nObjetivos detectados: " .. self.Runtime.DetectedTargets ..
			"\nDistancia máxima: " .. self.Config.MaxDistance ..
			"\nTema actual: " .. self.Config.CurrentTheme ..
			"\nCambios sin guardar: " .. unsaved ..
			"\n\nAtajos:" ..
			"\nRightShift = abrir/cerrar menú" ..
			"\nV = activar/desactivar SVT"
	end

	if page == "Visual" then
		return
			"Opciones visuales principales." ..
			"\n\nActiva una función y sus controles aparecerán a la derecha. Usa el círculo del botón para ver si está encendida."
	end
	if page == "Filtros" then
		return
			"Filtros del Target Engine." ..
			"\n\nLos botones muestran su estado con un círculo. Los campos de nombre/distancia están a la derecha."
	end
	if page == "Visibilidad" then
		return
			"Visibilidad por Raycast." ..
			"\n\nActiva la detección y ajusta si quieres mostrar solo objetivos visibles o marcar partes del cuerpo."
	end
	if page == "Colores" then
		return
			"Color Engine." ..
			"\n\nCambia modo de color y colores base. Usa el scroll horizontal para ver más grupos de color."
	end
	if page == "Rendimiento" then
		return
			"Rendimiento." ..
			"\n\nAjusta distancia, transparencia, objetivos máximos y prioridad sin saturar la interfaz."
	end
	if page == "Interfaz" then
		return
			"Theme Engine." ..
			"\n\nCambia el tema visual del panel. Más adelante agregaremos edición personalizada de colores."
	end
	if page == "Perfiles" then
		return
			"Profile / Save Engine." ..
			"\n\nCarga perfiles rápidos o exporta/importa configuración portable."
	end
	if page == "Debug" then
		return
			"Debug del SVT." ..
			"\n\nMuestra estadísticas de rendimiento y estado del sistema mientras pruebas."
	end
	if page == "Ayuda" then
		return
			"AYUDA DEL SVT" ..
			"\n\nⓘ = explicación de cada opción." ..
			"\nBuscador = filtra opciones visibles." ..
			"\nRightShift = abre o cierra el menú." ..
			"\nV = activa o desactiva SVT." ..
			"\nArrastra la parte superior para mover el panel." ..
			"\nLa pestaña Visibilidad usa Raycast para detectar paredes."
	end

	if page == "Acerca de" then
		return
			"SVT - Sistema de Visión Táctica" ..
			"\n\nVersión: V1.5.0-A" ..
			"\nEstado: Save Engine portable inicial agregado." ..
			"\nUso: pensado para tus propios juegos de Roblox Studio." ..
			"\n\nSiguiente paso recomendado:" ..
			"\nSVT V1.4.5-B = guardado de perfiles o Theme Engine avanzado."
	end

	return ""
end

function SVT:RefreshUI(forceFull)
	if not self.UI then
		return
	end

	self.UI.StatusDot.BackgroundColor3 = self.Config.Enabled and Color3.fromRGB(90, 255, 150) or Color3.fromRGB(255, 90, 90)
	self.UI.StatusLabel.Text = self.Config.Enabled and "Activo" or "Desactivado"
	self.UI.Title.Text = self.Runtime.CurrentPage

	if forceFull then
		self.UI.InfoText.Text = self:GetPageText()

		local page = self.Runtime.CurrentPage

		self:SetAdvancedVisible({})

		if page == "Inicio" then
			self:SetButtonsVisible({ "ToggleSVT" })
		elseif page == "Visual" then
			-- Configuración inteligente avanzada V1.4.0-B:
			-- Los módulos principales quedan a la izquierda.
			-- Sus ajustes finos aparecen a la derecha como sliders, solo cuando el módulo está activo.
			local visualButtons = {
				"ShowName",
				"ShowDistance",
				"ShowHealth",
				"ShowHealthBar",
				"HighlightEnabled",
				"ShowBox3D",
				"ShowBox2D",
			}

			local visualAdvanced = {}

			if self.Config.ShowBox3D then
				table.insert(visualAdvanced, "Box3DThicknessSlider")
				table.insert(visualAdvanced, "Box3DThicknessSlider_Help")
			end

			if self.Config.ShowBox2D then
				table.insert(visualButtons, "Box2DMode")
				table.insert(visualAdvanced, "Box2DThicknessSlider")
				table.insert(visualAdvanced, "Box2DThicknessSlider_Help")
			end

			table.insert(visualButtons, "ShowTracers")

			if self.Config.ShowTracers then
				table.insert(visualButtons, "TracerOrigin")
				table.insert(visualAdvanced, "TracerThicknessSlider")
				table.insert(visualAdvanced, "TracerThicknessSlider_Help")
			end

			table.insert(visualButtons, "ShowSkeleton")

			if self.Config.ShowSkeleton then
				table.insert(visualAdvanced, "SkeletonThicknessSlider")
				table.insert(visualAdvanced, "SkeletonThicknessSlider_Help")
			end

			table.insert(visualButtons, "ShowArrows")

			if self.Config.ShowArrows then
				table.insert(visualAdvanced, "ArrowSizeSlider")
				table.insert(visualAdvanced, "ArrowSizeSlider_Help")
			end

			if self.Config.ShowBox3D then
				table.insert(visualAdvanced, "Box3DThicknessInput")
				table.insert(visualAdvanced, "Box3DThicknessInput_Help")
				table.insert(visualButtons, "ApplyVisualValues")
				table.insert(visualButtons, "ResetVisualValues")
			end

			self:SetAdvancedVisible(visualAdvanced)
			self:SetButtonsVisible(visualButtons)
		elseif page == "Filtros" then
			self:SetButtonsVisible({ "ShowPlayers", "ShowNPCs", "ShowDummies", "ShowBosses", "ShowObjectives", "FilterAllies", "FilterEnemies", "FilterNeutralPlayers", "ApplyFilters", "ResetFilters" })
			self:SetAdvancedVisible({ "FilterNameInput", "FilterNameInput_Help", "MinDistanceInput", "MinDistanceInput_Help", "MinDistanceSlider" })
		elseif page == "Visibilidad" then
			self:SetButtonsVisible({ "VisibilityCheck", "OnlyVisible", "VisibilityMode", "ShowBodyPartBoxes" })
		elseif page == "Colores" then
			self:SetButtonsVisible({
				"ColorModeCycle",
				"TeamColor",
				"CycleManualColor",
				"CycleVisibleColor",
				"CycleHiddenColor",
				"CycleAllyColor",
				"CycleEnemyColor",
				"CycleNPCColor",
				"ManualCyan",
				"ManualBlue",
				"ManualGreen",
				"ManualYellow",
				"ManualRed",
				"ManualPurple",
				"ManualWhite",
				"VisibleCyan",
				"VisibleGreen",
				"VisibleYellow",
				"VisibleRed",
				"VisiblePurple",
				"HiddenBlueGray",
				"HiddenDarkRed",
				"HiddenDarkPurple"
			})
		elseif page == "Rendimiento" then
			self:SetButtonsVisible({ "DistancePlus", "DistanceMinus", "TransparencyPlus", "TransparencyMinus", "ApplyPerformanceValues", "ResetPerformanceValues", "PriorityMode" })
			self:SetAdvancedVisible({ "MaxDistanceInput", "MaxDistanceInput_Help", "TransparencyInput", "TransparencyInput_Help", "MaxTargetsInput", "MaxTargetsInput_Help", "MaxDistanceSlider", "TransparencySlider", "MaxTargetsSlider" })
		elseif page == "Interfaz" then
			self:SetButtonsVisible({ "ThemeBlue", "ThemePurple", "ThemeGreen", "ThemeRed", "ThemeOLED", "ThemeLight", "ThemeSand" })
		elseif page == "Perfiles" then
			self:SetButtonsVisible({ "AutoSave", "SaveProfile", "LoadProfile", "ProfileDefault", "ProfilePvP", "ProfileExplore", "ProfileEvents", "ProfileSniper", "ExportProfileCode", "ImportProfileCode" })
			self:SetAdvancedVisible({ "ExportCodeBox", "ImportCodeBox" })
		elseif page == "Debug" then
			self:SetButtonsVisible({ "ToggleDebug", "DebugCompact" })
		else
			self:SetButtonsVisible({})
		end
	end

	self:UpdateAdvancedControls()

	if not self.Config.Enabled then
		self:ClearVisuals()
	end
end

function SVT:UpdateUIStats()
	if not self.UI then
		return
	end

	if self.Runtime.HelpText then
		return
	end

	self.UI.InfoText.Text = self:GetPageText()
end


function SVT:GetVisualCount()
	local count = 0

	for _ in pairs(self.Runtime.Visuals) do
		count += 1
	end

	return count
end

function SVT:CreateSplashScreen()
	if not self.Config.ShowSplashScreen or not self.UI or not self.UI.Gui then
		return
	end

	local splash = create("Frame", {
		Name = "SVT_SplashScreen",
		Size = UDim2.fromScale(1, 1),
		BackgroundColor3 = Color3.fromRGB(5, 7, 11),
		BackgroundTransparency = 0.05,
		ZIndex = 100,
	}, self.UI.Gui)

	local card = create("Frame", {
		Name = "SplashCard",
		Size = UDim2.fromOffset(440, 250),
		Position = UDim2.fromScale(0.5, 0.5),
		AnchorPoint = Vector2.new(0.5, 0.5),
		BackgroundColor3 = Theme.Panel,
		ZIndex = 101,
	}, splash)

	create("UICorner", { CornerRadius = UDim.new(0, 18) }, card)

	local logo = create("ImageLabel", {
		Size = UDim2.fromOffset(72, 72),
		Position = UDim2.fromOffset(184, 20),
		BackgroundTransparency = 1,
		Image = self.Config.LogoImage,
		Visible = self.Config.LogoImage ~= "",
		ScaleType = Enum.ScaleType.Fit,
		ZIndex = 102,
	}, card)

	local eye = create("TextLabel", {
		Size = UDim2.fromOffset(72, 72),
		Position = UDim2.fromOffset(184, 20),
		BackgroundTransparency = 1,
		Text = "👁",
		TextColor3 = Theme.Accent,
		Font = Enum.Font.GothamBold,
		TextSize = 42,
		Visible = self.Config.LogoImage == "",
		ZIndex = 102,
	}, card)

	local title = create("TextLabel", {
		Size = UDim2.new(1, -40, 0, 38),
		Position = UDim2.fromOffset(20, 95),
		BackgroundTransparency = 1,
		Text = "SVT",
		TextColor3 = Theme.Text,
		Font = Enum.Font.GothamBold,
		TextSize = 32,
		ZIndex = 102,
	}, card)

	local subtitle = create("TextLabel", {
		Size = UDim2.new(1, -40, 0, 28),
		Position = UDim2.fromOffset(20, 135),
		BackgroundTransparency = 1,
		Text = "Sistema de Visión Táctica • V2.0 Demo",
		TextColor3 = Theme.MutedText,
		Font = Enum.Font.Gotham,
		TextSize = 14,
		ZIndex = 102,
	}, card)

	local status = create("TextLabel", {
		Size = UDim2.new(1, -40, 0, 24),
		Position = UDim2.fromOffset(20, 175),
		BackgroundTransparency = 1,
		Text = "Inicializando Visual Engine...",
		TextColor3 = Theme.Accent,
		Font = Enum.Font.GothamSemibold,
		TextSize = 14,
		ZIndex = 102,
	}, card)

	local barBackground = create("Frame", {
		Size = UDim2.new(1, -70, 0, 8),
		Position = UDim2.fromOffset(35, 210),
		BackgroundColor3 = Theme.PanelLight,
		ZIndex = 102,
	}, card)

	create("UICorner", { CornerRadius = UDim.new(1, 0) }, barBackground)

	local bar = create("Frame", {
		Size = UDim2.new(0, 0, 1, 0),
		BackgroundColor3 = Theme.Accent,
		ZIndex = 103,
	}, barBackground)

	create("UICorner", { CornerRadius = UDim.new(1, 0) }, bar)

	TweenService:Create(bar, TweenInfo.new(0.85, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
		Size = UDim2.new(1, 0, 1, 0),
	}):Play()

	task.delay(0.9, function()
		if status then
			status.Text = "Ready"
		end
	end)

	task.delay(1.15, function()
		if splash then
			TweenService:Create(splash, TweenInfo.new(0.25), { BackgroundTransparency = 1 }):Play()
			task.delay(0.28, function()
				if splash then
					splash:Destroy()
				end
			end)
		end
	end)
end

function SVT:CreateDebugPanel(gui)
	local panel = create("Frame", {
		Name = "SVT_DebugPanel",
		Size = UDim2.fromOffset(230, 130),
		Position = UDim2.new(1, -250, 0, 25),
		BackgroundColor3 = Color3.fromRGB(10, 12, 16),
		BackgroundTransparency = 0.12,
		Visible = self.Config.ShowDebugPanel,
		ZIndex = 60,
	}, gui)

	create("UICorner", { CornerRadius = UDim.new(0, 12) }, panel)

	local title = create("TextLabel", {
		Size = UDim2.new(1, -20, 0, 24),
		Position = UDim2.fromOffset(10, 8),
		BackgroundTransparency = 1,
		Text = "SVT DEBUG",
		TextColor3 = Theme.Accent,
		Font = Enum.Font.GothamBold,
		TextSize = 13,
		TextXAlignment = Enum.TextXAlignment.Left,
		ZIndex = 61,
	}, panel)

	local text = create("TextLabel", {
		Size = UDim2.new(1, -20, 1, -38),
		Position = UDim2.fromOffset(10, 34),
		BackgroundTransparency = 1,
		Text = "",
		TextColor3 = Theme.Text,
		Font = Enum.Font.Gotham,
		TextSize = 12,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextYAlignment = Enum.TextYAlignment.Top,
		ZIndex = 61,
	}, panel)

	local dragging = false
	local dragStart
	local startPos

	panel.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
			dragging = true
			dragStart = input.Position
			startPos = panel.Position
		end
	end)

	UserInputService.InputChanged:Connect(function(input)
		if dragging and (input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseMovement) then
			local delta = input.Position - dragStart
			panel.Position = UDim2.new(
				startPos.X.Scale,
				startPos.X.Offset + delta.X,
				startPos.Y.Scale,
				startPos.Y.Offset + delta.Y
			)
		end
	end)

	UserInputService.InputEnded:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
			dragging = false
		end
	end)

	self.DebugUI = {
		Panel = panel,
		Text = text,
	}
end

function SVT:UpdateDebugPanel()
	if not self.DebugUI or not self.DebugUI.Panel then
		return
	end

	self.DebugUI.Panel.Visible = self.Config.ShowDebugPanel

	if not self.Config.ShowDebugPanel then
		return
	end

	if self.Config.DebugPanelCompact then
		self.DebugUI.Panel.Size = UDim2.fromOffset(230, 130)
		self.DebugUI.Text.Text =
			"FPS: " .. self.Runtime.FPS ..
			"\nTargets: " .. self.Runtime.DetectedTargets ..
			"\nVisuales: " .. self:GetVisualCount() ..
			"\nRaycasts/s: " .. self.Runtime.RaycastsPerSecond ..
			"\nUpdate: " .. string.format("%.2f ms", self.Runtime.VisualUpdateTimeMs)
	else
		self.DebugUI.Panel.Size = UDim2.fromOffset(260, 175)
		self.DebugUI.Text.Text =
			"FPS: " .. self.Runtime.FPS ..
			"\nTargets detectados: " .. self.Runtime.DetectedTargets ..
			"\nVisuales activos: " .. self:GetVisualCount() ..
			"\nRaycasts/s: " .. self.Runtime.RaycastsPerSecond ..
			"\nUpdate visual: " .. string.format("%.2f ms", self.Runtime.VisualUpdateTimeMs) ..
			"\nBox3D: " .. tostring(self.Config.ShowBox3D) ..
			"\nVisibilidad: " .. tostring(self.Config.VisibilityCheck)
	end
end


function SVT:ShowShutdownConfirm()
	if not self.UI or not self.UI.ShutdownOverlay then
		return
	end

	local unsavedWarning = ""
	if self.Runtime.UnsavedChanges then
		unsavedWarning = "\n\n⚠ Hay cambios sin guardar. Si cierras ahora, esos cambios podrían perderse."
	end

	self.UI.ShutdownMessage.Text =
		"¿Seguro que quieres cerrar totalmente el SVT?\n\n" ..
		"Esto desactivará todas las funciones, limpiará los visuales activos, cerrará el panel Debug y eliminará la bolita flotante. Para volver a usarlo tendrás que ejecutar el LocalScript otra vez." ..
		unsavedWarning

	self.UI.ShutdownOverlay.Visible = true
end

function SVT:HideShutdownConfirm()
	if self.UI and self.UI.ShutdownOverlay then
		self.UI.ShutdownOverlay.Visible = false
	end
end

function SVT:Shutdown()
	if self.Runtime.Destroyed then
		return
	end

	self.Runtime.Destroyed = true
	self.Config.Enabled = false
	self.Config.MenuOpen = false
	self.Config.ShowDebugPanel = false
	self:ClearVisuals()

	if self.UI and self.UI.Gui then
		self.UI.Gui:Destroy()
	end

	for _, connection in pairs(self.Runtime.Connections) do
		if connection and connection.Disconnect then
			connection:Disconnect()
		end
	end

	print("[SVT] Sistema cerrado totalmente. Ejecuta de nuevo el LocalScript para volver a activarlo.")
end

function SVT:ToggleMenu(force)
	if self.Runtime.Destroyed or not self.UI or not self.UI.Main then
		return
	end

	if force ~= nil then
		self.Config.MenuOpen = force
	else
		self.Config.MenuOpen = not self.Config.MenuOpen
	end

	self.UI.Main.Visible = self.Config.MenuOpen

	if self.Config.MenuOpen then
		self.UI.Main.Size = UDim2.fromOffset(810, 540)

		TweenService:Create(self.UI.Main, TweenInfo.new(0.18), {
			Size = UDim2.fromOffset(860, 570)
		}):Play()
	end
end

function SVT:Toggle()
	if self.Runtime.Destroyed then
		return
	end

	self.Config.Enabled = not self.Config.Enabled
	self:RefreshUI(true)
end

function SVT:Update()
	if self.Runtime.Destroyed then
		return
	end

	local now = os.clock()

	self.Runtime.FrameCounter += 1

	if now - self.Runtime.LastFPSUpdate >= 1 then
		self.Runtime.FPS = self.Runtime.FrameCounter
		self.Runtime.FrameCounter = 0
		self.Runtime.LastFPSUpdate = now
	end

	if now - self.Runtime.LastRaycastCounterReset >= 1 then
		self.Runtime.RaycastsPerSecond = self.Runtime.RaycastsThisSecond
		self.Runtime.RaycastsThisSecond = 0
		self.Runtime.LastRaycastCounterReset = now
	end

	if not self.Config.Enabled then
		if now - self.Runtime.LastUIStatsUpdate > (self.Config.UIStatsRate or 0.5) then
			self.Runtime.LastUIStatsUpdate = now
			self:UpdateDebugPanel()
		end
		return
	end

	if now - self.Runtime.LastUpdate < self.Config.UpdateRate then
		return
	end

	local updateStart = os.clock()
	self.Runtime.LastUpdate = now

	local activeTargets = {}
	local targets = self:GetTargets()

	for _, target in ipairs(targets) do
		activeTargets[target.Model] = true
		self:UpdateVisual(target)
	end

	for model in pairs(self.Runtime.Visuals) do
		if not activeTargets[model] then
			self:RemoveVisual(model)
		end
	end

	self.Runtime.VisualUpdateTimeMs = (os.clock() - updateStart) * 1000

	if now - self.Runtime.LastUIStatsUpdate > (self.Config.UIStatsRate or 0.5) then
		self.Runtime.LastUIStatsUpdate = now

		if self.Config.MenuOpen then
			self:RefreshUI(false)
			self:UpdateUIStats()
		end

		self:UpdateDebugPanel()
	end
end

function SVT:Init()
	self:CreateUI()
	self:CreateSplashScreen()

	self.Runtime.Connections.InputBegan = UserInputService.InputBegan:Connect(function(input, gameProcessed)
		if gameProcessed then
			return
		end

		if input.KeyCode == self.Config.MenuKey then
			self:ToggleMenu()
		elseif input.KeyCode == self.Config.ToggleKey then
			self:Toggle()
		elseif input.KeyCode == self.Config.DebugKey then
			self.Config.ShowDebugPanel = not self.Config.ShowDebugPanel
			self:RefreshUI(true)
			self:UpdateDebugPanel()
		end
	end)

	self.Runtime.Connections.RenderStepped = RunService.RenderStepped:Connect(function()
		self:Update()
	end)

	print("[SVT] Sistema de Visión Táctica V2.0 Demo iniciado.")
end

SVT:Init()