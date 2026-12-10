# Appeler les fonctions de Snake dans `main.lua`

## 1. La règle

Pour appeler une méthode, on écrit **l'objet**, puis `:`, puis **le nom de la méthode** :

```lua
snake:draw()
```

| Java | Lua |
|---|---|
| `snake.draw();` | `snake:draw()` |
| `snake.update(dt);` | `snake:update(dt)` |
| `snake.setDirection(1, 0);` | `snake:setDirection(1, 0)` |

Attention à la majuscule :

- `Snake` est **la classe** (le plan). Elle sert à créer l'objet : `Snake.new(...)`.
- `snake` est **l'objet** (le vrai serpent). C'est lui qu'on utilise ensuite.

---

## 2. Où appeler chaque fonction ?

LÖVE appelle tout seul certaines fonctions de `main.lua`. On range nos appels dedans :

| Fonction de LÖVE | Quand LÖVE l'appelle | Ce qu'on met dedans |
|---|---|---|
| `love.load()` | une seule fois, au démarrage | `Snake.new(200, 150, 20)` |
| `love.keypressed(key)` | quand on appuie sur une touche | `snake:setDirection(dx, dy)` |
| `love.update(dt)` | à chaque image | `snake:update(dt)` |
| `love.draw()` | à chaque image, après `update` | `snake:draw()` |

---

## 3. Appeler `update`

```lua
function love.update(dt)
    snake:update(dt)
end
```

Le `dt` fait ce chemin :

```
LÖVE mesure le temps
   ▼
love.update(dt)          dans main.lua : LÖVE nous donne dt
   ▼
snake:update(dt)         dans main.lua : on le passe au serpent
   ▼
function Snake:update(dt)    dans Snake.lua : le serpent le reçoit
```

---

## 4. Appeler `setDirection`

`key` contient le nom de la touche. On choisit la direction selon sa valeur :

```lua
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
```

---

## 5. Le `main.lua` complet

```lua
local Snake = require("Snake")   -- la classe

local snake                      -- l'objet (vide pour l'instant)

-- Au démarrage : on crée le serpent
function love.load()
    snake = Snake.new(200, 150, 20)
end

-- INPUT : une touche est enfoncée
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

-- LOGIC : à chaque image
function love.update(dt)
    snake:update(dt)
end

-- RENDER : à chaque image
function love.draw()
    snake:draw()
end
```

Pour lancer le jeu, depuis le dossier `Snake/` :

```bash
love .
```
