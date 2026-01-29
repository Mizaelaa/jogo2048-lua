-- =========================
-- 2048 - Lógica completa
-- =========================

local SIZE = 4
local board = {}

-- -------------------------
-- Inicializa o tabuleiro
-- -------------------------
local function initBoard()
    board = {}
    for i = 1, SIZE do
        board[i] = {}
        for j = 1, SIZE do
            board[i][j] = 0
        end
    end

    addRandomTile()
    addRandomTile()
end

-- -------------------------
-- Adiciona um 2 ou 4 aleatório
-- -------------------------
function addRandomTile()
    local empty = {}

    for i = 1, SIZE do
        for j = 1, SIZE do
            if board[i][j] == 0 then
                table.insert(empty, { i, j })
            end
        end
    end

    if #empty == 0 then return end

    local pos = empty[math.random(#empty)]
    board[pos[1]][pos[2]] = math.random() < 0.9 and 2 or 4
end

-- -------------------------
-- Comprime linha (remove zeros)
-- -------------------------
local function compress(line)
    local newLine = {}
    for _, v in ipairs(line) do
        if v ~= 0 then
            table.insert(newLine, v)
        end
    end
    while #newLine < SIZE do
        table.insert(newLine, 0)
    end
    return newLine
end

-- -------------------------
-- Mescla números iguais
-- -------------------------
local function merge(line)
    for i = 1, SIZE - 1 do
        if line[i] ~= 0 and line[i] == line[i + 1] then
            line[i] = line[i] * 2
            line[i + 1] = 0
        end
    end
    return compress(line)
end

-- -------------------------
-- Move uma linha para a esquerda
-- -------------------------
local function moveLine(line)
    line = compress(line)
    line = merge(line)
    return line
end

-- -------------------------
-- Move o tabuleiro inteiro
-- -------------------------
function move(direction)
    local moved = false

    local function getLine(i)
        local line = {}
        for j = 1, SIZE do
            if direction == "left" then
                line[j] = board[i][j]
            elseif direction == "right" then
                line[j] = board[i][SIZE - j + 1]
            elseif direction == "up" then
                line[j] = board[j][i]
            elseif direction == "down" then
                line[j] = board[SIZE - j + 1][i]
            end
        end
        return line
    end

    local function setLine(i, line)
        for j = 1, SIZE do
            local value = line[j]
            if direction == "left" then
                if board[i][j] ~= value then moved = true end
                board[i][j] = value
            elseif direction == "right" then
                if board[i][SIZE - j + 1] ~= value then moved = true end
                board[i][SIZE - j + 1] = value
            elseif direction == "up" then
                if board[j][i] ~= value then moved = true end
                board[j][i] = value
            elseif direction == "down" then
                if board[SIZE - j + 1][i] ~= value then moved = true end
                board[SIZE - j + 1][i] = value
            end
        end
    end

    for i = 1, SIZE do
        local line = getLine(i)
        line = moveLine(line)
        setLine(i, line)
    end

    if moved then
        addRandomTile()
    end
end

-- -------------------------
-- Verifica se há movimentos
-- -------------------------
function canMove()
    for i = 1, SIZE do
        for j = 1, SIZE do
            if board[i][j] == 0 then return true end
            if j < SIZE and board[i][j] == board[i][j + 1] then return true end
            if i < SIZE and board[i][j] == board[i + 1][j] then return true end
        end
    end
    return false
end

-- -------------------------
-- Debug: imprime tabuleiro
-- -------------------------
function printBoard()
    for i = 1, SIZE do
        local line = ""
        for j = 1, SIZE do
            line = line .. string.format("%4d", board[i][j])
        end
        print(line)
    end
    print("------------")
end

-- -------------------------
-- Exemplo de uso
-- -------------------------
math.randomseed(os.time())
initBoard()
printBoard()

-- simulação de movimentos
move("left")
printBoard()

move("up")
printBoard()
