---@meta
---CONTROL Lua Engine API definitions for Age of Empires II: Definitive Edition.
---Use with Lua Language Server (sumneko.lua) for IntelliSense.
---Reference: https://airef.github.io for UnitObjectType, UnitClass, Technology IDs.

-- =============================================================================
-- LIFECYCLE CALLBACKS (optional; implement only what you need)
-- =============================================================================

---When a module is assigned to a player, native AI actions for that player are suppressed.

---Called when module is selected or AI is enabled. Use for Settings.Add* only. Do NOT call game API.
---@param assignedPlayerId integer Player assigned to this module instance.
function Load(assignedPlayerId) end

---Called when game is ready, world changed, module reloaded, or AI enabled. One-time setup.
---Prefer read-only initialization here; Tournament Mode can block game commands outside Update()
---and selected engine, render, and GameOptions helpers.
function Init() end

---Called at configurable interval (default 1.0s) while game runs. Main game logic.
---Use this callback for game commands, especially when Tournament Mode is enabled.
function Update() end

---Called every frame while game runs. Use for drawing overlays and read-only facts.
---Avoid game commands here; Tournament Mode can block them outside Update()
---and can also restrict selected engine, render, and GameOptions helpers.
function Render() end

---Called once when game ends, a replay ends, or the match is exited manually.
---Opening the tech tree, options, hotkeys, save or load screen does not end the match.
---On manual exit, `hasWon` is `false`.
---@param hasWon boolean Whether the assigned player won.
function End(hasWon) end

---Called when module is unloaded, AI is disabled, or engine is ejected. Use for IPC cleanup.
function Unload() end

-- =============================================================================
-- TYPES
-- =============================================================================

---@class Vector2
---@field x number X coordinate. Use lowercase field names for vector components.
---@field y number Y coordinate. Use lowercase field names for vector components.
---@field new fun(x: number, y: number): Vector2
Vector2 = {}

---@param x number
---@param y number
---@return Vector2
function Vector2.new(x, y) end

---@return number
function Vector2:LengthSqr() end

---@return number
function Vector2:Length() end

---Normalizes the vector in place.
function Vector2:Normalize() end

---@return Vector2
function Vector2:Normalized() end

---@param other Vector2
---@return number
function Vector2:Dot(other) end

---@param other Vector2
---@return number
function Vector2:Cross(other) end

---@return boolean
function Vector2:IsNearlyZero() end

---@param target Vector2
---@param alpha number
---@return Vector2
function Vector2:Lerp(target, alpha) end

---@param other Vector2
---@return number
function Vector2:Distance(other) end
---@deprecated Use `Vector2.new(...)`.
---@param x number
---@param y number
---@return Vector2
function Vector2(x, y) end

---@class Vector3
---@field x number X coordinate. Use lowercase field names for vector components.
---@field y number Y coordinate. Use lowercase field names for vector components.
---@field z number Z coordinate. Use lowercase field names for vector components.
---@field new fun(x: number, y: number, z: number): Vector3
Vector3 = {}

---@param x number
---@param y number
---@param z number
---@return Vector3
function Vector3.new(x, y, z) end

---@return number
function Vector3:LengthSqr() end

---@return number
function Vector3:Length() end

---Normalizes the vector in place.
function Vector3:Normalize() end

---@return Vector3
function Vector3:Normalized() end

---@param other Vector3
---@return number
function Vector3:Dot(other) end

---@param other Vector3
---@return Vector3
function Vector3:Cross(other) end

---@return boolean
function Vector3:IsNearlyZero() end

---@param target Vector3
---@param alpha number
---@return Vector3
function Vector3:Lerp(target, alpha) end

---@param other Vector3
---@return number
function Vector3:Distance(other) end
---@deprecated Use `Vector3.new(...)`.
---@param x number
---@param y number
---@param z number
---@return Vector3
function Vector3(x, y, z) end

---@class Vector4
---@field x number X coordinate. Use lowercase field names for vector components.
---@field y number Y coordinate. Use lowercase field names for vector components.
---@field z number Z coordinate. Use lowercase field names for vector components.
---@field w number W coordinate. Use lowercase field names for vector components.
---@field new fun(x: number, y: number, z: number, w: number): Vector4
Vector4 = {}

---@param x number
---@param y number
---@param z number
---@param w number
---@return Vector4
function Vector4.new(x, y, z, w) end

---@return number
function Vector4:LengthSqr() end

---@return number
function Vector4:Length() end

---Normalizes the vector in place.
function Vector4:Normalize() end

---@return Vector4
function Vector4:Normalized() end

---@param other Vector4
---@return number
function Vector4:Dot(other) end

---@return boolean
function Vector4:IsNearlyZero() end

---@param target Vector4
---@param alpha number
---@return Vector4
function Vector4:Lerp(target, alpha) end

---@param other Vector4
---@return number
function Vector4:Distance(other) end
---@deprecated Use `Vector4.new(...)`.
---@param x number
---@param y number
---@param z number
---@param w number
---@return Vector4
function Vector4(x, y, z, w) end

---@class Color
---@field new fun(r: number, g: number, b: number, a?: number): Color
---@field Parse fun(hexStr: string): Color
---@field HSV fun(h: number, s: number, v: number, a?: number): Color
Color = {}

---Create color. With integer arguments (255) the components are 0-255; with any float
---argument (1.0, 0.5) they are 0-1. Color(1.0, 1.0, 1.0) is white, Color(1, 1, 1) almost black.
---@param r number Red
---@param g number Green
---@param b number Blue
---@param a? number Alpha (default opaque)
---@return Color
function Color.new(r, g, b, a) end

---Parse color from hex string.
---@param hexStr string
---@return Color
function Color.Parse(hexStr) end

---Create color from HSV, each 0-1.
---@param h number Hue
---@param s number Saturation
---@param v number Value
---@param a? number Alpha (0-1, default 1)
---@return Color
function Color.HSV(h, s, v, a) end

---@class ResourceCost
---@field [1] ResourceType
---@field [2] integer
---@field resourceId ResourceType
---@field amount integer

---@class GameOptions
---Lobby and pre-game configuration handle returned by `GetCurrentGameOptions()`.
---Setter methods return `false` when called while already in game.
---Tournament Mode can also block these methods.
GameOptions = {}

---@return OptionsAIDifficulty
function GameOptions:GetAIDifficulty() end

---@param difficulty OptionsAIDifficulty
---@return boolean
function GameOptions:SetAIDifficulty(difficulty) end

---@return OptionsCivilizationSet
function GameOptions:GetCivilizationSet() end

---@param civilizationSet OptionsCivilizationSet
---@return boolean
function GameOptions:SetCivilizationSet(civilizationSet) end

---@return OptionsGameMode
function GameOptions:GetGameMode() end

---@param gameMode OptionsGameMode
---@return boolean
function GameOptions:SetGameMode(gameMode) end

---@return OptionsMapSize
function GameOptions:GetMapSize() end

---@param mapSize OptionsMapSize
---@return boolean
function GameOptions:SetMapSize(mapSize) end

---@return OptionsAge
function GameOptions:GetStartingAge() end

---@param age OptionsAge
---@return boolean
function GameOptions:SetStartingAge(age) end

---@return OptionsAge
function GameOptions:GetEndingAge() end

---@param age OptionsAge
---@return boolean
function GameOptions:SetEndingAge(age) end

---@return number
function GameOptions:GetGameSpeed() end

---@param gameSpeed number
---@return boolean
function GameOptions:SetGameSpeed(gameSpeed) end

---@return OptionsRevealMap
function GameOptions:GetRevealMap() end

---@param revealMap OptionsRevealMap
---@return boolean
function GameOptions:SetRevealMap(revealMap) end

---@return OptionsVictory
function GameOptions:GetVictory() end

---@param victory OptionsVictory
---@return boolean
function GameOptions:SetVictory(victory) end

---@return integer
function GameOptions:GetVictoryLimit() end

---@param victoryLimit integer
---@return boolean
function GameOptions:SetVictoryLimit(victoryLimit) end

---@return OptionsResources
function GameOptions:GetResources() end

---@param resources OptionsResources
---@return boolean
function GameOptions:SetResources(resources) end

---@return integer
function GameOptions:GetPopulation() end

---@param population integer
---@return boolean
function GameOptions:SetPopulation(population) end

---@return boolean
function GameOptions:GetTeamsNotTogether() end

---@param teamsNotTogether boolean
---@return boolean
function GameOptions:SetTeamsNotTogether(teamsNotTogether) end

---@return boolean
function GameOptions:GetRecordGame() end

---@param recordGame boolean
---@return boolean
function GameOptions:SetRecordGame(recordGame) end

---@return boolean
function GameOptions:GetTeamPositions() end

---@param teamPositions boolean
---@return boolean
function GameOptions:SetTeamPositions(teamPositions) end

---@return boolean
function GameOptions:GetFullTechTree() end

---@param fullTechTree boolean
---@return boolean
function GameOptions:SetFullTechTree(fullTechTree) end

---@return boolean
function GameOptions:GetLockTeams() end

---@param lockTeams boolean
---@return boolean
function GameOptions:SetLockTeams(lockTeams) end

---@return boolean
function GameOptions:GetLockSpeed() end

---@param lockSpeed boolean
---@return boolean
function GameOptions:SetLockSpeed(lockSpeed) end

---@return boolean
function GameOptions:GetTurboMode() end

---@param turboMode boolean
---@return boolean
function GameOptions:SetTurboMode(turboMode) end

---@return boolean
function GameOptions:GetAntiquityMode() end

---@param antiquityMode boolean
---@return boolean
function GameOptions:SetAntiquityMode(antiquityMode) end

---Selected map. `OptionsLocation.CUSTOM_MAP_POOL` after `SetRandomMapPoolLocations()` with two or more
---locations; during a match, the map the game started.
---@return OptionsLocation
function GameOptions:GetLocation() end

---@param location OptionsLocation
---@return boolean
function GameOptions:SetLocation(location) end

---Set the lobby's random map pool. Passing a single entry behaves like `SetLocation(...)`.
---@param locations OptionsLocation[]|integer[]
---@return boolean
function GameOptions:SetRandomMapPoolLocations(locations) end

---Requested fixed seed; nil means the game picks one.
---@return integer|nil
function GameOptions:GetRandomMapSeed() end

---Stages an exact unsigned 32-bit seed (0 to 4294967295).
---@param seed integer
---@return boolean
function GameOptions:SetRandomMapSeed(seed) end

---Returns the request to a game-selected seed.
---@return boolean
function GameOptions:ClearRandomMapSeed() end

---@return RandomMapSource|nil
function GameOptions:GetRandomMapSource() end

---Selects a source from the current catalog generation; rejects stale values.
---@param source RandomMapSource
---@return boolean
function GameOptions:SetRandomMapSource(source) end

---@return integer
function GameOptions:GetPlayersCount() end

---@param playersCount integer
---@return boolean
function GameOptions:SetPlayersCount(playersCount) end

---@return integer
function GameOptions:GetTreatyLength() end

---@param treatyLength integer
---@return boolean
function GameOptions:SetTreatyLength(treatyLength) end

---@return boolean
function GameOptions:GetHandicap() end

---@param handicap boolean
---@return boolean
function GameOptions:SetHandicap(handicap) end

---@param playerIndex integer
---@return integer
function GameOptions:GetPlayerTeam(playerIndex) end

---@param playerIndex integer
---@param team integer
---@return boolean
function GameOptions:SetPlayerTeam(playerIndex, team) end

---@param playerIndex integer
---@return integer
function GameOptions:GetPlayerHandicapPercentage(playerIndex) end

---@param playerIndex integer
---@param handicapPercentage integer
---@return boolean
function GameOptions:SetPlayerHandicapPercentage(playerIndex, handicapPercentage) end

---@param playerIndex integer
---@return integer
function GameOptions:GetPlayerColor(playerIndex) end

---@param playerIndex integer
---@param color integer
---@return boolean
function GameOptions:SetPlayerColor(playerIndex, color) end

---@param playerIndex integer
---@return OptionsCivilization
function GameOptions:GetPlayerCivilization(playerIndex) end

---@param playerIndex integer
---@param civilization OptionsCivilization
---@return boolean
function GameOptions:SetPlayerCivilization(playerIndex, civilization) end

---Set the civilization of the currently assigned player slot.
---@param civilization OptionsCivilization
---@return boolean
function GameOptions:SetAssignedPlayerCivilization(civilization) end

---AI script of a computer slot, or nil when the slot is not a computer.
---@param playerIndex integer 0 to 7
---@return string|nil
function GameOptions:GetPlayerAI(playerIndex) end

---Makes the slot a computer that runs the named AI script. The name must be in GetAvailableAIs().
---@param playerIndex integer 0 to 7
---@param name string
---@return boolean
function GameOptions:SetPlayerAI(playerIndex, name) end

---AI scripts the lobby offers, in the lobby's order.
---@return AIScript[]
function GameOptions:GetAvailableAIs() end

---@class MapTile
---Map tile from GetMapTile or GetAllMapTiles.
MapTile = {}

---@return Vector2
function MapTile:GetPosition() end

---@return Terrain
function MapTile:GetTerrain() end

---@return integer
function MapTile:GetElevation() end

---@return TileVisibility
function MapTile:GetTileVisibility() end

---Whether the game would let the assigned player place a 1x1 building here now
---(terrain, slope and objects). nil with Multithreading on.
---@return boolean|nil
function MapTile:IsBuildable() end

---Whether land units can be here: navigatable terrain and no blocking object
---(building, tree, mine). Units standing here do not count.
---@return boolean
function MapTile:IsWalkable() end

---Whether the terrain lets land units move, whatever stands on it.
---@return boolean
function MapTile:IsNavigatable() end

---@return integer
function MapTile:GetObjectCount() end

---@return Object[]
function MapTile:GetObjects() end

---@class Object
---Unit, building, or projectile from object and projectile query helpers.
Object = {}

---Allowed even for explored resources and animals when other object methods are restricted.
---@return integer
function Object:GetId() end

---Name of the object's current graphic, such as "Villager Male (Idle)".
---@return string
function Object:GetName() end

---File name of the object's current graphic, such as "u_vil_male_villager_idleA_x1".
---@return string
function Object:GetGraphicFileName() end

---Name the game shows for the object's type, such as "Villager" or "Town Center",
---in the game's language. Empty for types without one.
---@return string
function Object:GetTypeName() end

---@return ObjectType
function Object:GetObjectType() end

---@return Player|nil
function Object:GetOwningPlayer() end

---@return Object|nil
function Object:GetGarrisonObject() end

---@return Vector3
function Object:GetTargetPosition() end

---@return Vector3|nil
function Object:GetActionTargetPosition() end

---Projectiles only: the point the projectile flies to (z = 0), including the miss and target lead.
---On a miss it flies on to the ground, at most 2 tiles further.
---@return Vector3|nil
function Object:GetImpactPosition() end

---@return Object|nil
function Object:GetTargetObject() end

---For a projectile in flight, the unit flight direction on the ground.
---@return Vector3
function Object:GetDirection() end

---@return Vector3
function Object:GetPosition() end

---@return MapTile|nil
function Object:GetCurrentMapTile() end

---@return number
function Object:GetHitpoints() end

---@return number
function Object:GetMaxHitpoints() end

---False for foundations.
---@return boolean
function Object:IsAlive() end

---True for a building that is not finished yet (ObjectData.STATUS 0).
---@return boolean
function Object:IsFoundation() end

---@return UnitObjectType
function Object:GetUnitObjectType() end

---@return UnitClass
function Object:GetClass() end

---@param attribute ObjectAttribute
---@param damageType? integer
---@return number|nil nil in snapshot mode (Multithreading or Tournament Mode) when the value is not captured
function Object:GetAttribute(attribute, damageType) end

---@param objectData ObjectData
---@return integer|nil nil in snapshot mode (Multithreading or Tournament Mode) when the value is not captured
function Object:GetObjectData(objectData) end

---Get this object's current native path as world positions.
---@return Vector3[]
function Object:GetPath() end

---Calculate a path from this object's current position to a target world position.
---@param targetPos Vector3
---@return Vector3[]
function Object:CalculatePath(targetPos) end

---@return boolean
function Object:IsIdle() end

---True while the unit follows a path. False for buildings and other static objects.
---@return boolean
function Object:IsMoving() end

---@class Sprite
---@field name string graphic name, same as GetName()
---@field fileName string graphic file name, same as GetGraphicFileName()
---@field facet integer direction the object faces, from 0; ignore when facetCount is 1
---@field facetCount integer directions in the graphic (16 for a villager)
---@field frameCount integer frames in one animation cycle of one direction
---@field frameDuration number seconds per frame at normal game speed

---The graphic the game draws for this object now. The current frame is not available.
---@return Sprite|nil nil when the object has no graphic
function Object:GetSprite() end

---@return boolean
function Object:IsScouting() end

---@return boolean
function Object:IsVisible() end

---@return boolean
function Object:IsExplored() end

---@class Player
---Player from GetAssignedPlayer, GetPlayerById.
---Access to other players' facts, attributes, tech, and object queries may be limited
---when "Modules See Everything" is disabled.
Player = {}

---@return integer
function Player:GetId() end

---@return PlayerType
function Player:GetPlayerType() end

---@return Object[]
function Player:GetPlayerObjects() end

---@return Vector2
function Player:GetCameraPosition() end

---@return Object|nil
function Player:GetMouseHoveredObject() end

---@return Object|nil
function Player:GetSelectedObject() end

---@return integer
function Player:GetSelectedObjectCount() end

---@return string
function Player:GetPlayerName() end

---@return integer
function Player:GetCivilizationId() end

---@return string
function Player:GetCivilizationName() end

---@return Color
function Player:GetColor() end

---@param attribute PlayerAttribute
---@return number
function Player:GetAttribute(attribute) end

---Farms (or pastures) in the reseed queue, 0 to 40.
---@return integer
function Player:GetFarmReseedQueue() end

---Fish traps in the rebuild queue, 0 to 40.
---@return integer
function Player:GetFishTrapRebuildQueue() end

---@return boolean
function Player:IsAutoFarmReseedEnabled() end

---@return boolean
function Player:IsAutoFishTrapRebuildEnabled() end

---Goal goalId (1-16384) of the player's AI script. nil when the player is not a
---computer player with an AI script, the module may not read this player, or the
---id is out of range.
---@param goalId integer
---@return integer|nil
function Player:GetGoal(goalId) end

---Goals firstGoalId to lastGoalId as a list: values[1] is goal firstGoalId. nil in
---the same cases as GetGoal.
---@param firstGoalId integer
---@param lastGoalId integer
---@return integer[]|nil
function Player:GetGoals(firstGoalId, lastGoalId) end

---@param unitId UnitObjectType
---@return integer
function Player:GetUnitTypeCount(unitId) end

---@param factId Fact
---@param parameter? integer
---@return number|nil nil in snapshot mode (Multithreading or Tournament Mode) when the value is not captured
function Player:GetFact(factId, parameter) end

---@param unitId UnitObjectType
---@param isBuilding? boolean
---@return boolean
function Player:CanAfford(unitId, isBuilding) end

---Get the current research cost for this player.
---@param technology Technology
---@return ResourceCost[]
function Player:GetTechCost(technology) end

---Get the current object cost for this player.
---@param unitObjectType UnitObjectType
---@param costMultiplier? number
---@return ResourceCost[]
function Player:GetObjectCost(unitObjectType, costMultiplier) end

---@param unitObjectType UnitObjectType
---@return boolean
function Player:IsObjectTypeAvailable(unitObjectType) end

---@param technology Technology
---@return ResearchState
function Player:GetResearchState(technology) end

---@param technology Technology
---@return boolean
function Player:CanAffordResearch(technology) end

---@param technology Technology
---@return boolean
function Player:CanResearch(technology) end

---@param technology Technology
---@return boolean
function Player:IsTechnologyResearched(technology) end

---@param unitTypes UnitObjectType[]
---@return Object[]
function Player:GetObjectsByTypes(unitTypes) end

---@param unitTypes UnitObjectType[]
---@return Object[]
function Player:GetObjectsByMostCommonType(unitTypes) end

---@param unitClass UnitClass
---@return Object[]
function Player:GetObjectsByClass(unitClass) end

---@param unitClass UnitClass
---@return Object[]
function Player:GetObjectsByClassDeadInclusive(unitClass) end

---The player's buildings that are not finished yet. The other object lists leave them out.
---@return Object[]
function Player:GetFoundations() end

---Number of objects GetObjectsByTypes returns, without building the list.
---@param unitTypes UnitObjectType[]
---@return integer
function Player:CountObjectsByTypes(unitTypes) end

---Number of objects GetObjectsByClass returns, without building the list.
---@param unitClass UnitClass
---@return integer
function Player:CountObjectsByClass(unitClass) end

---@return Object[]
function Player:GetTownCenters() end

---@return boolean
function Player:HasWon() end

---@param player Player
---@return boolean
function Player:IsAlliedWith(player) end

---@param player Player
---@return boolean
function Player:IsEnemyTo(player) end

-- =============================================================================
-- COMMANDS (Game API — Actions)
-- Usually callable from Init(), Update(), or Render().
-- Tournament Mode can block these outside Update().
-- Tournament Mode can also restrict selected engine, render, and GameOptions helpers.
-- Command bindings remain available when CONTROL's "Spectator Mode" option is enabled.
-- =============================================================================

---Write message to log window.
---@param message string
function Log(message) end

---Show or hide the engine's UI state.
---@param visible boolean
function SetEngineUIVisibility(visible) end

---Request the CONTROL engine to unload itself. While DispatchQuitGame() or a start is in progress, waits until that has finished, for up to 30 seconds.
function UnloadEngine() end

---Set game speed multiplier (e.g. 1.5, 30).
---@param multiplier number
function SetGameSpeedMultiplier(multiplier) end

---Returns whether an in-game menu is currently open.
---@return boolean
function IsMenuOpen() end

---Dispatch the menu action that starts the currently configured match.
---@return boolean
function DispatchStartGame() end

---Dispatch the action that restarts the current or recently ended match.
---@return boolean
function DispatchRestartGame() end

---Dispatch the in-game resign action.
---@return boolean
function DispatchResignGame() end

---Dispatch the in-game quit action.
---@return boolean
function DispatchQuitGame() end

---Load a save file by filename from the game's save list.
---@param saveGameFileName string
---@return boolean
function DispatchLoadGame(saveGameFileName) end

---Get the currently available save filenames from the game UI.
---@return string[]
function GetAvailableSaveFiles() end

---Get the current lobby or profile-backed game options handle, if available.
---@return GameOptions|nil
function GetCurrentGameOptions() end

---Move camera to position.
---@param position Vector2
function SetCameraPosition(position) end

---Send message to local chat.
---@param message string
function SendChatMessage(message) end

---Train units while automatically selecting a valid source for the assigned player.
---@overload fun(unitId: UnitObjectType, amount?: integer): boolean
---Train units at specified building types. amount defaults to 1.
---@param trainSources UnitObjectType[] Buildings that can train (e.g. {UnitObjectType.TOWN_CENTER_FEUDAL_AGE})
---@param unitId UnitObjectType Unit type to train
---@param amount? integer Amount to train (default 1)
---@return boolean
function TrainUnit(trainSources, unitId, amount) end

---Order units to attack/target object. With queue true, add the order after their current ones, as shift-right-click does.
---@param units Object[]
---@param target Object
---@param queue? boolean
---@return boolean
function UnitsTargetObject(units, target, queue) end

---Order builders to construct structure.
---@param builders Object[]
---@param structureId UnitObjectType
---@param position Vector3
---@return boolean
function UnitsBuildStructure(builders, structureId, position) end

---Move units to position. With queue true, add the position to their waypoints, as shift-click does.
---@param units Object[]
---@param position Vector3
---@param queue? boolean
---@return boolean
function UnitsMove(units, position, queue) end

---Enable auto-scouting.
---@return boolean
function EnableScouting() end

---Research technology while automatically selecting a valid source for the assigned player.
---@param technology Technology
---@return boolean
function ResearchTechnology(technology) end

---Delete a unit.
---@param unit Object
function DeleteUnit(unit) end

---Destroy a building.
---@param building Object
function DestroyBuilding(building) end

---Set gather point for buildings.
---@param buildings Object[]
---@param targetPosition Vector3
function SetGatherPoint(buildings, targetPosition) end

---Ring town bell.
---@param building Object
---@param isCallingIn boolean
function RingTownBell(building, isCallingIn) end

---Send the villagers garrisoned in the building back to work.
---@param building Object
function SendBackToWork(building) end

---Send the villagers garrisoned in all of the player's buildings back to work.
---`building` is any of the player's buildings.
---@param building Object
function SendAllBackToWork(building) end

---Set units to auto-scout stance.
---@param units Object[]
function SetUnitStanceAutoScout(units) end

---Set units to patrol stance.
---@param units Object[]
---@param targetPosition Vector3
function SetUnitStancePatrol(units, targetPosition) end

---Set units to guard object.
---@param units Object[]
---@param targetObject Object
function SetUnitStanceGuard(units, targetObject) end

---Set units to follow object. Villagers may stop following once the target moves.
---@param units Object[]
---@param targetObject Object
function SetUnitStanceFollow(units, targetObject) end

---Set units to attack-move stance.
---@param units Object[]
---@param targetPosition Vector3
function SetUnitStanceAttackMove(units, targetPosition) end

---Garrison units in building.
---@param units Object[]
---@param targetObject Object
function SetUnitStanceGarrison(units, targetObject) end

---Ungarrison unit.
---@param sourceObjects Object[]
---@param unit Object
function SetUnitStanceUngarrison(sourceObjects, unit) end

---Set units to seek shelter.
---@param units Object[]
function SetUnitStanceSeekShelter(units) end

---Set combat stance for units.
---@param units Object[]
---@param stance UnitCombatStance
function SetUnitCombatStance(units, stance) end

---Set the formation of owned units, as the game's formation buttons do. It
---takes effect when the units next move together.
---@param units Object[]
---@param formation Formation
function SetFormation(units, formation) end

---Add farms to the reseed queue, as the Mill's Reseed Farm button does. The
---game takes the cost now and adds as many of `amount` as the player can
---afford; the queue holds up to 40. Civilizations with pastures queue pastures.
---@param amount integer 1 to 40
---@return boolean
function QueueFarmReseeds(amount) end

---Remove up to `amount` farms from the reseed queue and refund their cost.
---@param amount integer 1 to 40
---@return boolean
function CancelFarmReseeds(amount) end

---Turn automatic farm reseeding on or off. While on, the game queues a farm
---when one expires and the player can pay.
---@param enabled boolean
---@return boolean
function SetAutoFarmReseed(enabled) end

---Add fish traps to the rebuild queue, as the Dock's Rebuild Fish Trap button does.
---@param amount integer 1 to 40
---@return boolean
function QueueFishTrapRebuilds(amount) end

---Remove up to `amount` fish traps from the rebuild queue and refund their cost.
---@param amount integer 1 to 40
---@return boolean
function CancelFishTrapRebuilds(amount) end

---Turn automatic fish trap rebuilding on or off.
---@param enabled boolean
---@return boolean
function SetAutoFishTrapRebuild(enabled) end

---Set goal goalId (1-16384) of the player's AI script (.per) to a 32-bit whole
---number. The player must be a computer player whose script runs: turn Suppress
---Native AI off. Not a game command; does not count toward Sequential Actions.
---@param goalId integer
---@param value integer
---@return boolean
function SetGoal(goalId, value) end

---Set the goals from firstGoalId on to the list values. The script sees all of
---them in its next rule pass, never part of them.
---@param firstGoalId integer
---@param values integer[]
---@return boolean
function SetGoals(firstGoalId, values) end

-- =============================================================================
-- FACTS (Game API — Read State) — Safe from Init(), Update(), or Render().
-- Tournament Mode restrictions apply to commands, not these read-only queries.
-- =============================================================================

---Get fact value (population, resources, etc.). parameter often 0.
---@param factId Fact
---@param parameter? integer
---@return number|nil nil in snapshot mode (Multithreading or Tournament Mode) when the value is not captured
function GetFact(factId, parameter) end

---Count of unit type for the assigned player.
---@param unitId UnitObjectType
---@return integer
function GetUnitTypeCount(unitId) end

---Player attribute (PlayerAttribute enum).
---@param attribute PlayerAttribute
---@return number
function GetAttribute(attribute) end

---Can the assigned player afford a unit or building.
---@param unitId UnitObjectType
---@param isBuilding? boolean
---@return boolean
function CanAfford(unitId, isBuilding) end

---Get the current research cost for the assigned player.
---@param technology Technology
---@return ResourceCost[]
function GetTechCost(technology) end

---Get the current object cost for the assigned player.
---@param unitObjectType UnitObjectType
---@param costMultiplier? number
---@return ResourceCost[]
function GetObjectCost(unitObjectType, costMultiplier) end

---Whether the assigned player can currently access the requested object type.
---@param unitObjectType UnitObjectType
---@return boolean
function IsObjectTypeAvailable(unitObjectType) end

---Can research technology.
---@param technology Technology
---@return boolean
function CanResearch(technology) end

---Is technology researched.
---@param technology Technology
---@return boolean
function IsTechnologyResearched(technology) end

---@param unitType UnitObjectType
---@return Object[]
function GetObjectsByType(unitType) end

---@param unitTypes UnitObjectType[]
---@return Object[]
function GetObjectsByTypes(unitTypes) end

---@param unitClass UnitClass
---@return Object[]
function GetObjectsByClass(unitClass) end

---@param classes UnitClass[]
---@return Object[]
function GetObjectsByClasses(classes) end

---Current game time in seconds.
---@return number
function GetGameTime() end

---Milliseconds on a monotonic high-resolution clock with an arbitrary start.
---Subtract two values to measure a duration.
---@return number
function GetClockMs() end

---@class FunctionTelemetry
---@field count integer calls since the module loaded
---@field totalMs number
---@field sampleCount integer calls in the recent window (at most 256)
---@field averageMs number
---@field p50Ms number
---@field p95Ms number
---@field maxMs number

---@class ApiCallTelemetry
---@field name string function name at the call site, or "(unnamed)"
---@field count integer calls since the module loaded
---@field totalMs number time spent inside the function

---@class ModuleTelemetry
---@field update FunctionTelemetry
---@field render FunctionTelemetry
---@field lateUpdates integer updates that ran a full interval or more late
---@field skippedIntervals integer update intervals dropped because of that
---@field deferredUpdates integer Multithreading: an update came due while the previous one ran
---@field api ApiCallTelemetry[] native calls, longest total first; empty unless the API Profiling setting is on

---Timing of the calling module instance; nil outside a module callback.
---@return ModuleTelemetry|nil
function GetModuleTelemetry() end

---Get all currently retained chat messages from the in-game chat buffer.
---@return string[]
function GetAllChatMessages() end

---Get the most recent chat message, if one exists.
---@return string|nil
function GetLastChatMessage() end

---Get chat messages that appeared since the previous call for this module instance.
---The first call returns the current retained chat buffer.
---@return string[]
function GetNewChatMessages() end

---Whether replay playback is currently paused.
---@return boolean
function IsGamePaused() end

---Pause or unpause replay playback.
---@param paused boolean
function SetGamePaused(paused) end

---Set replay playback speed.
---@param speed ReplaySpeed
function SetReplaySpeed(speed) end

---Get the current replay file name.
---@return string
function GetCurrentReplayFileName() end

---Calculate a native path between two world positions.
---@param from Vector3
---@param to Vector3
---@param collisionRadius? number
---@return Vector3[]
function CalculatePath(from, to, collisionRadius) end

---@return Player
function GetAssignedPlayer() end

---Available during Load() and in-game callbacks.
---@return integer
function GetAssignedPlayerId() end

---Assign a module to a player and reload it immediately.
---@param playerId integer
---@param moduleName string
---@return boolean
function AssignAndLoadModule(playerId, moduleName) end

---May return a Player handle for any slot, but data access can be restricted for
---non-assigned players when "Modules See Everything" is disabled.
---@param id integer
---@return Player
function GetPlayerById(id) end

---@return integer
function GetPlayerCount() end

---Rebuilds the engine-owned tile snapshot buffer and returns `(ptr, size)`.
---@return integer ptr
---@return integer size
function GetMapTilesPtr() end

---@return integer
function GetMapWidth() end

---@return integer
function GetMapHeight() end

---@param x integer|Vector2
---@param y? integer
---@return MapTile|nil
function GetMapTile(x, y) end

---@return MapTile[]
function GetAllMapTiles() end

---Runs the game's placement check of an object type for the assigned player.
---Returns the result and, for BLOCKED, the blocking object's id. nil with
---Multithreading on.
---@param objectTypeId integer
---@param position Vector2|Vector3
---@return PlacementResult|nil result
---@return integer|nil blockingObjectId
function CheckPlacement(objectTypeId, position) end

---True when CheckPlacement returns CAN_PLACE. nil with Multithreading on.
---@param objectTypeId integer
---@param position Vector2|Vector3
---@return boolean|nil
function CanPlaceObject(objectTypeId, position) end

---Rebuilds the engine-owned object snapshot buffer and returns `(ptr, size)`.
---Dead-inclusive.
---@return integer ptr
---@return integer size
function GetObjectsPtr() end

---Objects inside the rectangle between pos1 and pos2. unitClass and owner
---(a player id) filter the result; nil skips a filter.
---@param pos1 Vector2
---@param pos2 Vector2
---@param unitClass? UnitClass|nil
---@param owner? integer|nil
---@return Object[]
function GetObjectsInArea(pos1, pos2, unitClass, owner) end

---@class ObjectStates
---Aligned arrays: index i of every array describes the same object.
---@field id integer[]
---@field unitType UnitObjectType[]
---@field class UnitClass[]
---@field playerId integer[] -1 without an owner
---@field x number[]
---@field y number[]
---@field hitpoints integer[]
---@field targetId integer[] -1 without a visible target
---@field alive boolean[]

---Reads several objects in one call. Skips nil entries, objects that no
---longer exist and objects that are not visible; use `id` to match results.
---@param objects Object[]
---@return ObjectStates
function GetObjectStates(objects) end

---@class ObjectChanges
---Ids in ascending order.
---@field created integer[]
---@field destroyed integer[]
---@field damaged integer[] objects with fewer hitpoints than at the previous call

---Changes to the assigned player's objects (GetAssignedPlayer():GetPlayerObjects())
---since the previous call from this module instance. The first call after a
---module load reports every object as created.
---@return ObjectChanges
function GetObjectChanges() end

---@param objectTypeId UnitObjectType|integer
---@param objectData ObjectData
---@return integer|nil nil in snapshot mode (Multithreading or Tournament Mode) when the value is not captured
function GetObjectTypeData(objectTypeId, objectData) end

---@param objectTypeId UnitObjectType|integer
---@param attribute ObjectAttribute
---@param damageType integer
---@return number|nil nil in snapshot mode (Multithreading or Tournament Mode) when the value is not captured
function GetObjectTypeAttribute(objectTypeId, attribute, damageType) end

---@param player Player
---@return boolean
function IsEnemyPlayer(player) end

---@param id integer
---@return Object|nil
function GetObjectById(id) end

---@param id integer
---@return Object|nil
function GetProjectileById(id) end

---@return Object[]
function GetAllProjectiles() end

---@param projectileType ProjectileType
---@return Object[]
function GetProjectilesByType(projectileType) end

---@return VictoryCondition
function GetVictoryCondition() end

---Winning player if game ended.
---@return Player|nil
function GetVictoryPlayer() end

-- =============================================================================
-- RENDER API — Use in Render(). Screen, World, Minimap coordinate spaces.
-- =============================================================================

---@return Vector2
function GetScreenSize() end

---@param position Vector2
---@return boolean
function IsOnScreen(position) end

---@param text string
---@param position Vector2
---@param size number
---@param color Color
---@param center boolean
---@param border? boolean
function RenderText(text, position, size, color, center, border) end

---@param from Vector2
---@param to Vector2
---@param color Color
---@param thickness number
function RenderLine(from, to, color, thickness) end

---@param position Vector2
---@param radius number
---@param color Color
---@param thickness number
---@param segments? integer
function RenderCircle(position, radius, color, thickness, segments) end

---@param position Vector2
---@param radius number
---@param color Color
---@param segments? integer
function RenderCircleFilled(position, radius, color, segments) end

---@param from Vector2
---@param to Vector2
---@param color Color
---@param rounding number
---@param roundingCornersFlags integer
---@param thickness number
function RenderRect(from, to, color, rounding, roundingCornersFlags, thickness) end

---@param from Vector2
---@param to Vector2
---@param color Color
---@param rounding number
---@param roundingCornersFlags integer
function RenderRectFilled(from, to, color, rounding, roundingCornersFlags) end

---@param worldPos Vector3
---@return boolean
function IsWorldPosOnScreen(worldPos) end

---@param worldPos Vector3
---@return Vector2
function WorldToScreen(worldPos) end

---@param worldPos Vector3
---@return Vector2
function WorldToMinimap(worldPos) end

---@return number
function GetZoom() end

---@return Vector2
function GetCameraPosition() end

---@param from Vector3
---@param to Vector3
---@param color Color
---@param thickness? number
function RenderWorldLine(from, to, color, thickness) end

---@param worldPos Vector3
---@param width number
---@param height number
---@param color Color
---@param thickness? number
function RenderWorldRect(worldPos, width, height, color, thickness) end

---@param worldPos Vector3
---@param width number
---@param height number
---@param color Color
function RenderWorldRectFilled(worldPos, width, height, color) end

---@param worldPos Vector3
---@param radius number
---@param color Color
---@param thickness? number
---@param segments? integer
function RenderWorldCircle(worldPos, radius, color, thickness, segments) end

---@param worldPos Vector3
---@param radius number
---@param color Color
---@param segments? integer
function RenderWorldCircleFilled(worldPos, radius, color, segments) end

---@param text string
---@param worldPos Vector3
---@param size number
---@param color Color
---@param center? boolean
---@param border? boolean
function RenderWorldText(text, worldPos, size, color, center, border) end

---@param object Object
---@param color Color
---@param thickness? number
function RenderObjectBounds(object, color, thickness) end

---@param object Object
---@param color Color
function RenderObjectBoundsFilled(object, color) end

---@param worldPos Vector3
---@param radius number
---@param color Color
function RenderMinimapDot(worldPos, radius, color) end

---@param worldPosFrom Vector3
---@param worldPosTo Vector3
---@param thickness number
---@param color Color
function RenderMinimapLine(worldPosFrom, worldPosTo, thickness, color) end

---@param worldPos Vector3
---@param width number
---@param height number
---@param color Color
---@param thickness number
function RenderMinimapRect(worldPos, width, height, color, thickness) end

---@param worldPos Vector3
---@param width number
---@param height number
---@param color Color
function RenderMinimapRectFilled(worldPos, width, height, color) end

-- =============================================================================
-- OVERLAY INPUT — Render() only
-- =============================================================================

---@class Input
Input = {}

---Register an invisible left-click rectangle each Render(). Draw it separately.
---A press and release inside the same button count once. Last registered wins on overlap.
---Up to 128 buttons per instance per frame. Disabled in Tournament Mode.
---@param id string Stable ID, unique within this instance's frame (1 to 64 bytes).
---@param from Vector2 Top-left screen pixel, inclusive.
---@param to Vector2 Bottom-right screen pixel, exclusive. Both dimensions must be positive.
---@return boolean clicked True once per completed click, at most once per frame.
function Input.Button(id, from, to) end

---Call each Render() while a panel needs a key, before the press starts.
---Blocks game-window presses, repeats, typed characters and release, including in game chat.
---IsKeyPressed still works. Arrow-key camera scrolling can still act. Disabled in Tournament Mode.
---@param vkCode integer Keyboard virtual-key code (8 to 254), such as Key.H. Skip Key.None and mouse buttons.
function Input.CaptureKey(vkCode) end

-- =============================================================================
-- SETTINGS API — Add* only from Load(); Get* from anywhere
-- =============================================================================

---@class Settings
Settings = {}

---Call only from Load().
---@param key string
---@param default boolean
function Settings.AddBool(key, default) end

---Call only from Load().
---@param key string
---@param default integer
---@param min integer
---@param max integer
function Settings.AddInt(key, default, min, max) end

---Call only from Load().
---@param key string
---@param default number
---@param min number
---@param max number
function Settings.AddFloat(key, default, min, max) end

---Call only from Load().
---@param key string
---@param default string
---@param options string[]
function Settings.AddDropdown(key, default, options) end

---Call only from Load(). Use Key.Add, Key.F, Key.Space, etc.
---@param key string
---@param defaultVkCode integer
function Settings.AddKeybind(key, defaultVkCode) end

---Call only from Load().
---@param key string
---@param defaultColor Color
function Settings.AddColor(key, defaultColor) end

---Call only from Load().
---@param key string
---@param tooltip string
function Settings.AddTooltip(key, tooltip) end

---@param key string
---@param default? boolean
---@return boolean
function Settings.GetBool(key, default) end

---@param key string
---@param default? integer
---@return integer
function Settings.GetInt(key, default) end

---@param key string
---@param default? number
---@return number
function Settings.GetFloat(key, default) end

---@param key string
---@param default? string
---@return string
function Settings.GetString(key, default) end

---@param key string
---@param defaultVkCode? integer
---@return integer
function Settings.GetKeybind(key, defaultVkCode) end

---@param key string
---@param defaultColor Color
---@return Color
function Settings.GetColor(key, defaultColor) end

---Read the held state, including captured keys and mouse buttons. Returns false while the game window is not focused.
---@param vkCode integer
---@return boolean
function IsKeyPressed(vkCode) end

-- =============================================================================
-- IPC API — For external processes (e.g. Python ML agents) via named pipes
-- =============================================================================

---@class IPC
IPC = {}

---@param pipeName string
---@return boolean
function IPC.StartServer(pipeName) end

function IPC.StopServer() end

---Queue a message for every connected client. Returns false when no client is
---connected, the envelope exceeds 1 MiB, or a client's queue is full.
---@param message string|table
---@return boolean
function IPC.Send(message) end

---Return true if queued IPC messages are available without draining them.
---@return boolean
function IPC.HasMessages() end

---@return string[]
function IPC.GetMessages() end

---Wait for the next IPC message, at most `timeoutMs` and never longer than 500 ms.
---@param timeoutMs? integer
---@return string|nil
function IPC.WaitForMessage(timeoutMs) end

---@class IPCStats
---@field connectedClients integer
---@field sentMessages integer
---@field sentBytes integer
---@field sendFailedNoClient integer
---@field sendFailedTooLarge integer
---@field sendFailedQueueFull integer
---@field receivedMessages integer
---@field receiveDroppedQueueFull integer
---@field receiveDroppedTooLarge integer
---@field receiveDroppedInvalidRouting integer
---@field slowClientDisconnects integer

---Delivery counters for this module instance's IPC server, or nil without one.
---@return IPCStats|nil
function IPC.GetStats() end

-- =============================================================================
-- Agent Bridge — lets an external program play through this module's player
-- over \\.\pipe\AoE2ControlAgentV1. Needs the Modules > Agent Bridge setting;
-- not available in multiplayer.
-- =============================================================================

---@param str string
---@return table
function ParseJSON(str) end

---@param obj table
---@return string
function ToJSON(obj) end

-- =============================================================================
-- ENUMS — Use as EnumName.VALUE
-- =============================================================================

---@enum PlayerType
PlayerType = {
    NON_PLAYER = 0,
    HUMAN = 1,
    GAIA = 2,
    BOT = 3
}

---@enum VictoryCondition
VictoryCondition = {
    STANDARD = 0,
    CONQUEST = 1,
    TIME_LIMIT = 2,
    SCORE = 3,
    CUSTOM = 4
}

---@enum ReplaySpeed
ReplaySpeed = {
    SLOW = 0,
    NORMAL = 1,
    FAST = 2,
    FASTEST = 3
}

---@enum OptionsAIDifficulty
OptionsAIDifficulty = {
    EXTREME = -1,
    HARDEST = 0,
    HARD = 1,
    MODERATE = 2,
    STANDARD = 3,
    EASIEST = 4
}

---@enum OptionsCivilizationSet
OptionsCivilizationSet = {
    ALL = 0,
    AGE_OF_EMPIRES_II = 0
}

---@enum OptionsGameMode
OptionsGameMode = {
    UNAVAILABLE = -1,
    RANDOM_MAP = 0,
    REGICIDE = 1,
    DEATH_MATCH = 2,
    SCENARIO = 3,
    KING_OF_THE_HILL = 5,
    WONDER_RACE = 6,
    DEFEND_THE_WONDER = 7,
    TURBO_RANDOM_MAP = 8,
    CAPTURE_THE_RELIC = 10,
    SUDDEN_DEATH = 11,
    BATTLE_ROYALE = 12,
    EMPIRE_WARS = 13
}

---@enum OptionsMapSize
OptionsMapSize = {
    TINY = 120,
    SMALL = 144,
    MEDIUM = 168,
    NORMAL = 200,
    LARGE = 220,
    HUGE = 240,
    LUDICROUS = 480
}

---@enum OptionsAge
OptionsAge = {
    STANDARD = 0,
    DARK_AGE = 2,
    FEUDAL_AGE = 3,
    CASTLE_AGE = 4,
    IMPERIAL_AGE = 5,
    POST_IMPERIAL_AGE = 6
}

---@enum OptionsRevealMap
OptionsRevealMap = {
    NORMAL = 0,
    EXPLORED = 1,
    ALL_VISIBLE = 2
}

---@enum OptionsVictory
OptionsVictory = {
    STANDARD = 9,
    CONQUEST = 1,
    TIME_LIMIT = 7,
    SCORE = 8,
    LAST_MAN_STANDING = 11
}

---@enum OptionsResources
OptionsResources = {
    STANDARD = 0,
    LOW = 1,
    MEDIUM = 2,
    HIGH = 3,
    ULTRA_HIGH = 4,
    INFINITE_ = 5,
    RANDOM = 6
}

---@enum OptionsLocation
OptionsLocation = {
    SCENARIO_MAP = -1,
    ARABIA = 9,
    ARCHIPELAGO = 10,
    BALTIC = 11,
    BLACK_FOREST = 12,
    COASTAL = 13,
    CONTINENTAL = 14,
    CRATER_LAKE = 15,
    FORTRESS = 16,
    GOLD_RUSH = 17,
    HIGHLAND = 18,
    ISLANDS = 19,
    MEDITERRANEAN = 20,
    MIGRATION = 21,
    RIVERS = 22,
    TEAM_ISLANDS = 23,
    SCANDANAVIA = 25,
    MONGOLIA = 26,
    YUCATAN = 27,
    SALT_MARSH = 28,
    ARENA = 29,
    KING_OF_THE_HILL = 30,
    OASIS = 31,
    GHOST_LAKE = 32,
    NOMAD = 33,
    CANALS = 34,
    CAPRICIOUS = 35,
    DINGOS = 36,
    GRAVEYARDS = 37,
    METROPOLIS = 38,
    MOATS = 39,
    PARADISE_ISLAND = 40,
    PILGRIMS = 41,
    PRAIRIE = 42,
    SEASONS = 43,
    SHERWOOD_FOREST = 44,
    SHIPWRECK = 46,
    TEAM_GLACIERS = 47,
    REAL_WORLD_SPAIN = 49,
    REAL_WORLD_ENGLAND = 50,
    REAL_WORLD_MIDEAST = 51,
    REAL_WORLD_TEXAS = 52,
    REAL_WORLD_ITALY = 53,
    REAL_WORLD_CARIBBEAN = 54,
    REAL_WORLD_FRANCE = 55,
    REAL_WORLD_JUTLAND = 56,
    REAL_WORLD_NIPPON = 57,
    REAL_WORLD_BYZANTIUM = 58,
    CUSTOM_MAP = 59,
    ACROPOLIS = 67,
    BUDAPEST = 68,
    CENOTES = 69,
    CITYOFLAKES = 70,
    GOLDENPIT = 71,
    HIDEOUT = 72,
    HILLFORT = 73,
    LOMBARDIA = 74,
    STEPPE = 75,
    VALLEY = 76,
    MEGARANDOM = 77,
    HAMBURGER = 78,
    CTR_RANDOM = 79,
    CTR_MONSOON = 80,
    CTR_PYRAMID_DESCENT = 81,
    CTR_SPIRAL = 82,
    KILIMANJARO = 83,
    MOUNTAIN_PASS = 84,
    NILE_DELTA = 85,
    SERENGETI = 86,
    SOCOTRA = 87,
    REAL_WORLD_AMAZON = 88,
    REAL_WORLD_CHINA = 89,
    REAL_WORLD_HORN_OF_AFRICA = 90,
    REAL_WORLD_INDIA = 91,
    REAL_WORLD_MADAGASCAR = 92,
    REAL_WORLD_WEST_AFRICA = 93,
    REAL_WORLD_BOHEMIA = 94,
    REAL_WORLD_EARTH = 95,
    SPECIAL_MAP_CANYONS = 96,
    SPECIAL_MAP_ARCHIPELAGO = 97,
    SPECIAL_MAP_ENEMY_ISLANDS = 98,
    SPECIAL_MAP_FAR_OUT = 99,
    SPECIAL_MAP_FRONT_LINE = 100,
    SPECIAL_MAP_INNER_CIRCLE = 101,
    SPECIAL_MAP_MOTHERLAND = 102,
    SPECIAL_MAP_OPEN_PLAINS = 103,
    SPECIAL_MAP_RING_OF_WATER = 104,
    SPECIAL_MAP_SNAKE_PIT = 105,
    SPECIAL_MAP_THE_EYE = 106,
    REAL_WORLD_AUSTRALIA = 107,
    REAL_WORLD_INDOCHINA = 108,
    REAL_WORLD_INDONESIA = 109,
    REAL_WORLD_MALACCA = 110,
    REAL_WORLD_PHILIPPINES = 111,
    BOG_ISLANDS = 112,
    MANGROVE_JUNGLE = 113,
    PACIFIC_ISLANDS = 114,
    SANDBANK = 115,
    WATER_NOMAD = 116,
    SPECIAL_MAP_JUNGLE_ISLANDS = 117,
    SPECIAL_MAP_HOLY_LINE = 118,
    SPECIAL_MAP_BORDER_STONES = 119,
    SPECIAL_MAP_YIN_YANG = 120,
    SPECIAL_MAP_JUNGLE_LANES = 121,
    ALPINE_LAKES = 122,
    BOGLAND = 123,
    MOUNTAIN_RIDGE = 124,
    RAVINES = 125,
    WOLF_HILL = 126,
    SPECIAL_MAP_SWIRLING_RIVER = 127,
    SPECIAL_MAP_TWIN_FORESTS = 128,
    SPECIAL_MAP_JOURNEY_SOUTH = 129,
    SPECIAL_MAP_SNAKE_FOREST = 130,
    SPECIAL_MAP_SPRAWLING_STREAMS = 131,
    REAL_WORLD_ANTARCTICA = 132,
    REAL_WORLD_ARAL_SEA = 133,
    REAL_WORLD_BLACK_SEA = 134,
    REAL_WORLD_CAUCASUS = 135,
    REAL_WORLD_SIBERIA = 136,
    CUSTOM_MAP_POOL = 137,
    GOLDEN_SWAMP = 139,
    FOUR_LAKES = 140,
    LAND_NOMAD = 141,
    BATTLE_ON_THE_ICE = 142,
    EL_DORADO = 143,
    FALL_OF_AXUM = 144,
    FALL_OF_ROME = 145,
    THE_MAJAPAHIT_EMPIRE = 146,
    AMAZON_TUNNEL = 147,
    COASTAL_FOREST = 148,
    AFRICAN_CLEARING = 149,
    ATACAMA = 150,
    SEIZE_THE_MOUNTAIN = 151,
    CRATER = 152,
    CROSSROADS = 153,
    MICHI = 154,
    TEAM_MOATS = 155,
    VOLCANIC_ISLAND = 156,
    ACCLIVITY = 157,
    ERUPTION = 158,
    FRIGID_LAKE = 159,
    GREENLAND = 160,
    LOWLAND = 161,
    MARKETPLACE = 162,
    MEADOW = 163,
    MOUNTAIN_RANGE = 164,
    NORTHERN_ISLES = 165,
    RING_FORTRESS = 166,
    RUNESTONES = 167,
    AFTERMATH = 168,
    ENCLOSED = 169,
    HABOOB = 170,
    KAWASAN = 171,
    LAND_MADNESS = 172,
    SACRED_SPRINGS = 173,
    WADE = 174,
    MORASS = 175,
    SHOALS = 176,
    CLIFFBOUND = 177,
    ISTHMUS = 178,
    DUNE_SPRINGS = 179,
    GOLDEN_STREAM = 180,
    MOUNTAIN_DUNES = 181,
    RIVER_DIVIDE = 182,
    SANDRIFT = 183,
    SHRUBLAND = 184,
    PASSAGE = 185,
    HOLLOW_WOODLANDS = 186,
    KARSTS = 187,
    GLADE = 188,
    FORTIFIED_CLEARING = 189,
    QP_ARABIA = 190,
    QP_FORTIFIED_CLEARING = 191,
    QP_GLADE = 192,
    QP_NOMAD = 193,
    QP_RUNESTONES = 194,
    QP_ARENA = 195,
    QP_BLACK_FOREST = 196,
    REAL_WORLD_MANCHURIA = 197,
    BORDER_DISPUTE = 198,
    GRAUPEL = 199,
    STRANDED = 200,
    SARDIS = 201,
    AQUARENA = 202,
    SPECIAL_MAP_FOREST_BREACH = 203,
    CHAOS_PIT = 204,
    MIRED = 205,
    MURKWOOD = 206,
    CROWNWOOD = 207,
    DOROTHEA_QUARRY = 208,
    GLACIS = 209,
    HENGEHOLD = 210,
    LOCH_NESS = 211,
    RAMPART = 212,
    STONEFRONT = 213,
    THAMES = 214,
    VULPINE = 215,
    ARABIAN_DESERT = 216
}

---@enum OptionsCivilization
OptionsCivilization = {
    GAIA = 0,
    BRITONS = 1,
    FRANKS = 2,
    GOTHS = 3,
    TEUTONS = 4,
    JAPANESE = 5,
    CHINESE = 6,
    BYZANTINES = 7,
    PERSIANS = 8,
    SARACENS = 9,
    TURKS = 10,
    VIKINGS = 11,
    MONGOLS = 12,
    CELTS = 13,
    SPANISH = 14,
    AZTECS = 15,
    MAYANS = 16,
    HUNS = 17,
    KOREANS = 18,
    ITALIANS = 19,
    HINDUSTANIS = 20,
    INCAS = 21,
    MAGYARS = 22,
    SLAVS = 23,
    PORTUGUESE = 24,
    ETHIOPIANS = 25,
    MALIANS = 26,
    BERBERS = 27,
    KHMER = 28,
    MALAY = 29,
    BURMESE = 30,
    VIETNAMESE = 31,
    BULGARIANS = 32,
    TATARS = 33,
    CUMANS = 34,
    LITHUANIANS = 35,
    BURGUNDIANS = 36,
    SICILIANS = 37,
    POLES = 38,
    BOHEMIANS = 39,
    DRAVIDIANS = 40,
    BENGALIS = 41,
    GURJARAS = 42,
    ROMANS = 43,
    ARMENIANS = 44,
    GEORGIANS = 45,
    ACHAEMENIDS = 46,
    ATHENIANS = 47,
    SPARTANS = 48,
    SHU = 49,
    WU = 50,
    WEI = 51,
    JURCHENS = 52,
    KHITANS = 53,
    MACEDONIANS = 54,
    THRACIANS = 55,
    PURU = 56,
    MUISCA = 57,
    MAPUCHE = 58,
    TUPI = 59,
    SAXONS = 60,
    VARANGIANS = 61,
    DANES = 62
}

---@enum ResearchState
ResearchState = {
    NOT_AVAILABLE = -1,
    LOCKED = 0,
    RESEARCHABLE = 1,
    RESEARCHING = 2,
    RESEARCHED = 3
}

---@enum ResourceType
ResourceType = {
    FOOD = 0,
    WOOD = 1,
    STONE = 2,
    GOLD = 3,
    POPULATION = 4,
    AMOUNT_FOOD = 0,
    AMOUNT_WOOD = 1,
    AMOUNT_STONE = 2,
    AMOUNT_GOLD = 3,
    AMOUNT_POPULATION_CAP = 4,
    AMOUNT_RELIGION = 5,
    AMOUNT_CURRENT_AGE = 6,
    AMOUNT_RELICS = 7,
    AMOUNT_TRADE_BONUS = 8,
    AMOUNT_TRADE_GOODS = 9,
    AMOUNT_TRADE_PRODUCTION = 10,
    AMOUNT_POPULATION = 11,
    AMOUNT_DECAY = 12,
    AMOUNT_DISCOVERY = 13,
    AMOUNT_RUINS = 14,
    AMOUNT_MEAT = 15,
    AMOUNT_BERRIES = 16,
    AMOUNT_FISH = 17,
    AMOUNT_CIV_VOICE_OVERRIDE = 18,
    AMOUNT_KILLS = 20,
    AMOUNT_RESEARCH_COUNT = 21,
    AMOUNT_EXPLORATION = 22,
    AMOUNT_CONVERT_PRIEST = 27,
    AMOUNT_CONVERT_BUILDING = 28,
    AMOUNT_BUILDING_LIMIT = 30,
    AMOUNT_FOOD_LIMIT = 31,
    AMOUNT_UNIT_LIMIT = 32,
    AMOUNT_MAINTENANCE = 33,
    AMOUNT_FAITH = 34,
    AMOUNT_FAITH_RECHARGE_RATE = 35,
    AMOUNT_FARM_FOOD = 36,
    AMOUNT_CIVILIAN_POPULATION = 37,
    AMOUNT_ALL_TECHS_ACHIEVED = 39,
    AMOUNT_MILITARY_POPULATION = 40,
    AMOUNT_CONVERSIONS = 41,
    AMOUNT_WONDER = 42,
    AMOUNT_RAZINGS = 43,
    AMOUNT_KILL_RATIO = 44,
    AMOUNT_PLAYER_KILLED = 45,
    AMOUNT_TRIBUTE_INEFFICIENCY = 46,
    AMOUNT_GOLD_BONUS = 47,
    AMOUNT_TOWN_CENTER_UNAVAILABLE = 48,
    AMOUNT_GOLD_COUNTER = 49,
    AMOUNT_WRITING = 50,
    AMOUNT_MONASTERIES = 52,
    AMOUNT_TRIBUTE = 53,
    AMOUNT_HOLD_RUINS = 54,
    AMOUNT_HOLD_RELICS = 55,
    AMOUNT_ORE = 56,
    AMOUNT_CAPTURED_UNIT = 57,
    AMOUNT_TRADE_GOOD_QUALITY = 59,
    AMOUNT_TRADE_MARKET_LEVEL = 60,
    AMOUNT_FORMATIONS = 61,
    AMOUNT_BUILDING_HOUSING_RATE = 62,
    AMOUNT_GATHER_TAX_RATE = 63,
    AMOUNT_GATHER_ACCUMULATOR = 64,
    AMOUNT_SALVAGE_DECAY_RATE = 65,
    AMOUNT_ALLOW_FORMATIONS = 66,
    AMOUNT_CAN_CONVERT = 67,
    AMOUNT_CONVERT_RESISTANCE = 77,
    AMOUNT_TRADE_VIG_RATE = 78,
    AMOUNT_STONE_BONUS = 79,
    AMOUNT_QUEUED_COUNT = 80,
    AMOUNT_TRAINING_COUNT = 81,
    AMOUNT_RAIDER = 82,
    AMOUNT_BOARDING_RECHARGE_RATE = 83,
    AMOUNT_STARTING_VILLAGERS = 84,
    AMOUNT_RESEARCH_COST_MOD = 85,
    AMOUNT_RESEARCH_TIME_MOD = 86,
    AMOUNT_CONVERT_BOATS = 87,
    AMOUNT_FISH_TRAP_FOOD = 88,
    AMOUNT_HEAL_RATE_MODIFIER = 89,
    AMOUNT_HEAL_RANGE = 90,
    AMOUNT_STARTING_FOOD = 91,
    AMOUNT_STARTING_WOOD = 92,
    AMOUNT_STARTING_STONE = 93,
    AMOUNT_STARTING_GOLD = 94,
    AMOUNT_RAIDER_ABILITY = 95,
    AMOUNT_BERSERKER_HEAL_TIMER = 96,
    AMOUNT_DOMINANT_SHEEP_CONTROL = 97,
    AMOUNT_OBJECT_COST_SUMMATION = 98,
    AMOUNT_RESEARCH_SUMMATION = 99,
    AMOUNT_RELIC_INCOME_SUMMATION = 100,
    AMOUNT_TRADE_INCOME_SUMMATION = 101,
    AMOUNT_CASTLE = 134,
    AMOUNT_VALUE_KILLED_BY_OTHERS = 152,
    AMOUNT_VALUE_RAZED_BY_OTHERS = 153,
    AMOUNT_KILLED_BY_OTHERS = 154,
    AMOUNT_RAZED_BY_OTHERS = 155,
    AMOUNT_VALUE_CURRENT_UNITS = 164,
    AMOUNT_VALUE_CURRENT_BUILDINGS = 165,
    AMOUNT_FOOD_TOTAL = 166,
    AMOUNT_WOOD_TOTAL = 167,
    AMOUNT_STONE_TOTAL = 168,
    AMOUNT_GOLD_TOTAL = 169,
    AMOUNT_TOTAL_VALUE_OF_KILLS = 170,
    AMOUNT_TOTAL_TRIBUTE_RECEIVED = 171,
    AMOUNT_TOTAL_VALUE_OF_RAZINGS = 172,
    AMOUNT_TOTAL_CASTLES_BUILT = 173,
    AMOUNT_TOTAL_WONDERS_BUILT = 174,
    AMOUNT_TRIBUTE_SCORE = 175,
    AMOUNT_CONVERT_MIN_ADJ = 176,
    AMOUNT_CONVERT_MAX_ADJ = 177,
    AMOUNT_CONVERT_RESIST_MIN_ADJ = 178,
    AMOUNT_CONVERT_RESIST_MAX_ADJ = 179,
    AMOUNT_CONVERT_BUILDING_MIN = 180,
    AMOUNT_CONVERT_BUILDING_MAX = 181,
    AMOUNT_CONVERT_BUILDING_CHANCE = 182,
    AMOUNT_SPIES = 183,
    AMOUNT_VALUE_WONDERS_CASTLES = 184,
    AMOUNT_FOOD_SCORE = 185,
    AMOUNT_WOOD_SCORE = 186,
    AMOUNT_STONE_SCORE = 187,
    AMOUNT_GOLD_SCORE = 188,
    AMOUNT_WOOD_BONUS = 189,
    AMOUNT_FOOD_BONUS = 190,
    AMOUNT_RELIC_RATE = 191,
    AMOUNT_HERESY = 192,
    AMOUNT_THEOCRACY = 193,
    AMOUNT_CRENELLATIONS = 194,
    AMOUNT_CONSTRUCTION_RATE_MOD = 195,
    AMOUNT_HUN_WONDER_BONUS = 196,
    AMOUNT_SPIES_DISCOUNT = 197,
    AMOUNT_HUN_RELIC_BONUS = 198,
    AMOUNT_FEITORIA_FOOD_PRODUCTIVITY = 205,
    AMOUNT_FEITORIA_WOOD_PRODUCTIVITY = 206,
    AMOUNT_FEITORIA_STONE_PRODUCTIVITY = 207,
    AMOUNT_FEITORIA_GOLD_PRODUCTIVITY = 208,
    AMOUNT_TEMPORARY_MAP_REVEAL = 209,
    AMOUNT_REVEAL_INITIAL_TYPE = 210,
    AMOUNT_ELEVATION_BONUS_HIGHER = 211,
    AMOUNT_ELEVATION_BONUS_LOWER = 212,
    AMOUNT_RAIDING_PRODUCTIVITY = 213,
    AMOUNT_MERCENARY_KIPCHAK_COUNT = 214,
    AMOUNT_MERCENARY_KIPCHAK_LIMIT = 215,
    AMOUNT_SHEPHERD_PRODUCTIVITY = 216,
    AMOUNT_SHARED_LINE_OF_SIGHT = 217,
    AMOUNT_FEUDAL_TOWN_CENTER_LIMIT = 218,
    AMOUNT_FISHING_PRODUCTIVITY = 219,
    AMOUNT_UNUSED_0 = 220,
    AMOUNT_MONUMENT_FOOD_TRICKLE = 221,
    AMOUNT_MONUMENT_WOOD_TRICKLE = 222,
    AMOUNT_MONUMENT_STONE_TRICKLE = 223,
    AMOUNT_MONUMENT_GOLD_TRICKLE = 224,
    AMOUNT_RELIC_FOOD_RATE = 225,
    AMOUNT_VILLAGERS_KILLED_BY_GAIA = 226,
    AMOUNT_VILLAGERS_KILLED_BY_ANIMAL = 227,
    AMOUNT_VILLAGERS_KILLED_BY_AI_PLAYER = 228,
    AMOUNT_VILLAGERS_KILLED_BY_HUMAN_PLAYER = 229,
    AMOUNT_FOOD_GENERATION = 230,
    AMOUNT_WOOD_GENERATION = 231,
    AMOUNT_STONE_GENERATION = 232,
    AMOUNT_GOLD_GENERATION = 233,
    AMOUNT_SPAWN_CAP = 234,
    AMOUNT_FLEMISH_MILITIA_POP = 235,
    AMOUNT_GOLD_FARMING_PRODUCTIVITY = 236,
    AMOUNT_FOLWARK_COLLECTION_AMOUNT = 237,
    AMOUNT_FOLWARK_COLLECTION_TYPE = 238,
    AMOUNT_BUILDING_ID = 239,
    AMOUNT_UNITS_CONVERTED = 240,
    AMOUNT_STONE_GOLD_MINING_PRODUCTIVITY = 241,
    AMOUNT_WORKSHOP_FOOD_TRICKLE = 242,
    AMOUNT_WORKSHOP_WOOD_TRICKLE = 243,
    AMOUNT_WORKSHOP_STONE_TRICKLE = 244,
    AMOUNT_WORKSHOP_GOLD_TRICKLE = 245,
    AMOUNT_UNITS_VALUE_TOTAL = 246,
    AMOUNT_BUILDINGS_VALUE_TOTAL = 247,
    AMOUNT_VILLAGERS_CREATED_TOTAL = 248,
    AMOUNT_VILLAGERS_IDLE_PERIODS_TOTAL = 249,
    AMOUNT_VILLAGERS_IDLE_SECONDS_TOTAL = 250,
    AMOUNT_TRADE_FOOD_PERCENT = 251,
    AMOUNT_TRADE_WOOD_PERCENT = 252,
    AMOUNT_TRADE_STONE_PERCENT = 253,
    AMOUNT_LIVESTOCK_FOOD_PRODUCTIVITY = 254,
    AMOUNT_SPEED_UP_BUILDING_TYPE = 255,
    AMOUNT_SPEED_UP_BUILDING_RANGE = 256,
    AMOUNT_SPEED_UP_PERCENTAGE = 257,
    AMOUNT_SPEED_UP_OBJECT_TYPE = 258,
    AMOUNT_SPEED_UP_EFFECT_TYPE = 259,
    AMOUNT_SPEED_UP_SECONDARY_EFFECT_TYPE = 260,
    AMOUNT_SPEED_UP_SECONDARY_PERCENTAGE = 261,
    AMOUNT_CIV_NAME_OVERRIDE = 262,
    AMOUNT_STARTING_SCOUT_ID = 263,
    AMOUNT_RELIC_WOOD_RATE = 264,
    AMOUNT_RELIC_STONE_RATE = 265,
    AMOUNT_CHOPPING_GOLD_PRODUCTIVITY = 266,
    AMOUNT_FORAGING_WOOD_PRODUCTIVITY = 267,
    AMOUNT_HUNTING_PRODUCTIVITY = 268,
    AMOUNT_TECHNOLOGY_REWARD_EFFECT = 269,
    AMOUNT_UNIT_REPAIR_COST = 270,
    AMOUNT_BUILDING_REPAIR_COST = 271,
    AMOUNT_ELEVATION_DAMAGE_HIGHER = 272,
    AMOUNT_ELEVATION_DAMAGE_LOWER = 273,
    AMOUNT_INFANTRY_KILL_REWARD = 274,
    AMOUNT_INFANTRY_FYRD_LEVEL = 275,
    AMOUNT_EXTRA_GOLD_PRODUCTIVITY = 276,
    AMOUNT_RED_CLIFF_TACTICS = 277,
    AMOUNT_RAZING_BOUNTY = 278,
    AMOUNT_MILITARY_CAN_CONVERT = 279,
    AMOUNT_MILITARY_CONVERSION_RANGE_ADJ = 280,
    AMOUNT_MILITARY_CONVERSION_CHANCE = 281,
    AMOUNT_MILITARY_CONVERSION_RECHARGE_RATE = 282,
    AMOUNT_SPAWN_STAY_INSIDE = 283,
    AMOUNT_CAVALRY_KILL_REWARD = 284,
    AMOUNT_TRIGGER_SHARED_VISIBILITY = 285,
    AMOUNT_TRIGGER_SHARED_EXPLORATION = 286,
    AMOUNT_RAZING_PILLAGE = 291,
    AMOUNT_VARANGIAN_GOLD = 297,
    AMOUNT_BUTCHER_GOLD_PRODUCTIVITY = 298,
    AMOUNT_EXTRA_FOOD_PRODUCTIVITY = 299,
    AMOUNT_GAIA_KILLS = 300,
    AMOUNT_PLAYER1_KILLS = 301,
    AMOUNT_PLAYER2_KILLS = 302,
    AMOUNT_PLAYER3_KILLS = 303,
    AMOUNT_PLAYER4_KILLS = 304,
    AMOUNT_PLAYER5_KILLS = 305,
    AMOUNT_PLAYER6_KILLS = 306,
    AMOUNT_PLAYER7_KILLS = 307,
    AMOUNT_PLAYER8_KILLS = 308,
    AMOUNT_KILLS_BY_GAIA = 325,
    AMOUNT_KILLS_BY_PLAYER1 = 326,
    AMOUNT_KILLS_BY_PLAYER2 = 327,
    AMOUNT_KILLS_BY_PLAYER3 = 328,
    AMOUNT_KILLS_BY_PLAYER4 = 329,
    AMOUNT_KILLS_BY_PLAYER5 = 330,
    AMOUNT_KILLS_BY_PLAYER6 = 331,
    AMOUNT_KILLS_BY_PLAYER7 = 332,
    AMOUNT_KILLS_BY_PLAYER8 = 333,
    AMOUNT_GAIA_RAZINGS = 350,
    AMOUNT_PLAYER1_RAZINGS = 351,
    AMOUNT_PLAYER2_RAZINGS = 352,
    AMOUNT_PLAYER3_RAZINGS = 353,
    AMOUNT_PLAYER4_RAZINGS = 354,
    AMOUNT_PLAYER5_RAZINGS = 355,
    AMOUNT_PLAYER6_RAZINGS = 356,
    AMOUNT_PLAYER7_RAZINGS = 357,
    AMOUNT_PLAYER8_RAZINGS = 358,
    AMOUNT_RAZINGS_BY_GAIA = 375,
    AMOUNT_RAZINGS_BY_PLAYER1 = 376,
    AMOUNT_RAZINGS_BY_PLAYER2 = 377,
    AMOUNT_RAZINGS_BY_PLAYER3 = 378,
    AMOUNT_RAZINGS_BY_PLAYER4 = 379,
    AMOUNT_RAZINGS_BY_PLAYER5 = 380,
    AMOUNT_RAZINGS_BY_PLAYER6 = 381,
    AMOUNT_RAZINGS_BY_PLAYER7 = 382,
    AMOUNT_RAZINGS_BY_PLAYER8 = 383,
    AMOUNT_GAIA_KILL_VALUE = 400,
    AMOUNT_PLAYER1_KILL_VALUE = 401,
    AMOUNT_PLAYER2_KILL_VALUE = 402,
    AMOUNT_PLAYER3_KILL_VALUE = 403,
    AMOUNT_PLAYER4_KILL_VALUE = 404,
    AMOUNT_PLAYER5_KILL_VALUE = 405,
    AMOUNT_PLAYER6_KILL_VALUE = 406,
    AMOUNT_PLAYER7_KILL_VALUE = 407,
    AMOUNT_PLAYER8_KILL_VALUE = 408,
    AMOUNT_GAIA_RAZING_VALUE = 425,
    AMOUNT_PLAYER1_RAZING_VALUE = 426,
    AMOUNT_PLAYER2_RAZING_VALUE = 427,
    AMOUNT_PLAYER3_RAZING_VALUE = 428,
    AMOUNT_PLAYER4_RAZING_VALUE = 429,
    AMOUNT_PLAYER5_RAZING_VALUE = 430,
    AMOUNT_PLAYER6_RAZING_VALUE = 431,
    AMOUNT_PLAYER7_RAZING_VALUE = 432,
    AMOUNT_PLAYER8_RAZING_VALUE = 433,
    AMOUNT_GAIA_TRIBUTE = 450,
    AMOUNT_PLAYER1_TRIBUTE = 451,
    AMOUNT_PLAYER2_TRIBUTE = 452,
    AMOUNT_PLAYER3_TRIBUTE = 453,
    AMOUNT_PLAYER4_TRIBUTE = 454,
    AMOUNT_PLAYER5_TRIBUTE = 455,
    AMOUNT_PLAYER6_TRIBUTE = 456,
    AMOUNT_PLAYER7_TRIBUTE = 457,
    AMOUNT_PLAYER8_TRIBUTE = 458,
    AMOUNT_TRIBUTE_FROM_GAIA = 475,
    AMOUNT_TRIBUTE_FROM_PLAYER1 = 476,
    AMOUNT_TRIBUTE_FROM_PLAYER2 = 477,
    AMOUNT_TRIBUTE_FROM_PLAYER3 = 478,
    AMOUNT_TRIBUTE_FROM_PLAYER4 = 479,
    AMOUNT_TRIBUTE_FROM_PLAYER5 = 480,
    AMOUNT_TRIBUTE_FROM_PLAYER6 = 481,
    AMOUNT_TRIBUTE_FROM_PLAYER7 = 482,
    AMOUNT_TRIBUTE_FROM_PLAYER8 = 483
}

---@enum PlayerAttribute
PlayerAttribute = {
    FOOD = 0,
    WOOD = 1,
    STONE = 2,
    GOLD = 3,
    POP_SPACE_LEFT = 4,
    POP_CURRENT = 11,
    AGE = 6
}

---@enum Age
Age = {
    DARK_AGE = 0,
    FEUDAL_AGE = 1,
    CASTLE_AGE = 2,
    IMPERIAL_AGE = 3
}

---@enum ObjectType
ObjectType = {
    RESOURCE_OR_EYE_CANDY = 10,
    ANIMATED_MAP_OBJECT = 20,
    DEAD_OR_FISH = 30,
    PROJECTILE = 60,
    NPC = 70,
    BUILDING = 80
}

---@enum ProjectileType
ProjectileType = {
    VOL = 54,
    SLINGER = 187,
    VOL_FIRE = 328,
    ARC = 363,
    CROSSBOWMAN = 364,
    CRS = 365,
    HCS = 366,
    SCORPION = 367,
    BOMBARD_CANNON = 368,
    MANGONEL_SECONDARY = 369,
    TREBUCHET = 371,
    GAL = 372,
    WAR_GALLEY = 373,
    CANNON_GALLEON = 374,
    COM_FIRE = 375,
    CRS_FIRE = 376,
    HCS_FIRE = 377,
    SCORPION_FIRE = 378,
    GUNPOWDER_PRIMARY = 380,
    ARC_FIRE = 466,
    MANGONEL_SECONDARY_FIRE = 468,
    TREBUCHET_FIRE = 469,
    GALLEY_FIRE = 470,
    WAR_GALLEY_FIRE = 471,
    HAR_FIRE = 475,
    HHA_FIRE = 476,
    HAR = 477,
    HHA = 478,
    WTN = 503,
    ARROW_GUARD_TOWER = 504,
    KEP = 505,
    BTW = 506,
    ACA = 507,
    DROMON = 508,
    VIL = 509,
    CKN = 510,
    LONGBOWMAN = 511,
    LBT = 512,
    MSU = 513,
    MPC = 514,
    TAX = 515,
    WTN_FIRE = 516,
    GTW_FIRE = 517,
    KEP_FIRE = 518,
    ACA_FIRE = 519,
    DROMON_FIRE = 520,
    VIL_FIRE = 521,
    CKN_FIRE = 522,
    LBM_FIRE = 523,
    LBT_FIRE = 524,
    MPC_FIRE = 525,
    MSU_FIRE = 526,
    BTW_FIRE = 537,
    SLINGER_FIRE = 538,
    SGY = 540,
    SGY_FIRE = 541,
    ONAGER = 551,
    ONAGER_FIRE = 552,
    HEAVY_SCORPION = 627,
    HEAVY_SCORPION_FIRE = 628,
    MANGONEL_PRIMARY = 656,
    GP1 = 657,
    MANGONEL_PRIMARY_FIRE = 658,
    FIRE_SHIP = 676,
    MLK = 736,
    CST = 746,
    CST_FIRE = 747,
    CGX = 767,
    KREPOST = 786,
    KREPOST_FIRE = 787,
    KNIFE = 1055,
    CVB = 1057,
    CVB_FIRE = 1058,
    LBOL = 1111,
    LBOL_FIRE = 1112,
    HEAVY_SCORPION_1113 = 1113,
    HEAVY_SCORPION_FIRE_1114 = 1114,
    HUSSITE_WAGON_SECONDARY = 1119,
    BALLISTA_ELEPHANT = 1167,
    BALLISTA_ELEPHANT_FIRE = 1168,
    ARAMBAI = 1169,
    ARAMBAI_FIRE = 1170,
    CHURCH = 1548,
    LASER = 1595,
    HUSSITE_WAGON = 1733,
    CHAKRAM = 1756,
    THRSD = 1779,
    THRSD_FIRE = 1780,
    ELEAR = 1781,
    ELEAR_FIRE = 1782,
    ELITE_CHAKRAM = 1783,
    ORGAN_GUN = 1789,
    DROMON_GREEK_FIRE = 1798,
    CITADELS = 1830,
    SVT = 1867,
    SVT_FIRE = 1868,
    LCHUAN_ROCKET = 1879,
    ROCKET_CART = 1906,
    GRENADIER = 1913,
    FIRE_LANCER = 1925,
    MOUNTED_TREBUCHET = 1926,
    MOUNTED_TREBUCHET_FIRE = 1927,
    CROSSBOWMAN_SECONDARY = 1930,
    ZHOU_YU = 1931,
    TRACTION = 1932,
    TRACTION_FIRE = 1933,
    TRACTION_SECONDARY = 1934,
    TRACTION_SECONDARY_FIRE = 1935,
    LCHUAN_CHARGE = 1936,
    LCHUAN_FIRE_CHARGE = 1937,
    LCHUAN = 1938,
    LCHUAN_FIRE = 1939,
    WAR_CHARIOT_BARRAGE = 1957,
    WAR_CHARIOT_FOCUS_FIRE = 1964,
    FIRE_ARCHER = 1971,
    FIRE_ARCHER_RED_CLIFFS = 1972,
    XIANBEI = 1982,
    XIANBEI_SECONDARY = 1983,
    LUBU = 2056,
    GSTRIKE = 2057,
    SUNQUAN = 2062,
    LEVIATHAN = 2226,
    GASTRAPHETES = 2307,
    POLYCRITUS = 2342,
    HELEPOLIS = 2445,
    BOLAS = 2572,
    ELITE_BOLAS = 2573,
    BOLAS_CHARGE = 2574,
    ELITE_BOLAS_CHARGE = 2575,
    BLACKWOOD_ARCHER = 2608,
    ELITE_BLACKWOOD_ARCHER = 2609,
    FIRE_SHIP_CHARGE = 2629,
    DOCK = 2631,
    DOCK_FIRE = 2632,
    HOOK = 2636
}

---@enum Terrain
Terrain = {
    UNKNOWN = -1,
    GRASS = 0,
    WATER = 1,
    WATER_BEACH = 2,
    DIRT_3 = 3,
    SHALLOWS = 4,
    LEAVES = 5,
    DIRT = 6,
    FARM = 7,
    FARM_DEAD = 8,
    GRASS_3 = 9,
    FOREST = 10,
    DIRT_2 = 11,
    GRASS_2 = 12,
    FOREST_PALM = 13,
    DESERT = 14,
    WATER_OLD = 15,
    GRASS_OLD = 16,
    FOREST_JUNGLE = 17,
    FOREST_BAMBOO = 18,
    FOREST_PINE = 19,
    FOREST_OAK = 20,
    FOREST_SNOW = 21,
    WATER_DEEP = 22,
    WATER_MEDIUM = 23,
    ROAD = 24,
    ROAD_BROKEN = 25,
    ICE = 26,
    FOUNDATION = 27,
    WATER_BRIDGE = 28,
    FARM_1 = 29,
    FARM_2 = 30,
    FARM_3 = 31,
    SNOW = 32,
    DIRT_SNOW = 33,
    GRASS_SNOW = 34,
    ICE_2 = 35,
    FOUNDATION_SNOW = 36,
    ICE_BEACH = 37,
    ROAD_SNOW = 38,
    ROAD_FUNGUS = 39,
    KOH = 40,
    SAVANNAH_DIRT = 41,
    DIRT_4 = 42,
    DESERT_CRACKED = 45,
    DESERT_QUICKSAND = 46,
    BLACK = 47,
    FOREST_DRAGON_TREE = 48,
    FOREST_BAOBAB = 49,
    FOREST_ACACIA = 50,
    BEACH_VEGETATION_WHITE = 51,
    BEACH_VEGETATION = 52,
    BEACH_WHITE = 53,
    SHALLOWS_MANGROVE = 54,
    FOREST_MANGROVE = 55,
    FOREST_RAINFOREST = 56,
    WATER_DEEP_OCEAN = 57,
    WATER_AZURE = 58,
    SHALLOWS_AZURE = 59,
    GRASS_JUNGLE = 60,
    FARM_RICE = 63,
    FARM_RICE_DEAD = 64,
    FARM_RICE_1 = 65,
    FARM_RICE_2 = 66,
    FARM_RICE_3 = 67,
    CORRUPTION = 69,
    GRAVEL = 70,
    UNDERBRUSH_LEAVES = 71,
    UNDERBRUSH_SNOW = 72,
    SNOW_LIGHT = 73,
    SNOW_STRONG = 74,
    ROAD_FUNGUS_DE = 75,
    DIRT_MUD = 76,
    UNDERBRUSH_JUNGLE = 77,
    ROAD_GRAVEL = 78,
    BEACH_NOT_NAVIGABLE = 79,
    BEACH_WET_SAND_NOT_NAVIGABLE = 80,
    BEACH_WET_GRAVEL_NOT_NAVIGABLE = 81,
    BEACH_WET_ROCK_NOT_NAVIGABLE = 82,
    GRASS_RAINFOREST = 83,
    FOREST_MEDITERRANEAN = 88,
    FOREST_BUSH = 89,
    FOREST_REEDS_SHALLOWS = 90,
    FOREST_REEDS_BEACH = 91,
    FOREST_REEDS = 92,
    WATER_GREEN = 95,
    WATER_BROWN = 96,
    GRASS_DRY = 100,
    SWAMP_BOGLAND = 101,
    GRAVEL_DESERT = 102,
    FOREST_AUTUMN = 104,
    FOREST_AUTUMN_SNOW = 105,
    FOREST_DEAD = 106,
    BEACH_WET = 107,
    BEACH_WET_GRAVEL = 108,
    BEACH_WET_ROCK = 109,
    FOREST_BIRCH = 110,
    SWAMP_SHALLOWS = 111,
    FOREST_PALM_GRASS = 112,
    FOREST_LUSH_BAMBOO = 113,
    WATER_YELLOW = 114,
    SHALLOWS_YELLOW = 115,
    WATER_YELLOW_DEEP = 116,
    PASTURE = 117,
    PASTURE_DEAD = 118,
    PASTURE_1 = 119,
    PASTURE_2 = 120,
    PASTURE_3 = 121,
    GRASS_FLOWERS_1 = 122,
    GRASS_FLOWERS_2 = 123,
    SNOW_SOFT = 124,
    SNOW_SOFT_LIGHT = 125,
    SNOW_SOFT_STRONG = 126,
    ICE_SOFT = 127,
    SOUTH_AMERICAN_FOREST = 128,
    BLACK_WALKABLE = 129,
    WEEDS_WATER = 130,
    SPRUCE_FOREST = 131,
    SPRUCE_SNOW_FOREST = 132,
    GREEN_OAK_FOREST = 133
}

---@enum TileVisibility
TileVisibility = {
    UNEXPLORED = 0,
    VISIBLE = 15,
    EXPLORED = 128
}

---@enum PlacementResult
PlacementResult = {
    CAN_PLACE = 0,
    TERRAIN_EDGE = 1,
    TERRAIN = 2,
    SLOPE = 3,
    UNEXPLORED = 5,
    BLOCKED = 6,
    OUTSIDE_MAP = 7,
    MAP_BOUNDARY = 11
}

---@enum ObjectAttribute
ObjectAttribute = {
    HITPOINTS = 0,
    LINE_OF_SIGHT = 1,
    OBJECT_MAX = 2,
    RADIUS_X = 3,
    RADIUS_Y = 4,
    SPEED = 5,
    TURN_SPEED = 6,
    ARMOR = 8,
    WEAPON = 9,
    SPEED_OF_ATTACK = 10,
    HIT_CHANCE = 11,
    WEAPON_RANGE = 12,
    WORK_RATE = 13,
    CARRY_CAPACITY = 14,
    BASE_ARMOR = 15,
    MISSILE_ID = 16,
    BUILDING_FACET = 17,
    DEFENSIVE_TERRAIN = 18,
    TARGETING_TYPE = 19,
    MINIMUM_WEAPON_RANGE = 20,
    ATTRIBUTE_AMOUNT_HELD = 21,
    AREA_EFFECT = 22,
    SEARCH_RADIUS = 23,
    HIDDEN_DAMAGE_RESIST = 24,
    ICON_ID = 25,
    FIRE_MISSILE_AT_FRAME = 41,
    AREA_EFFECT_LEVEL = 44,
    BLAST_DEFENSE_LEVEL = 45,
    SHOWN_ATTACK = 46,
    SHOWN_RANGE = 47,
    SHOWN_MELEE_ARMOR = 48,
    NAME_ID = 50,
    DESCRIPTION_ID = 51,
    TERRAIN_RESTRICTION = 53,
    DEATH_SPAWN_OBJECT = 57,
    HOTKEY_ID = 58,
    RESOURCE_COST = 100,
    CREATION_TIME = 101,
    GARRISON_ARROWS = 102,
    FOOD_COST = 103,
    WOOD_COST = 104,
    GOLD_COST = 105,
    STONE_COST = 106,
    MAX_DUP_MISSILES = 107,
    GARRISON_HEAL_RATE = 108,
    REGENERATION_RATE = 109
}

---@enum UnitCombatStance
UnitCombatStance = {
    AGGRESSIVE = 0,
    DEFENSIVE = 1,
    NO_ATTACK = 2,
    STAND_GROUND = 3
}

---@enum Formation
Formation = {
    LINE = 2,
    BOX = 4,
    STAGGERED = 7,
    FLANK = 8
}

---@enum Fact
Fact = {
    GAME_TIME = 0,
    POPULATION_CAP = 1,
    POPULATION_HEADROOM = 2,
    HOUSING_HEADROOM = 3,
    IDLE_FARM_COUNT = 4,
    FOOD_AMOUNT = 5,
    WOOD_AMOUNT = 6,
    STONE_AMOUNT = 7,
    GOLD_AMOUNT = 8,
    ESCROW_AMOUNT = 9,
    COMMODITY_BUYING_PRICE = 10,
    COMMODITY_SELLING_PRICE = 11,
    DROPSITE_MIN_DISTANCE = 12,
    SOLDIER_COUNT = 13,
    ATTACK_SOLDIER_COUNT = 14,
    DEFEND_SOLDIER_COUNT = 15,
    WARBOAT_COUNT = 16,
    ATTACK_WARBOAT_COUNT = 17,
    DEFEND_WARBOAT_COUNT = 18,
    CURRENT_AGE = 19,
    CURRENT_SCORE = 20,
    CIVILIZATION = 21,
    PLAYER_NUMBER = 22,
    PLAYER_IN_GAME = 23,
    UNIT_COUNT = 24,
    UNIT_TYPE_COUNT = 25,
    UNIT_TYPE_COUNT_TOTAL = 26,
    BUILDING_COUNT = 27,
    BUILDING_TYPE_COUNT = 28,
    BUILDING_TYPE_COUNT_TOTAL = 29,
    POPULATION = 30,
    MILITARY_POPULATION = 31,
    CIVILIAN_POPULATION = 32,
    RANDOM_NUMBER = 33,
    RESOURCE_AMOUNT = 34,
    PLAYER_DISTANCE = 35,
    ALLIED_GOAL = 36,
    ALLIED_SN = 37,
    RESOURCE_PERCENT = 38,
    ENEMY_BUILDINGS_IN_TOWN = 39,
    ENEMY_UNITS_IN_TOWN = 40,
    ENEMY_VILLAGERS_IN_TOWN = 41,
    PLAYERS_IN_GAME = 42,
    DEFENDER_COUNT = 43,
    BUILDING_TYPE_IN_TOWN = 44,
    UNIT_TYPE_IN_TOWN = 45,
    VILLAGER_TYPE_IN_TOWN = 46,
    GAIA_TYPE_COUNT = 47,
    GAIA_TYPE_COUNT_TOTAL = 48,
    CC_GAIA_TYPE_COUNT = 49,
    CURRENT_AGE_TIME = 50,
    TIMER_STATUS = 51,
    PLAYERS_TRIBUTE = 52,
    PLAYERS_TRIBUTE_MEMORY = 53,
    TREATY_TIME = 54,
    BATTLE_ROYALE_TIME = 55,
    IDLE_PASTURE_COUNT = 56
}

---@enum ObjectData
ObjectData = {
    INDEX = -1,
    ID = 0,
    TYPE = 1,
    CLASS = 2,
    CATEGORY = 3,
    CMDID = 4,
    ACTION = 5,
    ORDER = 6,
    TARGET = 7,
    POINT_X = 8,
    POINT_Y = 9,
    HITPOINTS = 10,
    MAXHP = 11,
    RANGE = 12,
    SPEED = 13,
    DROPSITE = 14,
    RESOURCE = 15,
    CARRY = 16,
    GARRISONED = 17,
    GARRISON_COUNT = 18,
    STATUS = 19,
    PLAYER = 20,
    ATTACK_STANCE = 21,
    ACTION_TIME = 22,
    TARGET_ID = 23,
    FORMATION_ID = 24,
    PATROLLING = 25,
    STRIKE_ARMOR = 26,
    PIERCE_ARMOR = 27,
    BASE_ATTACK = 28,
    LOCKED = 29,
    GARRISON_ID = 30,
    TRAIN_COUNT = 31,
    TASKS_COUNT = 32,
    ATTACKER_COUNT = 33,
    ATTACKER_ID = 34,
    UNDER_ATTACK = 35,
    ATTACK_TIMER = 36,
    POINT_Z = 37,
    PRECISE_X = 38,
    PRECISE_Y = 39,
    PRECISE_Z = 40,
    RESEARCHING = 41,
    TILE_POSITION = 42,
    TILE_INVERSE = 43,
    DISTANCE = 44,
    PRECISE_DISTANCE = 45,
    FULL_DISTANCE = 46,
    MAP_ZONE_ID = 47,
    ON_MAINLAND = 48,
    IDLING = 49,
    MOVE_X = 50,
    MOVE_Y = 51,
    PRECISE_MOVE_X = 52,
    PRECISE_MOVE_Y = 53,
    RELOAD_TIME = 54,
    NEXT_ATTACK = 55,
    TRAIN_SITE = 56,
    TRAIN_TIME = 57,
    BLAST_RADIUS = 58,
    BLAST_LEVEL = 59,
    PROGRESS_TYPE = 60,
    PROGRESS_VALUE = 61,
    MIN_RANGE = 62,
    TARGET_TIME = 63,
    HERESY = 64,
    FAITH = 65,
    REDEMPTION = 66,
    ATONEMENT = 67,
    THEOCRACY = 68,
    SPIES = 69,
    BALLISTICS = 70,
    GATHER_TYPE = 71,
    LANGUAGE_ID = 72,
    GROUP_FLAG = 73,
    HERO_FLAGS = 74,
    HERO = 75,
    AUTO_HEAL = 76,
    NO_CONVERT = 77,
    FRAME_DELAY = 78,
    ATTACK_COUNT = 79,
    TO_PRECISE = 80,
    BASE_TYPE = 81,
    UPGRADE_TYPE = 82,
    OWNERSHIP = 83,
    CAPTURE_FLAG = 84,
    CHARGE_ATTACK_TYPE = 85,
    CHARGE_ATTACK_MAX = 86,
    CHARGE_ATTACK_AMOUNT = 87,
    CHARGE_ATTACK_REGENERATION_RATE = 88,
    CHARGE_ATTACK_EVENT_TYPE = 89,
    ATTACK_DELAY = 90
}

---@enum UnitClass
UnitClass = {
    ALL_UNITS = -1,
    ARCHERY = 900,
    MONUMENT = 901,
    TRADE_COG = 902,
    BUILDING = 903,
    VILLAGER = 904,
    OCEAN_FISH = 905,
    INFANTRY = 906,
    FORAGE = 907,
    STONE_MINE = 908,
    PREY_ANIMAL = 909,
    PREDATOR_ANIMAL = 910,
    MISCELLANEOUS = 911,
    CAVALRY = 912,
    SIEGE_WEAPON = 913,
    TERRAIN = 914,
    TREE = 915,
    TREE_STUMP = 916,
    HEALER = 917,
    MONASTERY = 918,
    TRADE_CART = 919,
    TRANSPORT_SHIP = 920,
    FISHING_SHIP = 921,
    WARSHIP = 922,
    CAVALRY_CANNON = 923,
    WAR_ELEPHANT = 924,
    HERO = 925,
    ELEPHANT_ARCHER = 926,
    WALL = 927,
    PHALANX = 928,
    DOMESTIC_ANIMAL = 929,
    FLAG = 930,
    DEEPSEA_FISH = 931,
    GOLD_MINE = 932,
    SHORE_FISH = 933,
    CLIFF = 934,
    PETARD = 935,
    CAVALRY_ARCHER = 936,
    DOPPELGANGER = 937,
    BIRD = 938,
    GATE = 939,
    SALVAGE_PILE = 940,
    RESOURCE_PILE = 941,
    RELIC = 942,
    MONK_WITH_RELIC = 943,
    ARCHERY_CANNON = 944,
    TWO_HANDED_SWORDSMAN = 945,
    PIKEMAN = 946,
    SCOUT_CAVALRY = 947,
    ORE_MINE = 948,
    FARM = 949,
    SPEARMAN = 950,
    PACKED_TREBUCHET = 951,
    TOWER = 952,
    BOARDING_SHIP = 953,
    UNPACKED_TREBUCHET = 954,
    SCORPION = 955,
    RAIDER = 956,
    CAVALRY_RAIDER = 957,
    LIVESTOCK = 958,
    KING = 959,
    MISC_BUILDING = 960,
    CONTROLLED_ANIMAL = 961,
    GOLD_FISH = 963,
    LAND_MINE = 964,
    GOLD_HUNTABLE = 965
}

---@enum UnitObjectType
---Common unit/building IDs. See https://airef.github.io/tables/objects.html for full list.
UnitObjectType = {
    -- Villagers
    VILLAGER_MALE = 83,
    VILLAGER_FEMALE = 293,
    -- Town Centers
    TOWN_CENTER_DARK_AGE = 109,
    TOWN_CENTER_FEUDAL_AGE = 71,
    TOWN_CENTER_CASTLE_AGE = 141,
    TOWN_CENTER_IMPERIAL_AGE = 142,
    TOWN_CENTER_FOUNDATION = 621,
    -- Military
    MILITIA = 74,
    MAN_AT_ARMS = 75,
    LONG_SWORDSMAN = 77,
    TWO_HANDED_SWORDSMAN = 473,
    CHAMPION = 567,
    SPEARMAN = 93,
    PIKEMAN = 358,
    HALBERDIER = 359,
    ARCHER = 4,
    CROSSBOWMAN = 24,
    ARBALEST = 492,
    SKIRMISHER = 7,
    ELITE_SKIRMISHER = 6,
    CAVALRY_ARCHER = 39,
    HEAVY_CAVALRY_ARCHER = 474,
    SCOUT_CAVALRY = 448,
    LIGHT_CAVALRY = 546,
    KNIGHT = 38,
    CAVALIER = 283,
    PALADIN = 569,
    -- Buildings
    HOUSE_DARK_AGE = 70,
    HOUSE_FEUDAL_AGE = 463,
    MILL_DARK_AGE = 68,
    MILL_FEUDAL_AGE = 129,
    MINING_CAMP_DARK_AGE = 584,
    LUMBER_CAMP_DARK_AGE = 562,
    FARM = 50,
    BARRACKS_DARK_AGE = 12,
    ARCHERY_RANGE_FEUDAL_AGE = 87,
    STABLE_FEUDAL_AGE = 101,
    SIEGE_WORKSHOP = 49,
    BLACKSMITH_FEUDAL_AGE = 103,
    MARKET_FEUDAL_AGE = 84,
    DOCK_DARK_AGE = 45,
    MONASTERY_CASTLE_AGE_BASE = 104,
    UNIVERSITY_CASTLE_AGE = 209,
    CASTLE = 82,
    WONDER = 276,
    -- Resources
    GOLD_MINE = 66,
    STONE_MINE = 102,
    FOREST_TREE = 411,
    RELIC = 285,
    -- Animals
    SHEEP = 594,
    DEER = 65,
    WILD_BOAR = 48,
    WOLF = 126
}

---@enum Technology
---Common tech IDs. See https://airef.github.io/tables/techs.html for full list.
Technology = {
    -- Barracks
    MAN_AT_ARMS = 222,
    LONG_SWORDSMAN = 207,
    PIKEMAN = 197,
    TWO_HANDED_SWORDSMAN = 217,
    CHAMPION = 264,
    HALBERDIER = 429,
    SUPPLIES = 716,
    SQUIRES = 215,
    ARSON = 602,
    -- Archery Range
    CROSSBOWMAN = 100,
    ARBALEST = 237,
    ELITE_SKIRMISHER = 98,
    IMPERIAL_SKIRMISHER = 655,
    THUMB_RING = 437,
    -- Blacksmith
    FORGING = 67,
    IRON_CASTING = 68,
    BLAST_FURNACE = 75,
    SCALE_MAIL_ARMOR = 74,
    CHAIN_MAIL_ARMOR = 76,
    PLATE_MAIL_ARMOR = 77,
    FLETCHING = 199,
    BODKIN_ARROW = 200,
    BRACER = 201,
    -- Stable
    BLOODLINES = 435,
    HUSBANDRY = 39,
    -- Economy
    LOOM = 22,
    WHEELBARROW = 213,
    HAND_CART = 249,
    GOLD_MINING = 55,
    STONE_MINING = 278,
    GOLD_SHAFT_MINING = 182,
    STONE_SHAFT_MINING = 279,
    -- Age upgrades
    FEUDAL_AGE = 101,
    CASTLE_AGE = 102,
    IMPERIAL_AGE = 103
}

---@enum Key
---Virtual key codes for keybinds and IsKeyPressed. Input.CaptureKey accepts keyboard keys only.
Key = {
    None = 0,
    LButton = 0x01,
    RButton = 0x02,
    MButton = 0x04,
    Backspace = 0x08,
    Tab = 0x09,
    Enter = 0x0D,
    Shift = 0x10,
    Ctrl = 0x11,
    Alt = 0x12,
    Pause = 0x13,
    CapsLock = 0x14,
    Escape = 0x1B,
    Space = 0x20,
    PageUp = 0x21,
    PageDown = 0x22,
    End = 0x23,
    Home = 0x24,
    Left = 0x25,
    Up = 0x26,
    Right = 0x27,
    Down = 0x28,
    Insert = 0x2D,
    Delete = 0x2E,
    Num0 = 0x30,
    Num1 = 0x31,
    Num2 = 0x32,
    Num3 = 0x33,
    Num4 = 0x34,
    Num5 = 0x35,
    Num6 = 0x36,
    Num7 = 0x37,
    Num8 = 0x38,
    Num9 = 0x39,
    A = 0x41,
    B = 0x42,
    C = 0x43,
    D = 0x44,
    E = 0x45,
    F = 0x46,
    G = 0x47,
    H = 0x48,
    I = 0x49,
    J = 0x4A,
    K = 0x4B,
    L = 0x4C,
    M = 0x4D,
    N = 0x4E,
    O = 0x4F,
    P = 0x50,
    Q = 0x51,
    R = 0x52,
    S = 0x53,
    T = 0x54,
    U = 0x55,
    V = 0x56,
    W = 0x57,
    X = 0x58,
    Y = 0x59,
    Z = 0x5A,
    Numpad0 = 0x60,
    Numpad1 = 0x61,
    Numpad2 = 0x62,
    Numpad3 = 0x63,
    Numpad4 = 0x64,
    Numpad5 = 0x65,
    Numpad6 = 0x66,
    Numpad7 = 0x67,
    Numpad8 = 0x68,
    Numpad9 = 0x69,
    Multiply = 0x6A,
    Add = 0x6B,
    Separator = 0x6C,
    Subtract = 0x6D,
    Decimal = 0x6E,
    Divide = 0x6F,
    F1 = 0x70,
    F2 = 0x71,
    F3 = 0x72,
    F4 = 0x73,
    F5 = 0x74,
    F6 = 0x75,
    F7 = 0x76,
    F8 = 0x77,
    F9 = 0x78,
    F10 = 0x79,
    F11 = 0x7A,
    F12 = 0x7B
}

-- =============================================================================
-- STRATEGIC COMPONENTS
-- =============================================================================

---@class ResourceTracker
---Tracks trees, gold, stone, farms, etc.
---@field new fun(...): ResourceTracker
ResourceTracker = {}

---@return ResourceTracker
function ResourceTracker.new(...) end

---Refresh tracked resource sets so repopulated resources can be discovered again.
function ResourceTracker:Update() end

---@param position Vector3
---@param radius number
---@return Object[]
function ResourceTracker:GetConvertibleLivestock(position, radius) end

---@return Object[]
function ResourceTracker:GetOwnedLivestock() end

---@param position Vector3
---@param radius number
---Returns tracked dead livestock within range, even though most object queries filter to alive objects.
---@return Object[]
function ResourceTracker:GetDeadLivestock(position, radius) end

---@return Object[]
function ResourceTracker:GetTrees() end

---@return Object[]
function ResourceTracker:GetGold() end

---@return Object[]
function ResourceTracker:GetStone() end

---@return Object[]
function ResourceTracker:GetForage() end

---@return Object[]
function ResourceTracker:GetFarms() end

---@class VillagerOccupation
---Manages villager assignments.
---@field new fun(...): VillagerOccupation
VillagerOccupation = {}

---@param resourceTracker ResourceTracker
---@return VillagerOccupation
function VillagerOccupation.new(...) end


function VillagerOccupation:Update() end

---@param profession? VillagerProfession
---@return integer
function VillagerOccupation:GetVillagerCount(profession) end

---@return integer
function VillagerOccupation:GetIdleVillagerCount() end

---@return Object[]
function VillagerOccupation:GetAllVillagers() end

---@return Object[]
function VillagerOccupation:GetIdleVillagers() end

---@param amount integer
---@param position Vector3
---@param urgency UrgencyLevel
---@return Object[]
function VillagerOccupation:RequestVillagers(amount, position, urgency) end

function VillagerOccupation:RebalanceVillagers() end

---@param wood integer
---@param food integer
---@param gold integer
---@param stone integer
function VillagerOccupation:SetPriorities(wood, food, gold, stone) end

---@param profession VillagerProfession
---@return integer
function VillagerOccupation:GetPriorityPercentage(profession) end

function VillagerOccupation:ResetPriorities() end

---@param profession VillagerProfession
---@param percentage number
function VillagerOccupation:SetPriorityPercentage(profession, percentage) end

---Limit how many villagers can be assigned to livestock harvesting at once.
---@param limit integer
function VillagerOccupation:SetLivestockVillagerLimit(limit) end

---Limit how many villagers can be assigned to forage at once.
---@param limit integer
function VillagerOccupation:SetForageVillagerLimit(limit) end

---Set the maximum town-center distance for farm assignment logic.
---@param distance number
function VillagerOccupation:SetFarmMaxTownCenterDistance(distance) end

---Set the maximum mill distance for farm assignment logic.
---@param distance number
function VillagerOccupation:SetFarmMaxMillDistance(distance) end

---Set the building search range for a profession. Default range is `6`.
---@param profession VillagerProfession
---@param range number
function VillagerOccupation:SetProfessionBuildingRange(profession, range) end

---@param villagers integer[]|Object[]
function VillagerOccupation:AssignVillagers(villagers) end

---@param villager Object
function VillagerOccupation:AssignVillager(villager) end

---@class ConstructionPlacement
---Building placement.
---@field new fun(...): ConstructionPlacement
ConstructionPlacement = {}

---@param villagerOccupation VillagerOccupation
---@return ConstructionPlacement
function ConstructionPlacement.new(...) end


function ConstructionPlacement:Update() end

---@param padding integer
function ConstructionPlacement:SetTownCenterPadding(padding) end

---Build a structure with a specific builder, deriving placement size from the structure type.
---@overload fun(self: ConstructionPlacement, structureType: UnitObjectType, builderUnitId: integer, targetPos: Vector3, direction: PlacementDirection, padding?: integer): boolean
---@overload fun(self: ConstructionPlacement, structureType: UnitObjectType, builderUnitId: integer, targetPos: Vector3, directionPos: Vector3, padding?: integer, bypassTownCenterPadding?: boolean): boolean
---@overload fun(self: ConstructionPlacement, structureType: UnitObjectType, builderUnitId: integer, targetPos: Vector3, directionPos: Vector3, padding?: integer): boolean
---@overload fun(self: ConstructionPlacement, structureType: UnitObjectType, targetPos: Vector3, direction: PlacementDirection, padding?: integer): boolean
---@overload fun(self: ConstructionPlacement, structureType: UnitObjectType, targetPos: Vector3, direction: PlacementDirection, padding?: integer, bypassTownCenterPadding?: boolean): boolean
---@overload fun(self: ConstructionPlacement, structureType: UnitObjectType, targetPos: Vector3, directionPos: Vector3, padding?: integer): boolean
---@overload fun(self: ConstructionPlacement, structureType: UnitObjectType, targetPos: Vector3, directionPos: Vector3, padding?: integer, bypassTownCenterPadding?: boolean): boolean
---@param structureType UnitObjectType
---@param builderUnitId integer
---@param targetPos Vector3
---@param direction PlacementDirection|Vector3
---@param padding? integer
---@param bypassTownCenterPadding? boolean
---@return boolean
function ConstructionPlacement:BuildStructure(structureType, builderUnitId, targetPos, direction, padding, bypassTownCenterPadding) end

---Build a structure relative to the town center, auto-selecting a builder villager.
---@overload fun(self: ConstructionPlacement, structureType: UnitObjectType, targetPos: Vector3, padding?: integer): boolean
---@overload fun(self: ConstructionPlacement, structureType: UnitObjectType, targetPos: Vector3, padding?: integer, bypassTownCenterPadding?: boolean): boolean
---@overload fun(self: ConstructionPlacement, structureType: UnitObjectType, padding?: integer): boolean
---@overload fun(self: ConstructionPlacement, structureType: UnitObjectType, padding?: integer, bypassTownCenterPadding?: boolean): boolean
---@param structureType UnitObjectType
---@param targetPos Vector3
---@param padding? integer
---@param bypassTownCenterPadding? boolean
---@return boolean
function ConstructionPlacement:BuildStructureAtTown(structureType, targetPos, padding, bypassTownCenterPadding) end

---@param structureType UnitObjectType
---@param targetPos Vector3
---@param direction PlacementDirection
---@param padding integer
---@param bypassTownCenterPadding? boolean
---@return Vector3
function ConstructionPlacement:FindBestPosition(structureType, targetPos, direction, padding, bypassTownCenterPadding) end

---@return MapTile|nil
function ConstructionPlacement:GetValidFarmPlacementTile() end

---@param structureType UnitObjectType
---@param targetPosition Vector3
---@param priority? BuildingRequestPriority
---@param padding? integer
---@param bypassTownCenterPadding? boolean
---@param builderUnitId? integer
---@param requireScouting? boolean
function ConstructionPlacement:QueueBuildingRequest(structureType, targetPosition, priority, padding, bypassTownCenterPadding, builderUnitId, requireScouting) end

---@param structureType UnitObjectType
---@param priority? BuildingRequestPriority
---@param padding? integer
---@param bypassTownCenterPadding? boolean
---@param builderUnitId? integer
---@param requireScouting? boolean
function ConstructionPlacement:QueueBuildingRequestAtTown(structureType, priority, padding, bypassTownCenterPadding, builderUnitId, requireScouting) end

function ConstructionPlacement:ProcessBuildingRequests() end

---@param structureType UnitObjectType
---@return boolean
function ConstructionPlacement:IsStructureTypeQueued(structureType) end

---@param unitId integer
---@return boolean
function ConstructionPlacement:IsUnitAssignedToBuilding(unitId) end

---@enum UrgencyLevel
UrgencyLevel = {
    LOW = 0,
    MEDIUM = 1,
    HIGH = 2
}

---@enum VillagerProfession
VillagerProfession = {
    WOOD = 0,
    FOOD = 1,
    STONE = 2,
    GOLD = 3
}

---@enum PlacementDirection
PlacementDirection = {
    Center = 0,
    North = 1,
    NorthEast = 2,
    East = 3,
    SouthEast = 4,
    South = 5,
    SouthWest = 6,
    West = 7,
    NorthWest = 8
}

---@enum BuildingRequestPriority
BuildingRequestPriority = {
    LOW = 0,
    MEDIUM = 1,
    HIGH = 2,
    CRITICAL = 3
}

-- =============================================================================
-- RANDOM MAP CONTROL
-- =============================================================================

---An immutable copy of one entry of the game's random-map catalog.
---@class AIScript
---@field Name string name to pass to GameOptions:SetPlayerAI
---@field Source string "builtin", "install" or "custom"
AIScript = {}

---@class RandomMapSource
---@field DisplayName string
---@field NativeMapId integer
---@field SourceKind string
---@field ModIdentity string|nil
---@field ResolvedPath string|nil
---@field SourceIdentity string stable catalog identity
---@field AuthoredSourceSha256 string|nil set only when CONTROL could hash the authored source
---@field CatalogGeneration integer
RandomMapSource = {}

---@return string
function RandomMapSource:GetDisplayName() end
---@return integer
function RandomMapSource:GetNativeMapId() end
---@return string
function RandomMapSource:GetSourceKind() end
---@return string|nil
function RandomMapSource:GetModIdentity() end
---@return string|nil
function RandomMapSource:GetResolvedPath() end
---@return string
function RandomMapSource:GetSourceIdentity() end
---@return string|nil
function RandomMapSource:GetAuthoredSourceSha256() end
---@return integer
function RandomMapSource:GetCatalogGeneration() end

---API version 1 and capability flags: apiVersion, capabilityRevision, freshStart,
---requestedSeed, effectiveSeed, sourceCatalog, refresh, selection, effectiveSource,
---managedLocalMod, directPath, inlineSource.
---@return table
function GetRandomMapControlCapabilities() end

---Lifecycle state, capability revision, requested and effective seed and source,
---and the current catalog generation.
---@return table
function GetRandomMapStartStatus() end

---Refreshes the game's random-map catalog; returns the new catalog generation, or nil.
---@return integer|nil
function RefreshRandomMapSources() end

---@return RandomMapSource[]
function GetAvailableRandomMapSources() end

---Seed of the running random-map world, or nil until it exists.
---@return integer|nil
function GetEffectiveRandomMapSeed() end

---Source of the running random-map world, or nil until it exists.
---@return RandomMapSource|nil
function GetEffectiveRandomMapSource() end
