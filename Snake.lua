local Snake = {}
Snake.__index = Snake

function Snake.new(x,y,size,length,alive)
    local self = setmetatable({}, Snake)

    self.x = x or 100
    self.y = y or 100
    self.size = size or 20
    self.length = length or 2
    self.alive = alive ~= false

    -- Directions 
    self.dx = 1
    self.dy = 0

    -- Timer 
    self.timer = 0
    self.delay = 0.15

    -- Width and height 
    self.w = w

    return self 
end

-- Regarde si elle se conne à la collision
function Snake:checkBound() 
    -- Vers le haut 
        if ((y) <= 0.0) then
            y = 0;
        end
    -- Le 0.0 se transforme en taille haut de l'écran  

    -- Vers le bas 

    -- Vers la droite 
        if ((x+w) >= 399.0) then
            x = 399.0 - w;
        end

    -- Vers la gauche 
end

function Snake:update(dt) 
    self.timer = self.timer + dt

    if self.timer >= self.delay then 
        self.timer = self.timer - self.delay
        self.x = self.x + self.dx * self.size 
        self.y = self.y + self.dy * self.size
    end
end

-- Fonction pour choisir la direction via dx et dy 
function Snake:setDirection(dx,dy)
    
    -- Condition pour que le serpent ne fasse pas demi_tour 
    if dx == -self.dx and dy == -self.dy then 
        return 
    end

    self.dx = dx
    self.dy = dy
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                      
end

-- Fonction qui dessine le serpent 
function Snake:draw()
    love.graphics.setColor(0, 1, 0)   -- vert (r, g, b entre 0 et 1)
    love.graphics.rectangle("fill", self.x, self.y, self.size, self.size)
    love.graphics.setColor(1, 1, 1)   -- remet la couleur par défaut (blanc)
end

function Snake:getDx()
    return self.dx
end

function Snake:getX()
    return self.x
end


function Snake:setX(x)
    self.x = x
end


function Snake:getY()
    return self.y
end


function Snake:setY(y)
    self.y = y
end


function Snake:getSize()
    return self.size
end


function Snake:setSize(size)
    self.size = size
end


function Snake:getLength()
    return self.length
end


function Snake:setLength(length)
    self.length = length
end


function Snake:getAlive()
    return self.alive
end


function Snake:setAlive(alive)
    self.alive = alive
end

return Snake 