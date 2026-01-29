local SIZE = 4
local board = {}

local function clear()
    if package.config:sub(1,1) == "\\" then
        os.execute("cls")
    else
        os.execute("clear")
    end
end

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

function addRandomTile()
    local empty = {}
    for i = 1, SIZE do
        for j = 1, SIZE do
            if board[i][j] == 0 then
                table.insert(empty, {i, j})
            end
        end
    end
    if #empty == 0 then return end
    local p = empty[math.random(#empty)]
    board[p[1]][p[2]] = math.random() < 0.9 and 2 or 4
end

local function compress(line)
    local t = {}
    for _, v in ipairs(line) do
        if v ~= 0 then table.insert(t, v) end
    end
    while #t < SIZE do table.insert(t, 0) end
    return t
end

local function merge(line)
    for i = 1, SIZE - 1 do
        if line[i] ~= 0 and line[i] == line[i + 1] then
            line[i] = line[i] * 2
            line[i + 1] = 0
        end
    end
    return compress(line)
end

local function moveLine(line)
    return merge(compress(line))
end

function move(dir)
    local moved = false

    local function getLine(i)
        local l = {}
        for j = 1, SIZE do
            if dir == "left" then l[j] = board[i][j]
            elseif dir == "right" then l[j] = board[i][SIZE-j+1]
            elseif dir == "up" then l[j] = board[j][i]
            elseif dir == "down" then l[j] = board[SIZE-j+1][i] end
        end
        return l
    end

    local function setLine(i, line)
        for j = 1, SIZE do
            local v = line[j]
            if dir == "left" then
                if board[i][j] ~= v then moved = true end
                board[i][j] = v
            elseif dir == "right" then
                if board[i][SIZE-j+1] ~= v then moved = true end
                board[i][SIZE-j+1] = v
            elseif dir == "up" then
                if board[j][i] ~= v then moved = true end
                board[j][i] = v
            elseif dir == "down" then
                if board[SIZE-j+1][i] ~= v then moved = true end
                board[SIZE-j+1][i] = v
            end
        end
    end

    for i = 1, SIZE do
        setLine(i, moveLine(getLine(i)))
    end

    if moved then addRandomTile() end
end

function canMove()
    for i = 1, SIZE do
        for j = 1, SIZE do
            if board[i][j] == 0 then return true end
            if j < SIZE and board[i][j] == board[i][j+1] then return true end
            if i < SIZE and board[i][j] == board[i+1][j] then return true end
        end
    end
    return false
end

function draw()
    clear()
    print("2048 — use WASD + ENTER | Q para sair\n")
    for i = 1, SIZE do
        for j = 1, SIZE do
            io.write(string.format("%5d", board[i][j]))
        end
        print()
    end
end

math.randomseed(os.time())
initBoard()

while true do
    draw()

    if not canMove() then
        print("\nGAME OVER")
        break
    end

    io.write("\n> ")
    local k = io.read()
    if not k then break end
    k = k:lower()

    if k == "a" then move("left")
    elseif k == "d" then move("right")
    elseif k == "w" then move("up")
    elseif k == "s" then move("down")
    elseif k == "q" then break
    end
end
