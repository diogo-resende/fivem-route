# FiveM Route Script

Script de rota/trabalho desenvolvido do zero em **Lua** para servidores **FiveM**, utilizando o framework **vRP**.

##  Sobre o projeto
Este script foi desenvolvido como **projeto final de um curso de FiveM**, onde o desafio era criar um sistema funcional do zero, aplicando conceitos de lógica, client/server e integração com vRP.

O sistema consiste em uma **rota sequencial**, onde o jogador percorre pontos definidos no mapa, consumindo itens e recebendo pagamento a cada etapa.

##  Funcionalidades
 Sistema de rotas com múltiplos pontos
 Blip com rota ativa no GPS
 Sistema de serviço (iniciar / finalizar)
 Verificação de permissão (vRP)
 Consumo de item durante a rota
 Pagamento em dinheiro a cada ponto
 Reinício automático da rota ao finalizar
 Cancelamento manual do serviço
 Markers e DrawText informativos

##  Permissões
 Apenas jogadores com a permissão configurada no servidor (ex: `Admin`) podem iniciar o serviço.

##  Itens utilizados
 `cigarette` – item necessário para executar a rota
 `dollars` – recompensa em dinheiro

##  Tecnologias utilizadas
 Lua
 FiveM
 vRP (Tunnel / Proxy)

##  Instalação
1. Coloque a pasta do script dentro da pasta `resources` do seu servidor
2. Adicione no `server.cfg`:
3. Certifique-se de que os itens utilizados existem no vRP
4. Reinicie o servidor
   
## Como usar
- Utilize o comando:
/comecarRota (plugin esta setado para permissão apenas de ''admin'')
- Vá até o ponto inicial e pressione **E**
- Siga os pontos marcados no GPS
- Para cancelar o serviço, pressione a tecla presente na tela

Desenvolvido por **Diogo Resende**

