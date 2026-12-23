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

function Ui:drawGameOver()
    local screenW , screenH = love.graphics.getDimensions()
    love.graphics.printf("Game Over", 0, h / 2, w, "center")
end

-- ===== } fin de la classe : on l'exporte =====
return Ui