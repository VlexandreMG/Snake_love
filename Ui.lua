-- ===== public class MaClasse { =====
local ui = {}
ui.__index = ui


-- ===== public ui(int a, String b) { ... } (constructeur) =====
function ui.new()
    local self = setmetatable({}, ui)   -- équivalent de "new"

    return self
end

local function Ui:drawGame() 
    love:draw()
end

-- ===== } fin de la classe : on l'exporte =====
return ui