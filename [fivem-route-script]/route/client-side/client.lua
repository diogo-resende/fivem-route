-- VRP
-----------------------------------------------------------------------------------------------------------------------------------------
local Tunnel = module("vrp", "lib/Tunnel")
local Proxy = module("vrp", "lib/Proxy")
vRP = Proxy.getInterface("vRP")
-----------------------------------------------------------------------------------------------------------------------------------------
-- CONNECTION
-----------------------------------------------------------------------------------------------------------------------------------------
cRP = {}
Tunnel.bindInterface("bearb", cRP)
vSERVER = Tunnel.getInterface("bearb")

-----------------------------------------------------------------------
-- POSICOES
-----------------------------------------------------------------------
local posicoes = {
    [1] = {
        ["x"] = 1664.56,
        ["y"] = 4839.01,
        ["z"] = 41.96
    },
    [2] = {
        ["x"] = 1687.43,
        ["y"] = 4929.88,
        ["z"] = 42.07
    },
    [3] = {
        ["x"] = 1842.35,
        ["y"] = 4996.42,
        ["z"] = 53.72
    },
    [4] = {
        ["x"] = 1962.31,
        ["y"] = 5184.77,
        ["z"] = 47.97

    },
    [5] = {
        ["x"] = 2253.37,
        ["y"] = 5154.39,
        ["z"] = 57.36
    }

}
local blips = nil
local iniciar_servico = {
    ["x"] = 1658.46,
    ["y"] = 4839.24,
    ["z"] = 42.02
}

local inservico = false
local rota = false

Citizen.CreateThread(function()

    while true do
        if rota then

            local time = 1000
            local ped = PlayerPedId()
            local coords = GetEntityCoords(ped)

            local distance = #(vector3(coords[1], coords[2], coords[3]) -

                                 vector3(iniciar_servico["x"], iniciar_servico["y"], iniciar_servico["z"]))

            if distance < 10 then
                time = 1
                DrawMarker(37, iniciar_servico["x"], iniciar_servico["y"], iniciar_servico["z"], 0, 0, 0, 0, 0, 0, 1.00,
                    1.00, 1.00, 188, 70, 255, 100, 0, 0, 0, 1)

                if distance < 2 then

                    if IsControlJustPressed(0, 38) then

                        if vSERVER.permissao("Admin") then

                            inservico = true
                            blipCreating(posicoes[1].x, posicoes[1].y, posicoes[1].z)
                        end

                    end
                end

            end
        end
        Wait(time)
    end
end)
Citizen.CreateThread(function()

    while true do
        local time = 1000

        if inservico then

            drawTxt("EM SERVICO ", 4, 0.5, 0.1, 0.5, 250, 250, 100, 180)
            time = 1

            end
         Wait(time)
    end

end)
local n = 1


Citizen.CreateThread(function()

    while true do

        local time = 1000
        local ped = PlayerPedId()
        local coords = GetEntityCoords(ped)

        if inservico then

            local distance = #(vector3(coords[1], coords[2], coords[3]) -
                                 vector3(posicoes[n].x, posicoes[n].y, posicoes[n].z)) -- > FUNÇÃO CALCULANDO A COORDENADA DA ENTIDADE (PLA"Y"ER) ATÉ O LOCAL DE INICIAR O SERVIÇO

            if distance < 20 then
                time = 1

                if n == #posicoes then
                    DrawMarker(0, posicoes[n].x, posicoes[n].y, posicoes[n].z, 0, 0, 0, 0, 0, 0, 1.00, 1.00, 1.00, 210,
                        255, 0, 100, 0, 0, 0, 0)
                else

                    DrawMarker(21, posicoes[n].x, posicoes[n].y, posicoes[n].z, 0, 0, 0, 0, 0, 0, 1.00, 1.00, 1.00, 255,
                        6, 6, 100, 0, 0, 0, 1)
                end

                if distance < 2 then

                    if n == #posicoes then

                        drawTxt("~b~ULTIMO ", 4, 0.5, 0.93, 0.50, 250, 250, 250, 180)

                    else

                        drawTxt("aperte ~r~E ", 4, 0.5, 0.93, 0.50, 250, 250, 250, 180)

                    end

                    if IsControlJustPressed(0, 38) then

                        if vSERVER.consultarItem() then

                            vSERVER.pegarCigarro()

                            if n == #posicoes then

                                n = 1
                                vSERVER.darDinheiro()
                            else
                                n = n + 1

                                vSERVER.darDinheiro()

                            end

                            if blips then
                                RemoveBlip(blips)
                            end
                            --- remove o blip antigo

                            blipCreating(posicoes[n].x, posicoes[n].y, posicoes[n].z)
                        end

                      
                    end
                end
            end

        end

        Wait(time)
    end
end)





Citizen.CreateThread(function()

    while true do
        local time = 1000

        if inservico then
            if IsControlJustPressed(0, 167) then
                local ped = PlayerPedId()
                local coords = GetEntityCoords(ped)
                inservico = false
                n = 1

                if blips then
                    RemoveBlip(blips)
                end

            end

            time = 1
        end

        Wait(time)
    end

end)

---------------------FUNCOES-----------------------------------------COMANDOS--------------------------------------------------------------------------------------------------

function drawTxt(text, font, x, y, scale, r, g, b, a) -- > FUNÇÃO ABAIXO PRONTA FEITA PELO JAVA PARA QUE APAREÇA O DRAWTEXT
    SetTextFont(font)
    SetTextScale(scale, scale)
    SetTextColour(r, g, b, a)
    SetTextOutline()
    SetTextCentre(1)
    SetTextEntry("STRING")
    AddTextComponentString(text)
    DrawText(x, y)
end

function blipCreating(x, y, z)
    blips = AddBlipForCoord(x, y, z)
    SetBlipSprite(blips, 140)
    SetBlipColour(blips, 4)

    SetBlipScale(blips, 0.4)

    SetBlipAsShortRange(blips, false)
    SetBlipRoute(blips, true)
    BeginTextCommandSetBlipName("STRING")
    AddTextComponentString("Destino")
    EndTextCommandSetBlipName(blips)

end

RegisterCommand("comecarRota", function(source, args, rawCommand)

    local source = source
    local numero = args[1]

    rota = true

    vSERVER.darCigarro()

end)
