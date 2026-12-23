-- ===== public class MaClasse { =====
local Ui = {}
Ui.__index = Ui


-- ===== public Ui(int a, String b) { ... } (constructeur) =====
function Ui.new()
    local self = setmetatable({}, Ui)   -- éqUivalent de "new"

    return self
end

function Ui:drawGame(snake) 
    snake:draw()
end

-- ===== } fin de la classe : on l'exporte =====
return Ui