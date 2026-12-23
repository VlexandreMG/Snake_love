local Snake = require("Snake")   -- charge Snake.lua
local Ui = require("Ui")

local snake
local ui

function love.load()
    snake = Snake.new(200, 150, 20)   -- l'équivalent de : new Snake(200, 150, 20)
    ui = Ui.new()
end

function love.draw()
    ui:drawGame(snake)

    if snake:isDead() then
        ui:drawGameOver()
    end
end

-- à chaque image : le serpent avance
function love.update(dt)
    snake:update(dt)
end

-- quand on appuie sur une touche : il change de direction
function love.keypressed(key)
    if key == "right" then
        snake:setDirection(1, 0)
    elseif key == "left" then
        snake:setDirection(-1, 0)
    elseif key == "down" then
        snake:setDirection(0, 1)
    elseif key == "up" then
        snake:setDirection(0, -1)
    end
end

