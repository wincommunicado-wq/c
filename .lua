local saveSystemFile = "SaveSystem.json"
local customSettingsFile = "CustomSettingsFile.json"
local httpService = game:GetService("HttpService")
SaveUserWantsSettingsEnabled = function()
   local settingsEnabled = {
      UserWantsSettingsEnabled = getgenv().UserWantsSettingsEnabled or false
   }
   writefile(saveSystemFile, httpService:JSONEncode(settingsEnabled))
end
LoadUserWantsSettingsEnabled = function()
   if isfile(saveSystemFile) then
      local fileContent = readfile(saveSystemFile)
      if fileContent and #fileContent > 0 then
         local success, decodedData = pcall(function()
            return httpService:JSONDecode(fileContent)
         end)
         if success and decodedData then
            getgenv().UserWantsSettingsEnabled = decodedData.UserWantsSettingsEnabled or false
         else
            warn("SaveSystem.json invalid or corrupted, resetting UserWantsSettingsEnabled to false.")
            getgenv().UserWantsSettingsEnabled = false
            SaveUserWantsSettingsEnabled()
         end
      else
         warn("SaveSystem.json empty or missing, setting UserWantsSettingsEnabled to false.")
         getgenv().UserWantsSettingsEnabled = false
         SaveUserWantsSettingsEnabled()
      end
   else
      getgenv().UserWantsSettingsEnabled = false
      SaveUserWantsSettingsEnabled()
   end
end
LoadUserWantsSettingsEnabled()
getgenv().Settings = {
   UnitCFrames = {},
   SelectedUnitIndex = nil,
   SelectedMap = "",
   SelectedDifficulty = "",
   SelectedUnit = "",
   AutoSkipWave = false,
   PriorityUnitIndex = nil,
   PriorityUnit = "",
   StartFarm = false,
   SkipWaves = {},
   InOrderPositions = {},
   UpgradeTowers = {},
   PriorityUpgradeTowers = {},
   UpgradeLine = nil,
   AutoUpgrade = false
}
getgenv().DefaultSettingsFile = "Settings.json"
getgenv().CurrentSettingsFile = getgenv().DefaultSettingsFile
SaveCustomSettingsFileName = function()
   local currentFile = {
      CurrentSettingsFile = getgenv().CurrentSettingsFile or getgenv().DefaultSettingsFile
   }
   writefile(customSettingsFile, httpService:JSONEncode(currentFile))
end
LoadCustomSettingsFileName = function()
   if isfile(customSettingsFile) then
      local fileContent = readfile(customSettingsFile)
      if fileContent and #fileContent > 0 then
         local success, decodedData = pcall(function()
            return httpService:JSONDecode(fileContent)
         end)
         if success and decodedData then
            getgenv().CurrentSettingsFile = decodedData.CurrentSettingsFile or getgenv().DefaultSettingsFile
         else
            warn("CustomSettingsFile.json invalid or corrupted, resetting to default.")
            getgenv().CurrentSettingsFile = getgenv().DefaultSettingsFile
            SaveCustomSettingsFileName()
         end
      else
         warn("CustomSettingsFile.json empty or missing, resetting to default.")
         getgenv().CurrentSettingsFile = getgenv().DefaultSettingsFile
         SaveCustomSettingsFileName()
      end
   else
      getgenv().CurrentSettingsFile = getgenv().DefaultSettingsFile
      SaveCustomSettingsFileName()
   end
end
LoadCustomSettingsFileName()
SaveSettings = function()
   pcall(function()
      local settingsData = httpService:JSONEncode(getgenv().Settings)
      writefile(getgenv().CurrentSettingsFile, settingsData)
   end)
end
LoadSettings = function()
   pcall(function()
      if isfile(getgenv().CurrentSettingsFile) then
         getgenv().Settings = httpService:JSONDecode(readfile(getgenv().CurrentSettingsFile))
      end
   end)
end
if getgenv().UserWantsSettingsEnabled then
   LoadSettings()
else
   getgenv().Settings = {}
end
local nukevscityLib = loadstring(game:HttpGet("https://raw.githubusercontent.com/NukeVsCity/Scripts2024/main/kaver"))()
local nukevscityTabGroup = nukevscityLib:CreateLib("NukeVsCity | TD X:BETA V1 ( those who paste )", "BloodTheme")
local loadSaveFilesTab = nukevscityTabGroup:NewTab("Load Save Files")
local loadSetupsSection = loadSaveFilesTab:NewSection("Load setups, put in workspace")
loadSetupsSection:NewToggle("Enable saving of settings", "Saves what toggles you enable", function(enabled)
   getgenv().UserWantsSettingsEnabled = enabled
   SaveUserWantsSettingsEnabled()
   if not enabled then
      getgenv().Settings = {}
      SaveSettings()
      LoadSettings()
   end
end)
loadSetupsSection:NewLabel("To turn off, enable and disable toggle.")
loadSetupsSection:NewButton("Delete All Setting Files Saved", "ButtonInfo", function()
   if isfile(getgenv().CurrentSettingsFile) then
      delfile(getgenv().CurrentSettingsFile)
      delfile("CustomSettingsFile.json")
   end
end)
loadSetupsSection:NewTextBox("Custom File Name", "Enter custom file name (e.g., mysettings.json)", function(fileName)
   if fileName and fileName ~= "" then
      if not fileName:match("%.json$") then
         fileName = fileName..".json"
      end
      getgenv().CurrentSettingsFile = fileName
      SaveCustomSettingsFileName()
      print("Settings file updated to: "..fileName)
   end
end)
loadSetupsSection:NewLabel("To load your custom save, enter its file name")
loadSetupsSection:NewLabel("or rename your file to Settings.json in workspace")
loadSetupsSection:NewLabel("Script takes settings from "..getgenv().CurrentSettingsFile)
local savedSettingsDropdown = loadSetupsSection:NewDropdown("See Saved Settings", "Displays saved settings", {}, function(selectedSetting)
   print("Selected Setting:", selectedSetting)
end)
local refreshSavedSettingsDropdown = function()
   local settingsList = {}
   for key, value in pairs(getgenv().Settings) do
      table.insert(settingsList, key..": "..tostring(value))
   end
   savedSettingsDropdown:Refresh(settingsList)
end
refreshSavedSettingsDropdown()
local autofarmTab = nukevscityTabGroup:NewTab("Autofarm Select")
local autofarmSection = autofarmTab:NewSection("Select setup and what map to join")
local mapList = {
   "Anchor",
   "Fort Summit",
   "Highrise",
   "Oil Rig",
   "Outpost Forge",
   "Research Base",
   "Ancient Sky Island",
   "Apocalypse",
   "Blox Out",
   "Junction",
   "Moon Outpost",
   "Singularity",
   "Treasure Cove",
   "Assembly Line",
   "Chalet",
   "Cow Annoyance",
   "Danger Beach",
   "GDI Port City",
   "Hakurei Shrine",
   "Limbo",
   "Military Harbor",
   "Purgatory",
   "Route",
   "Secret Forest",
   "Simulation",
   "Vapor City",
   "Vinland",
   "Dead End Valley",
   "Gas Station",
   "Misleading Pond",
   "Obscure Island",
   "Scorched Passage",
   "SFOTH",
   "Sorrows Harbor",
   "Survival 202",
   "Unforgiving Winter",
   "Volcanic Mishap",
   "Winter Fort",
   "Asteroid",
   "Baseplate",
   "Blade Works",
   "Deserted Island"
}
local difficultyList = {
   "Easy",
   "Intermediate",
   "Elite",
   "Expert",
   "Endless"
}
autofarmSection:NewDropdown("Select Map", "Choose which map to join", mapList, function(selectedMap)
   getgenv().Settings.SelectedMap = selectedMap
   SaveSettings()
   print("Selected Map: "..selectedMap)
end)
autofarmSection:NewDropdown("Select Difficulty", "Choose the difficulty", difficultyList, function(selectedDifficulty)
   getgenv().Settings.SelectedDifficulty = selectedDifficulty
   SaveSettings()
   print("Selected Difficulty: "..selectedDifficulty)
end)
local players = game:GetService("Players")
local localPlayer = players.LocalPlayer
if not getgenv().Settings.UnitCFrames then
   getgenv().Settings.UnitCFrames = {}
end
if not getgenv().Settings.InOrderPositions then
   getgenv().Settings.InOrderPositions = {}
end
local function getAvailableUnits()
   local units = {}
   pcall(function()
      if game.PlaceId ~= 9503261072 then
         local towersBar = localPlayer.PlayerGui.Interface.BottomBar.TowersBar
         local towerButtons = towersBar:GetChildren()
         for i = 1, 6, 1 do
            local unitName = " ..."
            local towerButton = towerButtons[i]
            if towerButton and towerButton.Name ~= "TowerTemplate" then
               unitName = towerButton.Name
            end
            table.insert(units, tostring(i)..": "..unitName)
         end
      else
         for i = 1, 6, 1 do
            table.insert(units, tostring(i)..": ...")
         end
      end
   end)
   return units
end
local unitDropdown = autofarmSection:NewDropdown("Select Unit ( Number, not in lobby!! )", "Choose which unit to use", getAvailableUnits(), function(selectedUnit)
   local unitIndex, unitName = selectedUnit:match("^(%d+):%s*(.+)$")
   if unitIndex then
      unitIndex = tonumber(unitIndex)
      getgenv().Settings.SelectedUnitIndex = unitIndex
      getgenv().Settings.SelectedUnit = unitName
      getgenv().CurrentUnitName = unitName
      print("Selected Unit "..unitIndex..": "..unitName)
      if not getgenv().Coordinates then
         getgenv().Coordinates = {}
      end
      getgenv().Coordinates[unitIndex] = unitName
      SaveSettings()
   end
end)
autofarmSection:NewButton("Refresh Unit Dropdown", "Refreshes the unit dropdown", function()
   local availableUnits = getAvailableUnits()
   unitDropdown:Refresh(availableUnits)
   print("Unit dropdown refreshed!")
end)
local function getPositionUnits()
   local positionUnits = {}
   for i = 1, 50, 1 do
      local positionInfo = "Position Unit "..i
      if getgenv().Settings.UnitCFrames[i] then
         local frameData = getgenv().Settings.UnitCFrames[i]
         positionInfo = positionInfo.." : Set ("..frameData.Sum..")"
      else
         positionInfo = positionInfo.." : Not Set"
      end
      table.insert(positionUnits, positionInfo)
   end
   return positionUnits
end
local positionUnitDropdown = autofarmSection:NewDropdown("Select Position Unit", "Select a slot to set its coordinates", getPositionUnits(), function(selectedPosition)
   print("Selected Position Unit:", selectedPosition)
end)
autofarmSection:NewButton("Refresh Position Dropdown", "Refreshes the position unit dropdown", function()
   local availablePositions = getPositionUnits()
   positionUnitDropdown:Refresh(availablePositions)
   print("Position unit dropdown refreshed!")
end)
autofarmSection:NewButton("Clear Positions for Selected Tower", "Clears all captured positions for the currently selected unit", function()
   if not getgenv().CurrentUnitName then
      print("No unit selected for clearing positions.")
      return
   end
   local cleared = false
   for i = 1, 50, 1 do
      if getgenv().Settings.InOrderPositions and getgenv().Settings.InOrderPositions[i] and getgenv().Settings.InOrderPositions[i] == getgenv().CurrentUnitName then
         getgenv().Settings.InOrderPositions[i] = nil
         if getgenv().Settings.UnitCFrames then
            getgenv().Settings.UnitCFrames[i] = nil
         end
         cleared = true
      end
   end
   if cleared then
      SaveSettings()
      print("Cleared all positions for "..getgenv().CurrentUnitName)
      local availablePositions = getPositionUnits()
      positionUnitDropdown:Refresh(availablePositions)
   else
      print("No positions found for "..getgenv().CurrentUnitName)
   end
end)
local priorityUnitOptions = {
   "Don't use"
}
for _, unitName in ipairs(getAvailableUnits()) do
   table.insert(priorityUnitOptions, unitName)
end
autofarmSection:NewDropdown("Priority Unit ( select in map, no lobby )", "Select which unit has priority (or 'Don't use')", priorityUnitOptions, function(selectedPriorityUnit)
   if selectedPriorityUnit == "Don't use" then
      getgenv().Settings.PriorityUnit = "Don't use"
      getgenv().Settings.PriorityUnitIndex = nil
   else
      local unitIndex, unitName = selectedPriorityUnit:match("^(%d+):%s*(.+)$")
      if unitIndex then
         unitIndex = tonumber(unitIndex)
         getgenv().Settings.PriorityUnit = unitName
         getgenv().Settings.PriorityUnitIndex = unitIndex
      end
   end
   SaveSettings()
   print("Priority Unit set to: "..tostring(getgenv().Settings.PriorityUnit))
end)
local function parseVector3String(vectorString)
   if not vectorString then
      return nil
   end
   local x, y, z = vectorString:match("([^,]+),%s*([^,]+),%s*([^,]+)")
   if x and y and z then
      return Vector3.new(tonumber(x), tonumber(y), tonumber(z))
   end
   return nil
end
local function trimString(str)
   return str:gsub("^%s*(.-)%s*$", "%1")
end
local function getCurrentCash()
   local cashFrame = localPlayer.PlayerGui.Interface.BottomBar.CashFrame
   local cashText = tostring(cashFrame.Text.Text)
   local cleanedCash = trimString(string.gsub(cashText, "%$", ""))
   local cashValue = tonumber(cleanedCash) or 0
   return cashValue
end
local function placeTowerFromSlot(remoteEvent)
   for slotIndex, frameData in pairs(getgenv().Settings.UnitCFrames) do
      if frameData and frameData.Position then
         local towerName = frameData.TowerName or getgenv().Settings.SelectedUnit or "Unknown"
         local towerFrame = localPlayer.PlayerGui.Interface.BottomBar.TowersBar:FindFirstChild(towerName)
         if towerFrame then
            local costLabel = not towerFrame:FindFirstChild("CostFrame") or towerFrame.CostFrame:FindFirstChild("CostText")
            local costText = costLabel and costLabel.Text or "0"
            local cost = tonumber(costText:gsub("%$", "")) or 0
            local currentCash = getCurrentCash()
            if cost <= currentCash then
               local position = parseVector3String(frameData.Position)
               local placementData = {
                  frameData.Sum,
                  towerName,
                  position,
                  0
               }
               remoteEvent:InvokeServer(unpack(placementData))
               print("Placed unit from slot "..slotIndex..": "..towerName)
            else
               print("Not enough money for unit from slot "..slotIndex..": "..towerName)
            end
         else
            print("Tower frame for "..towerName.." not found.")
         end
      end
   end
end
PlaceTowers = function()
   local towersBar = localPlayer.PlayerGui.Interface.BottomBar.TowersBar
   local remotes = game:GetService("ReplicatedStorage"):WaitForChild("Remotes")
   local placeTowerRemote = remotes:WaitForChild("PlaceTower")
   local currentCash = getCurrentCash()
   if getgenv().Settings.PriorityUnit and getgenv().Settings.PriorityUnit ~= "Don't use" then
      local priorityUnitIndex = getgenv().Settings.PriorityUnitIndex
      if priorityUnitIndex then
         local priorityUnitData = getgenv().Settings.UnitCFrames[priorityUnitIndex]
         if priorityUnitData and priorityUnitData.Position then
            local priorityTowerName = priorityUnitData.TowerName or getgenv().Settings.SelectedUnit or "Unknown"
            local priorityTowerFrame = towersBar:FindFirstChild(priorityTowerName)
            if priorityTowerFrame then
               local costLabel = not priorityTowerFrame:FindFirstChild("CostFrame") or priorityTowerFrame.CostFrame:FindFirstChild("CostText")
               local costText = costLabel and costLabel.Text or "0"
               local cost = tonumber(costText:gsub("%$", "")) or 0
               if currentCash <= cost then
                  local position = parseVector3String(priorityUnitData.Position)
                  local placementData = {
                     priorityUnitData.Sum,
                     priorityTowerName,
                     position,
                     0
                  }
                  placeTowerRemote:InvokeServer(unpack(placementData))
                  print("Placed priority unit from slot "..priorityUnitIndex..": "..priorityTowerName)
                  return
               else
                  print("Not enough money for priority unit ("..priorityTowerName.."). Waiting 5 seconds...")
                  wait(5)
                  placeTowerFromSlot(placeTowerRemote)
               end
            else
               print("Priority tower frame for "..priorityTowerName.." not found.")
            end
         else
            print("No saved data for the selected priority unit.")
         end
      end
   else
      placeTowerFromSlot(placeTowerRemote)
   end
end
spawn(function()
   while true do
      repeat
         task.wait()
         if not getgenv().Settings.StartFarm then
            wait(1)
            LoadSettings()
            break
         end
      until getgenv().Settings.StartFarm
      while true do
         if game.PlaceId == 9503261072 then
            while (getgenv().Settings.SelectedMap == "" or getgenv().Settings.SelectedDifficulty == "") and getgenv().Settings.StartFarm do
               print("Waiting for map and difficulty selection...")
               wait(1)
            end
            local targetMapNameUpper = string.upper(getgenv().Settings.SelectedMap)
            local mapFolder = nil
            for _, folderName in ipairs({"APCs", "APCs2"}) do
               local currentFolder = workspace:FindFirstChild(folderName)
               if currentFolder then
                  for _, mapObject in pairs(currentFolder:GetChildren()) do
                     local mapDisplay = mapObject:FindFirstChild("mapdisplay")
                     if mapDisplay then
                        local screen = mapDisplay:FindFirstChild("screen")
                        if screen then
                           local displayScreen = screen:FindFirstChild("displayscreen")
                           if displayScreen then
                              local mapLabel = displayScreen:FindFirstChild("map")
                              if mapLabel then
                                 local mapText = ""
                                 if mapLabel:IsA("TextLabel") then
                                    mapText = mapLabel.Text
                                 elseif mapLabel:IsA("StringValue") then
                                    mapText = mapLabel.Value
                                 end
                                 if targetMapNameUpper == mapText then
                                    mapFolder = mapObject
                                    break
                                 end
                              end
                           end
                        end
                     end
                  end
               end
               if mapFolder then
                  break
               end
            end
            if mapFolder then
               local apcObject = mapFolder:FindFirstChild("APC")
               if apcObject then
                  local detector = apcObject:FindFirstChild("Detector")
                  if detector and detector:IsA("BasePart") then
                     local rootPart = not localPlayer.Character or localPlayer.Character:FindFirstChild("HumanoidRootPart")
                     if rootPart then
                        rootPart.CFrame = detector.CFrame
                        print("Teleported to map lobby for "..getgenv().Settings.SelectedMap)
                     else
                        print("HumanoidRootPart not found.")
                     end
                  else
                     print("Detector not found inside APC in folder "..mapFolder.Name)
                  end
               else
                  print("APC folder not found in folder "..mapFolder.Name)
               end
               while game.PlaceId == 9503261072 and getgenv().Settings.StartFarm do
                  print("Waiting for game to join the map...")
                  wait(1)
               end
            else
               print("Map "..getgenv().Settings.SelectedMap.." not found in APCs folders.")
            end
         else
            if game.PlaceId == 11739766412 then
               local remotes = game:GetService("ReplicatedStorage").Remotes
               local difficultyVoteCast = remotes:WaitForChild("DifficultyVoteCast")
               local difficultyVoteData = {
                  getgenv().Settings.SelectedDifficulty
               }
               difficultyVoteCast:FireServer(unpack(difficultyVoteData))
               print("Difficulty voted: "..getgenv().Settings.SelectedDifficulty)
               print("In tower game, starting tower placement...")
               remotes.DifficultyVoteReady:FireServer()
               PlaceTowers()
               wait(1)
            else
               print("Not in a recognized place for autofarming.")
            end
         end
         wait(1)
      end
   end
end)
autofarmSection:NewToggle("Start Farm", "Starts the autofarm routine", function(enabled)
   getgenv().Settings.StartFarm = enabled
   SaveSettings()
end)
local specificThingsTab = nukevscityTabGroup:NewTab("Specific Things")
local upgradingSection = specificThingsTab:NewSection("upgrading and shi")
spawn(function()
   while true do
      task.wait()
      if not getgenv().Settings.AutoSkipWave then
         wait(1)
         LoadSettings()
         break
      end
      while getgenv().Settings.AutoSkipWave do
         if game.PlaceId ~= 9503261072 then
            local waveTextLabel = localPlayer.PlayerGui.Interface.GameInfoBar.Wave.WaveText
            if waveTextLabel then
               local waveInfo = tostring(waveTextLabel.Text)
               local currentWave = tonumber(waveInfo:match("WAVE%s*(%d+)"))
               if currentWave then
                  local skipWavesSetting = getgenv().Settings.SkipWaves
                  local shouldSkip = false
                  if skipWavesSetting == "Any" then
                     shouldSkip = true
                  elseif type(skipWavesSetting) == "table" then
                     for _, waveToSkip in ipairs(skipWavesSetting) do
                        if currentWave == waveToSkip then
                           shouldSkip = true
                           break
                        end
                     end
                  end
                  local remotes = game:GetService("ReplicatedStorage"):WaitForChild("Remotes")
                  local skipWaveVoteCast = remotes:WaitForChild("SkipWaveVoteCast")
                  if shouldSkip then
                     skipWaveVoteCast:FireServer(true)
                     print("Skipping wave "..currentWave)
                  else
                     skipWaveVoteCast:FireServer(false)
                     print("Not skipping wave "..currentWave)
                  end
               end
            end
         end
         wait(1)
      end
   end
end)
upgradingSection:NewToggle("Auto Skip Wave", "Automatically skip waves", function(enabled)
   getgenv().Settings.AutoSkipWave = enabled
   SaveSettings()
end)
local function getWaveSkipOptions()
   local options = {}
   if getgenv().Settings.SkipWaves == "Any" then
      table.insert(options, "Skip Any (Selected)")
   else
      table.insert(options, "Skip Any")
   end
   for i = 1, 100, 1 do
      local waveOption = "Wave "..i
      if type(getgenv().Settings.SkipWaves) == "table" then
         for _, waveToSkip in ipairs(getgenv().Settings.SkipWaves) do
            if i == waveToSkip then
               waveOption = waveOption.." (Selected)"
               break
            end
         end
      end
      table.insert(options, waveOption)
   end
   return options
end
if getgenv().Settings.SkipWaves == nil then
   getgenv().Settings.SkipWaves = {}
end
local waveSkipDropdown = getWaveSkipOptions()
local selectWavesToSkipDropdown = upgradingSection:NewDropdown("Select Waves to Skip", "Select waves to skip (multi-select)", waveSkipDropdown, function(selectedOption)
   if selectedOption:find("Skip Any") then
      if getgenv().Settings.SkipWaves == "Any" then
         getgenv().Settings.SkipWaves = {}
      else
         getgenv().Settings.SkipWaves = "Any"
      end
   else
      local waveNumber = tonumber(selectedOption:match("Wave%s*(%d+)"))
      if waveNumber then
         if type(getgenv().Settings.SkipWaves) ~= "table" then
            getgenv().Settings.SkipWaves = {}
         end
         local alreadySelected = false
         for i, wave in ipairs(getgenv().Settings.SkipWaves) do
            if waveNumber == wave then
               alreadySelected = true
               table.remove(getgenv().Settings.SkipWaves, i)
               break
            end
         end
         if not alreadySelected then
            table.insert(getgenv().Settings.SkipWaves, waveNumber)
         end
      end
   end
   SaveSettings()
   print("Skip Waves set to: ", getgenv().Settings.SkipWaves)
end)
upgradingSection:NewButton("Clear Selected Waves", "Clears all selected skip waves", function()
   getgenv().Settings.SkipWaves = {}
   SaveSettings()
   local options = getWaveSkipOptions()
   selectWavesToSkipDropdown:Refresh(options)
   print("Cleared all selected waves.")
end)
upgradingSection:NewButton("Refresh Waves Dropdown", "Refresh the wave dropdown options", function()
   local options = getWaveSkipOptions()
   selectWavesToSkipDropdown:Refresh(options)
   print("Wave dropdown refreshed!")
end)
local function getUpgradeTowerOptions()
   local options = {}
   local inOrderPositions = getgenv().Settings.InOrderPositions or {}
   for i = 1, #inOrderPositions, 1 do
      local towerName = inOrderPositions[i] or "Unknown"
      table.insert(options, "Tower "..i..": "..towerName)
   end
   return options
end
if not getgenv().Settings.UpgradeTowers then
   getgenv().Settings.UpgradeTowers = {}
end
local upgradeTowersDropdown = getUpgradeTowerOptions()
local selectUpgradeTowersDropdown = upgradingSection:NewDropdown("Select Towers to Upgrade", "Select towers to upgrade (multi-select)", upgradeTowersDropdown, function(selectedTowers)
   getgenv().Settings.UpgradeTowers = {}
   if type(selectedTowers) == "table" then
      for _, towerOption in ipairs(selectedTowers) do
         local towerIndex = tonumber(towerOption:match("Tower%s*(%d+):"))
         if towerIndex then
            table.insert(getgenv().Settings.UpgradeTowers, towerIndex)
         end
      end
   else
      local towerIndex = tonumber(selectedTowers:match("Tower%s*(%d+):"))
      if towerIndex then
         getgenv().Settings.UpgradeTowers = {
            towerIndex
         }
      end
   end
   SaveSettings()
   print("Upgrade Towers set to: "..table.concat(getgenv().Settings.UpgradeTowers, ", "))
end)
upgradingSection:NewButton("Refresh Upgrade Towers", "Refresh upgrade towers dropdown", function()
   local options = getUpgradeTowerOptions()
   selectUpgradeTowersDropdown:Refresh(options)
   print("Upgrade towers dropdown refreshed!")
end)
local function getPriorityUpgradeTowerOptions()
   local options = {}
   local uniqueTowerNames = {}
   local inOrderPositions = getgenv().Settings.InOrderPositions or {}
   for i = 1, #inOrderPositions, 1 do
      local towerName = inOrderPositions[i]
      if towerName and towerName ~= "" and not uniqueTowerNames[towerName] then
         uniqueTowerNames[towerName] = true
         table.insert(options, towerName)
      end
   end
   return options
end
if not getgenv().Settings.PriorityUpgradeTowers then
   getgenv().Settings.PriorityUpgradeTowers = {}
end
local priorityUpgradeTowersDropdown = getPriorityUpgradeTowerOptions()
local selectPriorityUpgradeTowersDropdown = upgradingSection:NewDropdown("Priority Upgrade Towers", "Select towers to upgrade first (multi-select)", priorityUpgradeTowersDropdown, function(selectedTowers)
   if type(selectedTowers) == "table" then
      getgenv().Settings.PriorityUpgradeTowers = {}
      for _, towerName in ipairs(selectedTowers) do
         table.insert(getgenv().Settings.PriorityUpgradeTowers, towerName)
      end
   else
      getgenv().Settings.PriorityUpgradeTowers = {
         selectedTowers
      }
   end
   SaveSettings()
   print("Priority Upgrade Towers set to: "..table.concat(getgenv().Settings.PriorityUpgradeTowers, ", "))
end)
upgradingSection:NewButton("Refresh Priority Towers", "Refresh priority towers dropdown", function()
   local options = getPriorityUpgradeTowerOptions()
   selectPriorityUpgradeTowersDropdown:Refresh(options)
   print("Priority towers dropdown refreshed!")
end)
local upgradeLineOptions = {
   "First",
   "Second"
}
upgradingSection:NewDropdown("Select Upgrade Line", "Choose upgrade line", upgradeLineOptions, function(selectedLine)
   if selectedLine == "First" then
      getgenv().Settings.UpgradeLine = 1
   elseif selectedLine == "Second" then
      getgenv().Settings.UpgradeLine = 2
   end
   SaveSettings()
   print("Upgrade Line set to: "..tostring(getgenv().Settings.UpgradeLine))
end)
spawn(function()
   while true do
      task.wait()
      if not getgenv().Settings.AutoUpgrade then
         wait(1)
         LoadSettings()
         break
      end
      local remotes = game:GetService("ReplicatedStorage"):WaitForChild("Remotes")
      local towerUpgradeRemote = remotes:WaitForChild("TowerUpgradeRequest")
      local upgradeLine = getgenv().Settings.UpgradeLine or 1
      while getgenv().Settings.AutoUpgrade do
         local inOrderPositions = getgenv().Settings.InOrderPositions or {}
         local towersToUpgrade = {}
         local selectedUpgradeTowers = getgenv().Settings.UpgradeTowers or {}
         if #selectedUpgradeTowers > 0 then
            for _, towerIndex in ipairs(selectedUpgradeTowers) do
               local towerName = inOrderPositions[towerIndex]
               if towerName then
                  table.insert(towersToUpgrade, {
                     Index = towerIndex,
                     TowerName = towerName
                  })
               end
            end
         else
            for i, towerName in ipairs(inOrderPositions) do
               table.insert(towersToUpgrade, {
                  Index = i,
                  TowerName = towerName
               })
            end
         end
         local priorityUpgradeQueue = {}
         local priorityUpgradeIndices = {}
         local priorityUpgradeTowers = getgenv().Settings.PriorityUpgradeTowers or {}
         for _, priorityTowerName in ipairs(priorityUpgradeTowers) do
            for _, towerInfo in ipairs(towersToUpgrade) do
               if priorityTowerName == towerInfo.TowerName then
                  table.insert(priorityUpgradeQueue, towerInfo)
                  priorityUpgradeIndices[towerInfo.Index] = true
               end
            end
         end
         local normalUpgradeQueue = {}
         for _, towerInfo in ipairs(towersToUpgrade) do
            if not priorityUpgradeIndices[towerInfo.Index] then
               table.insert(normalUpgradeQueue, towerInfo)
            end
         end
         if #priorityUpgradeQueue > 0 then
            for _, towerInfo in ipairs(priorityUpgradeQueue) do
               local upgradeRequest = {
                  towerInfo.Index,
                  upgradeLine,
                  1
               }
               towerUpgradeRemote:FireServer(unpack(upgradeRequest))
               print("Upgraded priority tower "..towerInfo.TowerName.." (Position "..towerInfo.Index..") on line "..upgradeLine)
            end
            wait(5)
         end
         for _, towerInfo in ipairs(normalUpgradeQueue) do
            local upgradeRequest = {
               towerInfo.Index,
               upgradeLine,
               1
            }
            towerUpgradeRemote:FireServer(unpack(upgradeRequest))
            print("Upgraded tower "..towerInfo.TowerName.." (Position "..towerInfo.Index..") on line "..upgradeLine)
         end
         wait(3)
      end
   end
end)
upgradingSection:NewToggle("Start Auto Upgrade Units", "Automatically upgrade units", function(enabled)
   getgenv().Settings.AutoUpgrade = enabled
   SaveSettings()
end)
upgradingSection:NewButton("Clear Selected Upgrade Towers", "Clears the selected towers to upgrade", function()
   getgenv().Settings.UpgradeTowers = {}
   SaveSettings()
   print("Cleared selected towers for upgrade.")
end)
upgradingSection:NewButton("Clear Priority Upgrade Towers", "Clears the priority upgrade towers selection", function()
   getgenv().Settings.PriorityUpgradeTowers = {}
   SaveSettings()
   print("Cleared priority upgrade towers.")
end)
local creditsTab = nukevscityTabGroup:NewTab("Credits")
local creditsSection = creditsTab:NewSection("Stuff Again")
creditsSection:NewButton("Copy Discord Inv", "If u wanna join idk", function()
   setclipboard("https://discord.gg/NSGprbEZjH")
end)
local function resizeGuiElements(guiObject, scale)
   for _, child in pairs(guiObject:GetDescendants()) do
      if child:IsA("GuiObject") then
         local newSize = UDim2.new(child.Size.X.Scale, child.Size.X.Offset * scale, child.Size.Y.Scale, child.Size.Y.Offset * scale)
         child.Size = newSize
         if child.Position then
            child.Position = UDim2.new(child.Position.X.Scale, child.Position.X.Offset * scale, child.Position.Y.Scale, child.Position.Y.Offset * scale)
         end
         if child:IsA("TextLabel") or child:IsA("TextButton") then
            child.TextSize = child.TextSize * scale
         end
      end
   end
end
creditsSection:NewLabel("ONLY TYPE FROM 0.1 TO 0.9!!!!")
creditsSection:NewTextBox("Resize Gui", "resizes the gui", function(scaleInput)
   local coreGui = game:GetService("CoreGui")["11111"]
   resizeGuiElements(coreGui, tonumber(scaleInput))
end)
wait(1.5)
local userInputService = game:GetService("UserInputService")
local guiService = game:GetService("GuiService")
local isTouchDevice = false
if userInputService.TouchEnabled then
   isTouchDevice = true
end
if isTouchDevice then
   local notificationsGui = game:GetService("CoreGui").Notifications
   resizeGuiElements(notificationsGui, 0.7)
end
local mainGui = Instance.new("ScreenGui")
mainGui.Parent = game.CoreGui
local closeButton = Instance.new("TextButton")
closeButton.Size = UDim2.new(0, 50, 0, 50)
closeButton.Position = UDim2.new(0, 0, 0, 0)
closeButton.BackgroundTransparency = 1
closeButton.BorderSizePixel = 0
closeButton.Text = ""
closeButton.Parent = mainGui
local backgroundFrame = Instance.new("Frame")
backgroundFrame.Size = UDim2.new(1, 0, 1, 0)
backgroundFrame.Position = UDim2.new(0, 0, 0, 0)
backgroundFrame.BackgroundColor3 = Color3.new(0, 0, 0)
backgroundFrame.BorderSizePixel = 0
backgroundFrame.Parent = closeButton
backgroundFrame.ClipsDescendants = true
backgroundFrame.BorderSizePixel = 0
backgroundFrame.Size = UDim2.new(0, 50, 0, 50)
backgroundFrame.Position = UDim2.new(0, 0, 0, 0)
backgroundFrame.BackgroundColor3 = Color3.new(0, 0, 0)
backgroundFrame.BorderSizePixel = 0
backgroundFrame.ClipsDescendants = true
backgroundFrame.SizeConstraint = Enum.SizeConstraint.RelativeYY
local imageLabel = Instance.new("ImageLabel")
imageLabel.Size = UDim2.new(1, 0, 1, 0)
imageLabel.Position = UDim2.new(0, 0, 0, 0)
imageLabel.Image = "http://www.roblox.com/asset/?id=7691579357"
imageLabel.Parent = backgroundFrame
closeButton.MouseButton1Click:Connect(function()
   for _, guiObject in pairs(game.CoreGui:GetChildren()) do
      if guiObject.Name == "11111" then
         guiObject.Enabled = not guiObject.Enabled
      end
   end
end)
spawn(function()
   while true do
      local gameOverScreen = localPlayer.PlayerGui and localPlayer.PlayerGui.Interface and localPlayer.PlayerGui.Interface.GameOverScreen
      if gameOverScreen and gameOverScreen.Visible then
         game:GetService("ReplicatedStorage"):WaitForChild("Remotes"):WaitForChild("RequestTeleportToLobby"):FireServer()
         print("Game ended. Teleporting to lobby.")
         wait(5)
      else
         wait(4)
      end
   end
end)
