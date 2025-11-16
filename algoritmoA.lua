local mapa = {
    {0, 0, 0, 0, 0},
    {0, 1, 1, 0, 0},
    {0, 0, 0, 1, 0},
    {0, 1, 0, 0, 0},
    {0, 0, 0, 0, 0}
}

local inicio = {x =1, y = 1}
local objetivo = {x = 5, y = 5}

local function heuristica(a, b)
    return math.abs(a.x - b.x) + math.abs(a.y - b.y)
end

local function getVizinhos(no)
    local vizinhos = {}
    local direcoes = {
        {x = 0, y = -1},
        {x = 1, y = 0},
        {x = 0, y = 1},
        {x = -1, y = 0},
    }

    for _, dir in ipairs(direcoes) do 
        local novoX = no.x + dir.x
        local novoY = no.y + dir.y

        if novoX >= 1 and novoX <= #mapa[1] and novoY >= 1 and novoY <= #mapa then 
            if mapa[novoY][novoX] == 0 then
                table.insert(vizinhos, {x = novoX, y = novoY})
            end
        end
    end

    return vizinhos
end


local function aStar(inicio, objetivo) 
    local aberto = {}
    local fechado = {}
    local cameFrom = {}

    local gScore = {}
    local fScore = {}

    local function nodeKey(no)
        return no.x ..",".. no.y
    end

    gScore[nodeKey(inicio)] = 0
    fScore[nodeKey(inicio)] = heuristica(inicio, objetivo)

    table.insert(aberto, inicio)
    
    while #aberto > 0 do
        table.sort(aberto, function(a,b)
        return fScore[nodeKey(a)] < fScore[nodeKey(b)]
        end)

        local atual = table.remove(aberto, 1)

        if atual.x == objetivo.x and atual.y == objetivo.y then
            local caminho = {}
            while atual do
                table.insert(caminho, 1, atual)
                atual = cameFrom[nodeKey(atual)]
            end
            return caminho
        end

        fechado[nodeKey(atual)] = true

        for _, vizinho in ipairs(getVizinhos(atual)) do
            if not fechado[nodeKey(vizinho)] then
                local tentative_gScore = gScore[nodeKey(atual)] + 1

                if not gScore[nodeKey(vizinho)] or tentative_gScore < gScore[nodeKey(vizinho)] then
                    cameFrom[nodeKey(vizinho)] = atual
                    gScore[nodeKey(vizinho)] = tentative_gScore
                    fScore[nodeKey(vizinho)] = tentative_gScore + heuristica(vizinho, objetivo)

                    local found = false
                    for _, no in ipairs(aberto) do
                        if no.x == vizinho.x and no.y == vizinho.y then
                            found = true
                            break
                        end
                    end
                    if not found then
                        table.insert(aberto, vizinho)
                    end
                end
            end
        end
    end
    
    return nil
end

local caminho = aStar(inicio, objetivo)
if caminho then
    print("Caminho encontrado:")
    for _, no in ipairs(caminho) do
        print("(" .. no.x ..", ".. no.y ..")")
    end
else
    print("Nenhum caminho encontrado.")
end