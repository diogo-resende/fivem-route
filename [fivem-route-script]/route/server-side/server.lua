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
vCLIENT = Tunnel.getInterface("bearb")

function cRP.permissao(perm)

    return vRP.hasPermission(vRP.getUserId(source),perm)
    
end

function cRP.darDinheiro()

    local source = source 
   local user_id =vRP.getUserId(source)

 vRP.giveInventoryItem(user_id,"dollars",500,true)

end

function cRP.pegarCigarro()

    local source = source 
   local user_id =vRP.getUserId(source)

   vRP.tryGetInventoryItem(user_id,"cigarette",1,true)

end

function cRP.darCigarro()

    local source = source 
    local user_id =vRP.getUserId(source)
    vRP.giveInventoryItem(user_id,"cigarette",5,true)




end


function cRP.consultarItem()

    local source = source 
    local user_id =vRP.getUserId(source)



local consultItem = vRP.getInventoryItemAmount(user_id,"cigarette")
		if consultItem[1] > 0 then


           return true 

        else 

            TriggerClientEvent("Notify",source,"vermelho","Voce precisa ter cigarro.",5000)

              end
        end