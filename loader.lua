local repo = "https://raw.githubusercontent.com/ttokennxyz/vaultcc/refs/heads/main/"
local function load(filename)
  loadstring(game:HttpGet(repo .. filename .. ".lua"))()
end
if game.PlaceId == 2916899287 or game.PlaceId == 10938546013 then
  load("brm5")
elseif game.PlaceId == 13687899540 or game.PlaceId == 92518636938049 or game.PlaceId == 121650045752508 then
  load("coldwar")
elseif game.PlaceId == 72920620366355 then
  load("op1_loader")
elseif game.PlaceId == 114234929420007 then
  load("bloxstrike")
elseif game.PlaceId == 112731528776884 or game.GameId == 9641502068 then
  load("knifeduels")
elseif game.PlaceId == 125149437999491 or game.GameId == 10775229467 then
  load("rosiege")
end
