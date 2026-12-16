# ⚡ GameReady PC Doctor (v2.7)

<p align="center">
  <img src="https://img.shields.io/badge/Platform-Windows%2010%20%7C%2011-0078D6?style=for-the-badge&logo=windows&logoColor=white" alt="Windows"/>
  <img src="https://img.shields.io/badge/GPU%20Support-NVIDIA%20%7C%20AMD%20%7C%20Intel-76B900?style=for-the-badge" alt="Universal GPU"/>
  <img src="https://img.shields.io/badge/PowerShell-5.1%20%7C%207%2B-5391FE?style=for-the-badge&logo=powershell&logoColor=white" alt="PowerShell"/>
  <img src="https://img.shields.io/badge/Valorant%20%7C%20Deadlock%20%7C%20LoL-Pro--Play%20Optimizer-E11D48?style=for-the-badge" alt="Competitive Optimizers"/>
  <img src="https://img.shields.io/badge/WinGet-Post--Format%20Setup-10B981?style=for-the-badge" alt="WinGet Automation"/>
  <img src="https://img.shields.io/badge/UI-Native%20WPF%20XAML-6366F1?style=for-the-badge" alt="WPF UI"/>
</p>

O **GameReady PC Doctor** é uma suíte portátil profissional de código aberto (**100% nativa, Zero-Install**) para Windows 10 e 11 que audita gargalos profundos de hardware/sistema, otimiza latência de entrada e rede, oferece centrais competitivas dedicadas para **VALORANT**, **Deadlock (Source 2)**, **League of Legends** e **Riot Vanguard**, automatiza a instalação pós-formatação via **WinGet** e gera instantaneamente um **Laudo Técnico Profissional (HTML/PDF)** pronto para clientes e técnicos de informática.

---

## 🗂️ Visão Geral das 9 Abas & Módulos Integrados

### 1. 🚀 Diagnóstico Sob Medida por Peça & Sistema Operacional
- **Motor Dinâmico Peça-a-Peça (CPU, GPU, RAM, Disco `C:`, Windows e Chassi):** Ao abrir em qualquer computador, o script perfila automaticamente cada componente físico e gera cartões individuais com recomendações e otimizações em 1 clique (**⚡ Otimizar Tudo p/ Este PC**):
  - **Processador (CPU):** Identifica AMD Ryzen / X3D ou Intel Híbrida (P/E-Cores) e aplica *Quantum* `Win32PrioritySeparation = 0x26` + *Core Unparking* (`CPMINCORES = 100%`).
  - **Placa de Vídeo (GPU):** Configura prioridade **MMCSS Games** (`GPU Priority=8`, `Scheduling Category=High`) e ajusta por fabricante (**HAGS** para NVIDIA, desativação de **ULPS** anti-stutter em AMD Radeon, ou redução de transparências em vídeo integrado).
  - **Memória RAM:** Calibra `SvcHostSplitThresholdInKB` exatamente para a capacidade física instalada (`GB -> KB`) e restringe apps UWP em segundo plano em máquinas com `<= 16 GB`.
  - **Armazenamento (`C:`):** Diferencia **NVMe M.2 / SATA SSD** (desativa carimbo NTFS `LastAccess` e valida `TRIM`) de **HDD Mecânico** (mantém `SysMain` ativo para não degradar carregamentos).
  - **Sistema Operacional & Chassi:** Diferencia **Desktop vs Notebook Gamer**, calibra Modo de Jogo, GameDVR Off, Mira 1:1, bloqueio de upload P2P (`DeliveryOptimization = 0`) e desativação de `PCIe ASPM` na tomada.
- **Auditoria Técnica dos 8 Pilares Fundamentais:**
  - **Suporte Universal Multi-GPU (Resizable BAR / SAM):** Leitura direta de `BAR1` via `nvidia-smi` (NVIDIA) e registro para AMD SAM / Intel Arc.
- **Isolamento do Núcleo (VBS), Modo de Jogo & Mira 1:1:** Detecta impacto de virtualização na CPU (`Win32_DeviceGuard`) e desativa a aceleração não-linear do ponteiro do Windows (`MouseSpeed = 0`) com 1 clique para mira *raw input* em CS2, Valorant e Warzone.
- **Plano de Energia Desempenho Máximo:** Desbloqueia e ativa o esquema oculto *Ultimate Performance* (`e9a42b02-d5df-448d-aa00-03f14749eb61`).
- **Memória RAM, Armazenamento Físico (`C:`) & Monitor EDID (Hz):**
  - Verifica *Dual-Channel* vs *Single-Channel* e frequência XMP/DOCP/EXPO.
  - Mapeia a partição `C:` diretamente ao disco físico real (**NVMe M.2**, **SATA SSD** ou **HDD Mecânico**) e alerta caso haja menos de 15% de espaço livre.
  - Compara os Hz atuais do Windows com o máximo suportado pelo monitor via EDID, alertando se telas 144Hz/165Hz/240Hz estiverem travadas em 60 Hz.
- **Limpeza Universal de Shaders & Auditoria de Boot:** Esvazia caches gráficos obsoletos (NVIDIA `DXCache`/`GLCache`, AMD `DxCache`/`D3DCache`, Intel `ShaderCache`, `%TEMP%` e `CrashDumps`) e decodifica a chave binária `StartupApproved` separando programas **Habilitados** vs **Desabilitados** na inicialização.

### 2. 💡 Consultor de Hardware & Upgrades Personalizados
- Classifica automaticamente a máquina (*Alta Performance Gamer*, *Intermediário Gamer*, *PC Básico / Esports* ou *Setup de Entrada*) e gera recomendações priorizadas para aquele PC específico (2º pente de RAM, migração para NVMe, alerta térmico de pasta térmica da GPU, gargalo PCIe 3.0 x8, etc.).

### 3. ✅ Verificador de Sucesso (Score 0% a 100%)
- Checklist consolidado dos **7 pilares críticos de performance gamer**, calculando a pontuação percentual de otimização da máquina.

### 4. 🛡️ Riot Vanguard & Valorant Doctor (Diagnóstico Anti-Cheat 1-Clique)
- **TPM 2.0 (Erro VAN 9001) & Secure Boot UEFI (Erro VAN 9003):** Verifica presença e ativação com guias detalhados de BIOS para AMD (fTPM) e Intel (PTT).
- **Serviço VGC (Erros VAN 1067 / VAN 84):** Reparo em 1 clique para configurar o serviço `vgc` como **Automático** e iniciá-lo imediatamente.
- **Integridade de Boot & Assinatura de Drivers (Erros VAN 128 / VAN 57):** Reparo em 1 clique via `bcdedit` para desativar `testsigning` e `nointegritychecks`.

### 5. ⚔️ Central Competitiva — League of Legends (Summoner's Rift & Cliente)
- **Detecção Automática da Instalação & Região:** Localiza automaticamente o diretório do LoL via `RiotClientInstalls.json`, registro do Windows ou varredura de unidades, além da região configurada (`LeagueClientSettings.yaml`), oferecendo o botão **⚡ Otimizar Tudo p/ LoL (1 Clique)**.
- **Prioridade Alta de CPU & GPU Dedicada (`League of Legends.exe`):** Vincula `GpuPreference=2` no agendador DirectX do Windows e `CpuPriorityClass = 3` (*High Priority* em `Image File Execution Options`), evitando quedas de FPS em *teamfights* 5v5 no Barão/Ancião.
- **Clique Instantâneo (Sem FSO, High-DPI 1:1 & GameDVR Off):** Aplica `~ DISABLEDXMAXIMIZEDWINDOWEDMODE HIGHDPIAWARE` no executável da partida e desativa gravações em segundo plano do Xbox GameDVR, eliminando *input lag* no *kiting/orbwalking* e telas pretas no `Alt+Tab`.
- **Preset Gráfico Pro-Play Cirúrgico (`game.cfg` + Backup Reversível):** Desativa sombras (`ShadowQuality=0`), enfeites de mapa (`HideEyeCandy=1`, `ShowGodray=0`), V-Sync e Previsão de Movimento em Tela Cheia Exclusiva (`WindowMode=0`) **sem alterar seus atalhos, sensibilidade, áudio ou HUD**, criando backup automático (`game.cfg.gameready.bak`) restaurável em 1 clique.
- **League Client Ultra-Leve (`LCULocalPreferences.yaml`):** Ativa o Modo de Baixa Especificação e o fechamento automático dos processos Chromium (`LeagueClientUxRender.exe`) durante a partida, liberando até **1,5 GB de RAM** (com botão de retorno ao modo padrão).
- **Limpeza de WebCache CEF & Diagnóstico de Jitter:** Limpa com segurança `Saved\webcache` (corrigindo travamentos na Loja/Espólios e pós-jogo) + `Logs`, e mede o **Jitter médio em ms** entre pacotes para avaliar estabilidade de *kiting* e desvio de *skillshots*.

### 6. 🎯 Central Competitiva — VALORANT & Deadlock (Riot Unreal Engine + Valve Source 2)
Painel duplo com seletor instantâneo dedicado aos dois shooters competitivos, com botões independentes de **⚡ Otimizar Tudo em 1 Clique** e backups reversíveis (`.gameready.bak` sem travar arquivos como Somente Leitura):
- **Módulo VALORANT (128-Tick):**
  - **Auto-Detecção:** Localiza `VALORANT-Win64-Shipping.exe` (`RiotClientInstalls.json`, registro e drives `C:–G:`) e todos os perfis `GameUserSettings.ini` em `%LOCALAPPDATA%\VALORANT\Saved\Config`.
  - **Prioridade Alta de CPU & GPU Dedicada + Mira 1:1 (Sem FSO):** Vincula `GpuPreference=2`, `CpuPriorityClass=3`, `~ DISABLEDXMAXIMIZEDWINDOWEDMODE HIGHDPIAWARE` no binário Shipping e desliga Xbox GameDVR.
  - **Preset Radiante (`GameUserSettings.ini`):** Ajusta `ScalabilityGroups` competitivos (`0`), escala `100%`, `bUseVSync=False` e Tela Cheia Exclusiva preservando 100% da sensibilidade, mira e atalhos, com botão **↩️ Restaurar**.
  - **Estabilidade Vanguard & Riot Client Leve + Teste 128-Tick (7.8ms):** Garante `vgc` Automático, reduz prioridade do `RiotClientUxRender.exe` em fundo, limpa `Logs`/`Crashes`/`webcache` e mede se o Jitter cabe na janela sub-frame de **7.8ms (128-tick)**.
- **Módulo DEADLOCK (Valve Source 2 • AppID `1422450`):**
  - **Auto-Detecção Multi-Biblioteca Steam:** Lê `HKCU:\Software\Valve\Steam` e `libraryfolders.vdf` para achar `deadlock.exe`, `game\citadel\cfg\autoexec.cfg`, `shadercache\1422450` e `userdata\*\1422450\local\cfg\video.txt`.
  - **Prioridade Source 2 & Tracking 1:1:** Vincula GPU máxima, `CpuPriorityClass=3`, desativa FSO e ativa High-DPI 1:1 no `deadlock.exe`.
  - **Gerador `autoexec.cfg` & Otimizador `video.txt` (VAC-Safe):** Configura convars oficiais (`fps_max 0`, `engine_low_latency_sleep_after_client_tick true`, `rate 786432`, `cl_interp_ratio 1`) e desativa Motion Blur, V-Sync, Sombras, Bloom, Fog e SSAO ativando Low Latency (Reflex) com restauração em 1 clique.
  - **Limpeza de ShaderCache `1422450` & Opções Steam Sob Medida:** Limpa caches antigos e dumps `.mdmp` pós-patch e copia parâmetros `-novid +exec autoexec.cfg -threads <N>` calibrados para os núcleos reais da CPU.

### 7. 🌐 Rede & Ping Gamer (TCP/IP & DNS Competitivo)
- **Eliminação do Algoritmo de Nagle (`TcpAckFrequency=1` & `TCPNoDelay=1`):** Transmissão imediata de pacotes TCP sem retenção de buffer.
- **Desativação de Network Throttling:** Libera `NetworkThrottlingIndex = 0xFFFFFFFF` e `SystemResponsiveness = 0`.
- **DNS Gamer em 1 Clique & Diagnóstico de Ping:** Alternância rápida entre **Cloudflare (`1.1.1.1`)**, **Google (`8.8.8.8`)** e **DHCP**, medição de ping em tempo real e limpeza `Flush DNS` + `Winsock Reset`.

### 8. 🎯 Estimador Visual de FPS por Jogo (1080p, 1% Low & 1440p)
- Cruza o índice do modelo de CPU, GPU dedicada/integrada, Dual-Channel e otimizações ativas para estimar **Média 1080p**, **1% Low** e **Média 1440p** em 8 jogos (*Valorant, Deadlock, CS2, League of Legends, Fortnite, GTA V / FiveM, Warzone e Cyberpunk 2077*), exibindo também o ganho potencial (`+% FPS`) caso haja gargalos pendentes.

### 9. 📦 Central Pós-Formatação: Drivers, Runtimes & Apps Gamer (WinGet)
- **Verificação Instantânea de Runtimes Anti-Erro DLL:** Detecta se o **Visual C++ 2015–2022 (x64/x86)** e o **.NET Desktop Runtime 8.0** já estão instalados, prevenindo falhas de `VCRUNTIME140.dll` e `MSVCP140.dll` em PCs recém-formatados.
- **Assistente Oficial de Drivers por GPU & Windows Update:** Atalho inteligente adaptado à placa detectada (**NVIDIA App / GeForce Experience**, **AMD Software: Adrenalin Auto-Detect** ou **Intel Driver & Support Assistant**) + disparo automático de varredura de chipset/áudio/rede no Windows Update (`UsoClient StartScan`).
- **Instalação Silenciosa em Lote (15 Pacotes Oficiais WinGet):**
  - *Runtimes:* Visual C++ x64/x86, DirectX End-User Runtime e .NET Desktop Runtime 8.0.
  - *Launchers:* Steam, Epic Games, Ubisoft Connect, EA App, GOG Galaxy e Battle.net.
  - *Comunicação & Streaming:* Discord e OBS Studio.
  - *Utilitários & Telemetria:* MSI Afterburner (+ RivaTuner), HWiNFO e 7-Zip.
- Inclui seletores rápidos (*Marcar Essenciais*, *Marcar Todos*), modo de auditoria **Dry-Run** (pré-visualização dos comandos) e execução em janela dedicada para não travar a interface gráfica.

---

## 📄 Laudo Técnico Profissional (HTML / PDF) & Segurança

- **Gerar Laudo Técnico (`📄`):** Exporta com 1 clique um relatório executivo em HTML5 com layout de impressão A4 (`@media print`) contendo inventário completo (CPU, GPU + versão do driver + temperatura, placa-mãe, RAM, SSD, monitor e runtimes VC++), auditoria dos 7 pilares, conformidade Riot Vanguard, rede competitiva e tabela de FPS estimado.
- **Ponto de Restauração (`🛡️`) & Reinício Controlado:** Cria snapshot oficial do Windows (`Checkpoint-Computer`) antes de modificações e solicita confirmação opcional de reinício após aplicar ajustes profundos.

---

## 🚀 Como Executar

Não requer instalação de Python, Node.js ou dependências externas:

1. Baixe ou clone este repositório.
2. Dê um **duplo clique** em **[`Iniciar_Otimizador.bat`](./Iniciar_Otimizador.bat)**.
3. Confirme a permissão de Administrador (*UAC*) para liberar leitura de sensores, registro e BCD.

---

## 📚 Documentação Técnica & Estrutura do Repositório

| Arquivo | Descrição |
| :--- | :--- |
| [`Iniciar_Otimizador.bat`](./Iniciar_Otimizador.bat) | Launcher com auto-elevação UAC e inicialização limpa sem janela preta de fundo. |
| [`GameReady_Optimizer.ps1`](./GameReady_Optimizer.ps1) | Aplicação completa (interface declarativa WPF/XAML + motores de auditoria, otimização, pós-formatação e gerador de laudos). |
| [`docs/Manual_Tecnico_GameReady_PC_Doctor.pdf`](./docs/Manual_Tecnico_GameReady_PC_Doctor.pdf) | Especificação técnica oficial de arquitetura e engenharia do sistema em PDF (código-fonte HTML em [`docs/documentacao_tecnica_gameready.html`](./docs/documentacao_tecnica_gameready.html)). |
| [`LICENSE`](./LICENSE) | Licença Open Source MIT. |

---

Desenvolvido por **[Gabriel Lopes](https://github.com/gabs-1198)** • Distribuído sob a licença [MIT](./LICENSE).
