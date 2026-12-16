<#
.SYNOPSIS
    GameReady PC Doctor - Otimizador, Verificador e Consultor de Upgrades para Jogos
    Compatível com Windows 10 e Windows 11 (PowerShell 5.1 e 7+)
    Autor: Gabriel Lopes (https://github.com/gabs-1198)
#>

Add-Type -AssemblyName PresentationFramework, PresentationCore, WindowsBase, System.Drawing

[xml]$xaml = @"
<Window xmlns="http://schemas.microsoft.com/winfx/2006/xaml/presentation"
        xmlns:x="http://schemas.microsoft.com/winfx/2006/xaml"
        Title="GameReady PC Doctor - Diagnóstico, Valorant, Deadlock, League of Legends, Pós-Formatação e Upgrades" 
        Height="870" Width="1290" 
        WindowStartupLocation="CenterScreen" 
        Background="#0F111A" 
        Foreground="#ECEFF4"
        FontFamily="Segoe UI"
        ResizeMode="CanResize">
    
    <Window.Resources>
        <Style TargetType="Button">
            <Setter Property="Background" Value="#4F46E5"/>
            <Setter Property="Foreground" Value="White"/>
            <Setter Property="FontWeight" Value="SemiBold"/>
            <Setter Property="FontSize" Value="13"/>
            <Setter Property="Padding" Value="14,8"/>
            <Setter Property="BorderThickness" Value="0"/>
            <Setter Property="Cursor" Value="Hand"/>
            <Setter Property="Template">
                <Setter.Value>
                    <ControlTemplate TargetType="Button">
                        <Border Background="{TemplateBinding Background}" CornerRadius="8" Padding="{TemplateBinding Padding}">
                            <ContentPresenter HorizontalAlignment="Center" VerticalAlignment="Center"/>
                        </Border>
                    </ControlTemplate>
                </Setter.Value>
            </Setter>
            <Style.Triggers>
                <Trigger Property="IsMouseOver" Value="True">
                    <Setter Property="Background" Value="#6366F1"/>
                </Trigger>
            </Style.Triggers>
        </Style>

        <Style TargetType="TabItem">
            <Setter Property="Background" Value="Transparent"/>
            <Setter Property="Foreground" Value="#94A3B8"/>
            <Setter Property="FontSize" Value="12"/>
            <Setter Property="FontWeight" Value="SemiBold"/>
            <Setter Property="Padding" Value="7,8"/>
            <Setter Property="Template">
                <Setter.Value>
                    <ControlTemplate TargetType="TabItem">
                        <Border Name="Border" Background="{TemplateBinding Background}" BorderThickness="0,0,0,3" BorderBrush="Transparent" Margin="0,0,2,0">
                            <ContentPresenter ContentSource="Header" Margin="{TemplateBinding Padding}"/>
                        </Border>
                        <ControlTemplate.Triggers>
                            <Trigger Property="IsSelected" Value="True">
                                <Setter Property="Foreground" Value="#38BDF8"/>
                                <Setter TargetName="Border" Property="BorderBrush" Value="#38BDF8"/>
                            </Trigger>
                            <Trigger Property="IsMouseOver" Value="True">
                                <Setter Property="Foreground" Value="#F8FAFC"/>
                            </Trigger>
                        </ControlTemplate.Triggers>
                    </ControlTemplate>
                </Setter.Value>
            </Setter>
        </Style>
    </Window.Resources>

    <Grid Margin="24">
        <Grid.RowDefinitions>
            <RowDefinition Height="Auto"/>
            <RowDefinition Height="Auto"/>
            <RowDefinition Height="*"/>
        </Grid.RowDefinitions>

        <!-- Top Header Banner -->
        <Border Grid.Row="0" Background="#1E2235" CornerRadius="12" Padding="20" Margin="0,0,0,18">
            <Grid>
                <Grid.ColumnDefinitions>
                    <ColumnDefinition Width="*"/>
                    <ColumnDefinition Width="Auto"/>
                </Grid.ColumnDefinitions>
                <StackPanel Grid.Column="0">
                    <StackPanel Orientation="Horizontal" Margin="0,0,0,6">
                        <TextBlock Text="⚡ GameReady PC Doctor" FontSize="24" FontWeight="Bold" Foreground="#38BDF8"/>
                        <Border Background="#10B981" CornerRadius="6" Padding="8,2" Margin="14,2,0,2">
                            <TextBlock Text="AI HARDWARE ADVISOR" FontSize="11" FontWeight="Bold" Foreground="#042F2E"/>
                        </Border>
                    </StackPanel>
                    <TextBlock Name="TxtSpecs" Text="Detectando componentes do hardware..." FontSize="13" Foreground="#94A3B8"/>
                </StackPanel>
                <StackPanel Grid.Column="1" Orientation="Horizontal">
                    <Button Name="BtnRestauracao" Content="🛡️ Ponto de Restauração" Background="#334155" Margin="0,0,10,0" Height="40" Padding="12,8"/>
                    <Button Name="BtnLaudo" Content="📄 Gerar Laudo Técnico" Background="#065F46" Margin="0,0,10,0" Height="40" Padding="12,8"/>
                    <Button Name="BtnReescanear" Content="🔄 Reexaminar PC" Background="#2A3048" Width="135" Height="40"/>
                </StackPanel>
            </Grid>
        </Border>

        <!-- Navigation Tabs -->
        <TabControl Grid.Row="2" Background="Transparent" BorderThickness="0">
            <!-- TAB 1: DIAGNÓSTICO POR PEÇA E OTIMIZADOR DE GARGALOS -->
            <TabItem Header="🚀 Diagnóstico">
                <ScrollViewer VerticalScrollBarVisibility="Auto" Margin="0,15,0,0">
                    <StackPanel>
                        <!-- Hero Banner: Diagnóstico Sob Medida por Peça & Sistema -->
                        <Border Background="#1E2235" CornerRadius="12" Padding="20" Margin="0,0,0,16">
                            <Grid>
                                <Grid.ColumnDefinitions>
                                    <ColumnDefinition Width="*"/>
                                    <ColumnDefinition Width="Auto"/>
                                </Grid.ColumnDefinitions>
                                <StackPanel Grid.Column="0" Margin="0,0,14,0">
                                    <StackPanel Orientation="Horizontal" Margin="0,0,0,6">
                                        <TextBlock Text="🧬 Diagnóstico Sob Medida — Peça por Peça &amp; Sistema" FontSize="18" FontWeight="Bold" Foreground="#38BDF8"/>
                                        <Border Background="#6366F1" CornerRadius="6" Padding="8,2" Margin="10,2,0,2">
                                            <TextBlock Text="AUTO-DETECÇÃO DE HARDWARE" FontSize="11" FontWeight="Bold" Foreground="White"/>
                                        </Border>
                                    </StackPanel>
                                    <TextBlock Name="TxtSpecProfileSummary" Text="Analisando CPU, GPU, Memória RAM, Disco C:, Chassi e Windows para gerar recomendações exatas..." FontSize="13" Foreground="#94A3B8" TextWrapping="Wrap"/>
                                </StackPanel>
                                <StackPanel Grid.Column="1" Orientation="Horizontal" VerticalAlignment="Center">
                                    <Button Name="BtnOptimizeAllSpecs" Content="⚡ Otimizar Tudo p/ Este PC (1 Clique)" Background="#10B981" Margin="0,0,10,0" Height="38"/>
                                    <Border Name="BadgeSpecOverall" Background="#334155" CornerRadius="8" Padding="14,8" VerticalAlignment="Center">
                                        <TextBlock Name="TxtBadgeSpecOverall" Text="ANALISANDO..." FontSize="12" FontWeight="Bold" Foreground="White"/>
                                    </Border>
                                </StackPanel>
                            </Grid>
                        </Border>

                        <!-- Dynamic Per-Component Optimization Cards -->
                        <UniformGrid Name="ContainerSpecOptimizations" Columns="2" VerticalAlignment="Top" Margin="0,0,0,10"/>

                        <!-- Section Header: Classic 8-Pillar Hardware & Windows Audit -->
                        <TextBlock Text="📊 Auditoria Técnica dos 8 Pilares Fundamentais" FontSize="15" FontWeight="Bold" Foreground="#E2E8F0" Margin="2,4,0,12"/>

                        <Grid>
                        <Grid.RowDefinitions>
                            <RowDefinition Height="Auto"/>
                            <RowDefinition Height="Auto"/>
                            <RowDefinition Height="Auto"/>
                            <RowDefinition Height="Auto"/>
                        </Grid.RowDefinitions>
                        <Grid.ColumnDefinitions>
                            <ColumnDefinition Width="*"/>
                            <ColumnDefinition Width="*"/>
                        </Grid.ColumnDefinitions>

                        <!-- Card 1: Resizable BAR -->
                        <Border Grid.Row="0" Grid.Column="0" Background="#1E2235" CornerRadius="12" Padding="18" Margin="0,0,10,14">
                            <StackPanel>
                                <Grid Margin="0,0,0,10">
                                    <TextBlock Text="🎮 Resizable BAR (GPU / ReBAR)" FontSize="16" FontWeight="Bold" Foreground="White"/>
                                    <Border Name="BadgeRebar" HorizontalAlignment="Right" Background="#334155" CornerRadius="6" Padding="8,3">
                                        <TextBlock Name="TxtBadgeRebar" Text="Checando..." FontSize="12" FontWeight="Bold" Foreground="White"/>
                                    </Border>
                                </Grid>
                                <TextBlock Name="TxtDescRebar" Text="Verificando se a CPU acessa toda a VRAM da GPU de uma só vez..." TextWrapping="Wrap" Foreground="#94A3B8" FontSize="12" Margin="0,0,0,14" Height="42"/>
                                <Button Name="BtnGuiaRebar" Content="📘 Como Ativar na BIOS" Background="#334155"/>
                            </StackPanel>
                        </Border>

                        <!-- Card 2: VBS / Isolamento de Núcleo -->
                        <Border Grid.Row="0" Grid.Column="1" Background="#1E2235" CornerRadius="12" Padding="18" Margin="10,0,0,14">
                            <StackPanel>
                                <Grid Margin="0,0,0,10">
                                    <TextBlock Text="🛡️ Isolamento do Núcleo (VBS)" FontSize="16" FontWeight="Bold" Foreground="White"/>
                                    <Border Name="BadgeVbs" HorizontalAlignment="Right" Background="#334155" CornerRadius="6" Padding="8,3">
                                        <TextBlock Name="TxtBadgeVbs" Text="Checando..." FontSize="12" FontWeight="Bold" Foreground="White"/>
                                    </Border>
                                </Grid>
                                <TextBlock Name="TxtDescVbs" Text="Verificando se o hipervisor do Windows está reduzindo a taxa de quadros (1% lows)..." TextWrapping="Wrap" Foreground="#94A3B8" FontSize="12" Margin="0,0,0,14" Height="42"/>
                                <Button Name="BtnAbrirVbs" Content="⚙️ Abrir Configuração do Windows" Background="#334155"/>
                            </StackPanel>
                        </Border>

                        <!-- Card 3: Memória RAM (XMP / DOCP) -->
                        <Border Grid.Row="1" Grid.Column="0" Background="#1E2235" CornerRadius="12" Padding="18" Margin="0,0,10,14">
                            <StackPanel>
                                <Grid Margin="0,0,0,10">
                                    <TextBlock Text="⚡ Frequência da RAM (XMP/EXPO)" FontSize="16" FontWeight="Bold" Foreground="White"/>
                                    <Border Name="BadgeRam" HorizontalAlignment="Right" Background="#334155" CornerRadius="6" Padding="8,3">
                                        <TextBlock Name="TxtBadgeRam" Text="Checando..." FontSize="12" FontWeight="Bold" Foreground="White"/>
                                    </Border>
                                </Grid>
                                <TextBlock Name="TxtDescRam" Text="Verificando velocidade dos pentes e modo Dual-Channel..." TextWrapping="Wrap" Foreground="#94A3B8" FontSize="12" Margin="0,0,0,14" Height="42"/>
                                <Button Name="BtnInfoRam" Content="🔍 Detalhes dos Módulos" Background="#334155"/>
                            </StackPanel>
                        </Border>

                        <!-- Card 4: Plano de Energia -->
                        <Border Grid.Row="1" Grid.Column="1" Background="#1E2235" CornerRadius="12" Padding="18" Margin="10,0,0,14">
                            <StackPanel>
                                <Grid Margin="0,0,0,10">
                                    <TextBlock Text="🔋 Plano de Energia do Sistema" FontSize="16" FontWeight="Bold" Foreground="White"/>
                                    <Border Name="BadgePower" HorizontalAlignment="Right" Background="#334155" CornerRadius="6" Padding="8,3">
                                        <TextBlock Name="TxtBadgePower" Text="Checando..." FontSize="12" FontWeight="Bold" Foreground="White"/>
                                    </Border>
                                </Grid>
                                <TextBlock Name="TxtDescPower" Text="Verificando se os núcleos do processador operam sem atraso de transição..." TextWrapping="Wrap" Foreground="#94A3B8" FontSize="12" Margin="0,0,0,14" Height="42"/>
                                <Button Name="BtnAtivarPower" Content="⚡ Ativar Desempenho Máximo" Background="#10B981"/>
                            </StackPanel>
                        </Border>

                        <!-- Card 5: Limpeza de Shaders e Lixo -->
                        <Border Grid.Row="2" Grid.Column="0" Background="#1E2235" CornerRadius="12" Padding="18" Margin="0,0,10,14">
                            <StackPanel>
                                <Grid Margin="0,0,0,10">
                                    <TextBlock Text="🧹 Limpeza de Shaders &amp; Caches" FontSize="16" FontWeight="Bold" Foreground="White"/>
                                    <Border Name="BadgeLixo" HorizontalAlignment="Right" Background="#334155" CornerRadius="6" Padding="8,3">
                                        <TextBlock Name="TxtBadgeLixo" Text="Calculando..." FontSize="12" FontWeight="Bold" Foreground="White"/>
                                    </Border>
                                </Grid>
                                <TextBlock Name="TxtDescLixo" Text="Analisando shaders obsoletos (DXCache), sobras de apps e relatórios mortos..." TextWrapping="Wrap" Foreground="#94A3B8" FontSize="12" Margin="0,0,0,14" Height="42"/>
                                <Button Name="BtnLimparTudo" Content="🧹 Limpar Caches com Segurança" Background="#4F46E5"/>
                            </StackPanel>
                        </Border>

                        <!-- Card 6: Inicialização Automática -->
                        <Border Grid.Row="2" Grid.Column="1" Background="#1E2235" CornerRadius="12" Padding="18" Margin="10,0,0,14">
                            <StackPanel>
                                <Grid Margin="0,0,0,10">
                                    <TextBlock Text="🚀 Inicialização &amp; Segundo Plano" FontSize="16" FontWeight="Bold" Foreground="White"/>
                                    <Border Name="BadgeStartup" HorizontalAlignment="Right" Background="#334155" CornerRadius="6" Padding="8,3">
                                        <TextBlock Name="TxtBadgeStartup" Text="Checando..." FontSize="12" FontWeight="Bold" Foreground="White"/>
                                    </Border>
                                </Grid>
                                <TextBlock Name="TxtDescStartup" Text="Verificando quantos aplicativos estão habilitados e desabilitados no boot..." TextWrapping="Wrap" Foreground="#94A3B8" FontSize="12" Margin="0,0,0,14" MinHeight="42"/>
                                <Button Name="BtnGerenciadorTarefas" Content="⚡ Ver Lista &amp; Ajustar Inicialização" Background="#334155"/>
                            </StackPanel>
                        </Border>

                        <!-- Card 7: Monitor & Taxa de Atualização -->
                        <Border Grid.Row="3" Grid.Column="0" Background="#1E2235" CornerRadius="12" Padding="18" Margin="0,0,10,0">
                            <StackPanel>
                                <Grid Margin="0,0,0,10">
                                    <TextBlock Text="🖥️ Taxa de Atualização do Monitor" FontSize="16" FontWeight="Bold" Foreground="White"/>
                                    <Border Name="BadgeMonitor" HorizontalAlignment="Right" Background="#334155" CornerRadius="6" Padding="8,3">
                                        <TextBlock Name="TxtBadgeMonitor" Text="Checando..." FontSize="12" FontWeight="Bold" Foreground="White"/>
                                    </Border>
                                </Grid>
                                <TextBlock Name="TxtDescMonitor" Text="Verificando se o monitor gamer está travado em 60 Hz no Windows..." TextWrapping="Wrap" Foreground="#94A3B8" FontSize="12" Margin="0,0,0,14" Height="42"/>
                                <Button Name="BtnAjustarMonitor" Content="⚙️ Abrir Configurações de Tela" Background="#334155"/>
                            </StackPanel>
                        </Border>

                        <!-- Card 8: Modo de Jogo e Otimizações de Latência -->
                        <Border Grid.Row="3" Grid.Column="1" Background="#1E2235" CornerRadius="12" Padding="18" Margin="10,0,0,0">
                            <StackPanel>
                                <Grid Margin="0,0,0,10">
                                    <TextBlock Text="🎮 Modo de Jogo &amp; Precisão 1:1" FontSize="16" FontWeight="Bold" Foreground="White"/>
                                    <Border Name="BadgeGameMode" HorizontalAlignment="Right" Background="#334155" CornerRadius="6" Padding="8,3">
                                        <TextBlock Name="TxtBadgeGameMode" Text="Checando..." FontSize="12" FontWeight="Bold" Foreground="White"/>
                                    </Border>
                                </Grid>
                                <TextBlock Name="TxtDescGameMode" Text="Verificando se o Modo de Jogo está ativo e aceleração do mouse desativada..." TextWrapping="Wrap" Foreground="#94A3B8" FontSize="12" Margin="0,0,0,14" Height="42"/>
                                <Grid>
                                    <Grid.ColumnDefinitions>
                                        <ColumnDefinition Width="*"/>
                                        <ColumnDefinition Width="*"/>
                                    </Grid.ColumnDefinitions>
                                    <Button Grid.Column="0" Name="BtnConfigGameMode" Content="🎮 Modo de Jogo" Background="#334155" Margin="0,0,5,0"/>
                                    <Button Grid.Column="1" Name="BtnMouseFix" Content="🎯 Mira 1:1 (Mouse)" Background="#334155" Margin="5,0,0,0"/>
                                </Grid>
                            </StackPanel>
                        </Border>
                    </Grid>
                    </StackPanel>
                </ScrollViewer>
            </TabItem>

            <!-- TAB 2: CONSULTOR DE UPGRADES E AVALIAÇÃO INDIVIDUAL -->
            <TabItem Header="💡 Upgrades">
                <ScrollViewer VerticalScrollBarVisibility="Auto" Margin="0,15,0,0">
                    <StackPanel>
                        <!-- Perfil e Nível de Hardware -->
                        <Border Background="#1E2235" CornerRadius="12" Padding="20" Margin="0,0,0,18">
                            <Grid>
                                <Grid.ColumnDefinitions>
                                    <ColumnDefinition Width="*"/>
                                    <ColumnDefinition Width="Auto"/>
                                </Grid.ColumnDefinitions>
                                <StackPanel Grid.Column="0">
                                    <TextBlock Text="Perfil Individual deste Computador" FontSize="18" FontWeight="Bold" Foreground="White" Margin="0,0,0,6"/>
                                    <TextBlock Name="TxtNivelHardware" Text="Avaliando equilíbrio entre CPU, GPU, Memória e Armazenamento..." FontSize="13" Foreground="#94A3B8"/>
                                </StackPanel>
                                <Border Grid.Column="1" Name="BadgeTierHardware" Background="#6366F1" CornerRadius="8" Padding="16,8">
                                    <TextBlock Name="TxtTierHardware" Text="ANALISANDO..." FontSize="13" FontWeight="Bold" Foreground="White"/>
                                </Border>
                            </Grid>
                        </Border>

                        <TextBlock Text="🎯 O que este computador precisa para atingir a melhor performance possível:" FontSize="15" FontWeight="Bold" Foreground="#38BDF8" Margin="0,0,0,14"/>
                        <StackPanel Name="ContainerRecomendacoes"/>
                    </StackPanel>
                </ScrollViewer>
            </TabItem>

            <!-- TAB 3: VERIFICADOR DE SUCESSO -->
            <TabItem Header="✅ Checklist">
                <ScrollViewer VerticalScrollBarVisibility="Auto" Margin="0,15,0,0">
                    <StackPanel>
                        <!-- Score Header Card -->
                        <Border Background="#1E2235" CornerRadius="12" Padding="24" Margin="0,0,0,18">
                            <Grid>
                                <Grid.ColumnDefinitions>
                                    <ColumnDefinition Width="*"/>
                                    <ColumnDefinition Width="Auto"/>
                                </Grid.ColumnDefinitions>
                                <StackPanel Grid.Column="0">
                                    <TextBlock Text="Status Geral de Otimização" FontSize="20" FontWeight="Bold" Foreground="White" Margin="0,0,0,6"/>
                                    <TextBlock Name="TxtScoreGeral" Text="Calculando pontuação do seu computador..." FontSize="14" Foreground="#94A3B8"/>
                                </StackPanel>
                                <Border Grid.Column="1" Name="BadgeScoreGeral" Background="#10B981" CornerRadius="8" Padding="16,8">
                                    <TextBlock Name="TxtScoreNumero" Text="100%" FontSize="20" FontWeight="Bold" Foreground="#042F2E"/>
                                </Border>
                            </Grid>
                        </Border>

                        <!-- Checklist Items Container -->
                        <StackPanel Name="ContainerChecklist"/>
                    </StackPanel>
                </ScrollViewer>
            </TabItem>

            <!-- TAB 4: RIOT VANGUARD & VALORANT DOCTOR -->
            <TabItem Header="🛡️ Riot Vanguard">
                <ScrollViewer VerticalScrollBarVisibility="Auto" Margin="0,15,0,0">
                    <StackPanel>
                        <!-- Top Header Banner for Vanguard -->
                        <Border Background="#1E2235" CornerRadius="12" Padding="20" Margin="0,0,0,18">
                            <Grid>
                                <Grid.ColumnDefinitions>
                                    <ColumnDefinition Width="*"/>
                                    <ColumnDefinition Width="Auto"/>
                                </Grid.ColumnDefinitions>
                                <StackPanel Grid.Column="0">
                                    <StackPanel Orientation="Horizontal" Margin="0,0,0,6">
                                        <TextBlock Text="🛡️ Auditoria de Compatibilidade Riot Vanguard" FontSize="18" FontWeight="Bold" Foreground="#38BDF8"/>
                                        <Border Background="#EF4444" CornerRadius="6" Padding="8,2" Margin="10,2,0,2">
                                            <TextBlock Text="VALORANT &amp; LOL" FontSize="11" FontWeight="Bold" Foreground="White"/>
                                        </Border>
                                    </StackPanel>
                                    <TextBlock Name="TxtVanguardOverall" Text="Analisando requisitos do anti-cheat de kernel da Riot Games..." FontSize="13" Foreground="#94A3B8"/>
                                </StackPanel>
                                <Border Grid.Column="1" Name="BadgeVanguardOverall" Background="#10B981" CornerRadius="8" Padding="16,8">
                                    <TextBlock Name="TxtBadgeVanguardOverall" Text="COMPATÍVEL" FontSize="13" FontWeight="Bold" Foreground="#042F2E"/>
                                </Border>
                            </Grid>
                        </Border>

                        <!-- Vanguard Grid Cards -->
                        <Grid>
                            <Grid.RowDefinitions>
                                <RowDefinition Height="Auto"/>
                                <RowDefinition Height="Auto"/>
                            </Grid.RowDefinitions>
                            <Grid.ColumnDefinitions>
                                <ColumnDefinition Width="*"/>
                                <ColumnDefinition Width="*"/>
                            </Grid.ColumnDefinitions>

                            <!-- Card 1: TPM 2.0 -->
                            <Border Grid.Row="0" Grid.Column="0" Background="#1E2235" CornerRadius="12" Padding="18" Margin="0,0,10,14">
                                <StackPanel>
                                    <Grid Margin="0,0,0,10">
                                        <TextBlock Text="🔒 TPM 2.0 (Erro VAN 9001)" FontSize="15" FontWeight="Bold" Foreground="White"/>
                                        <Border Name="BadgeTpm" HorizontalAlignment="Right" Background="#334155" CornerRadius="6" Padding="8,3">
                                            <TextBlock Name="TxtBadgeTpm" Text="Checando..." FontSize="12" FontWeight="Bold" Foreground="White"/>
                                        </Border>
                                    </Grid>
                                    <TextBlock Name="TxtDescTpm" Text="O Valorant e o LoL no Windows 11 exigem o chip de segurança TPM 2.0 ativo na BIOS." TextWrapping="Wrap" Foreground="#94A3B8" FontSize="12" Margin="0,0,0,14" Height="42"/>
                                    <Button Name="BtnGuiaTpm" Content="📘 Como Ativar TPM na BIOS" Background="#334155"/>
                                </StackPanel>
                            </Border>

                            <!-- Card 2: Secure Boot -->
                            <Border Grid.Row="0" Grid.Column="1" Background="#1E2235" CornerRadius="12" Padding="18" Margin="10,0,0,14">
                                <StackPanel>
                                    <Grid Margin="0,0,0,10">
                                        <TextBlock Text="🛡️ Secure Boot (Erro VAN 9003)" FontSize="15" FontWeight="Bold" Foreground="White"/>
                                        <Border Name="BadgeSecureBoot" HorizontalAlignment="Right" Background="#334155" CornerRadius="6" Padding="8,3">
                                            <TextBlock Name="TxtBadgeSecureBoot" Text="Checando..." FontSize="12" FontWeight="Bold" Foreground="White"/>
                                        </Border>
                                    </Grid>
                                    <TextBlock Name="TxtDescSecureBoot" Text="A Inicialização Segura impede que cheats se instalem antes do Windows iniciar." TextWrapping="Wrap" Foreground="#94A3B8" FontSize="12" Margin="0,0,0,14" Height="42"/>
                                    <Button Name="BtnGuiaSecureBoot" Content="📘 Como Ativar Secure Boot" Background="#334155"/>
                                </StackPanel>
                            </Border>

                            <!-- Card 3: Serviço VGC -->
                            <Border Grid.Row="1" Grid.Column="0" Background="#1E2235" CornerRadius="12" Padding="18" Margin="0,0,10,0">
                                <StackPanel>
                                    <Grid Margin="0,0,0,10">
                                        <TextBlock Text="⚙️ Serviço VGC (Erro VAN 1067 / 84)" FontSize="15" FontWeight="Bold" Foreground="White"/>
                                        <Border Name="BadgeVgc" HorizontalAlignment="Right" Background="#334155" CornerRadius="6" Padding="8,3">
                                            <TextBlock Name="TxtBadgeVgc" Text="Checando..." FontSize="12" FontWeight="Bold" Foreground="White"/>
                                        </Border>
                                    </Grid>
                                    <TextBlock Name="TxtDescVgc" Text="O serviço de sistema do Vanguard deve iniciar automaticamente com o Windows." TextWrapping="Wrap" Foreground="#94A3B8" FontSize="12" Margin="0,0,0,14" Height="42"/>
                                    <Button Name="BtnFixVgc" Content="⚡ Configurar VGC como Automático" Background="#10B981"/>
                                </StackPanel>
                            </Border>

                            <!-- Card 4: Integridade do Windows (Testsigning) -->
                            <Border Grid.Row="1" Grid.Column="1" Background="#1E2235" CornerRadius="12" Padding="18" Margin="10,0,0,0">
                                <StackPanel>
                                    <Grid Margin="0,0,0,10">
                                        <TextBlock Text="📜 Assinatura de Drivers (Erro VAN 128)" FontSize="15" FontWeight="Bold" Foreground="White"/>
                                        <Border Name="BadgeTestSigning" HorizontalAlignment="Right" Background="#334155" CornerRadius="6" Padding="8,3">
                                            <TextBlock Name="TxtBadgeTestSigning" Text="Checando..." FontSize="12" FontWeight="Bold" Foreground="White"/>
                                        </Border>
                                    </Grid>
                                    <TextBlock Name="TxtDescTestSigning" Text="Verificando se o modo de testes de drivers não assinados está desligado." TextWrapping="Wrap" Foreground="#94A3B8" FontSize="12" Margin="0,0,0,14" Height="42"/>
                                    <Button Name="BtnFixIntegrity" Content="⚡ Reparar Integridade do Boot" Background="#334155"/>
                                </StackPanel>
                            </Border>
                        </Grid>
                    </StackPanel>
                </ScrollViewer>
            </TabItem>

            <!-- TAB: LEAGUE OF LEGENDS OPTIMIZER -->
            <TabItem Header="⚔️ League of Legends">
                <ScrollViewer VerticalScrollBarVisibility="Auto" Margin="0,15,0,0">
                    <StackPanel>
                        <!-- Top Header Banner for League of Legends -->
                        <Border Background="#1E2235" CornerRadius="12" Padding="20" Margin="0,0,0,16">
                            <Grid>
                                <Grid.ColumnDefinitions>
                                    <ColumnDefinition Width="*"/>
                                    <ColumnDefinition Width="Auto"/>
                                </Grid.ColumnDefinitions>
                                <StackPanel Grid.Column="0" Margin="0,0,14,0">
                                    <StackPanel Orientation="Horizontal" Margin="0,0,0,6">
                                        <TextBlock Text="⚔️ Central de Otimização Competitiva — League of Legends" FontSize="18" FontWeight="Bold" Foreground="#38BDF8"/>
                                        <Border Background="#C89B3C" CornerRadius="6" Padding="8,2" Margin="10,2,0,2">
                                            <TextBlock Text="SUMMONER'S RIFT &amp; CLIENTE" FontSize="11" FontWeight="Bold" Foreground="#0F111A"/>
                                        </Border>
                                    </StackPanel>
                                    <TextBlock Name="TxtLolOverall" Text="Localizando diretório de instalação do League of Legends e auditando configurações..." FontSize="13" Foreground="#94A3B8" TextWrapping="Wrap"/>
                                </StackPanel>
                                <StackPanel Grid.Column="1" Orientation="Horizontal" VerticalAlignment="Center">
                                    <Button Name="BtnLolOptimizeAll" Content="⚡ Otimizar Tudo p/ LoL (1 Clique)" Background="#10B981" Margin="0,0,10,0" Height="38"/>
                                    <Border Name="BadgeLolOverall" Background="#334155" CornerRadius="8" Padding="14,8" VerticalAlignment="Center">
                                        <TextBlock Name="TxtBadgeLolOverall" Text="ANALISANDO..." FontSize="12" FontWeight="Bold" Foreground="White"/>
                                    </Border>
                                </StackPanel>
                            </Grid>
                        </Border>

                        <!-- 6 Optimization Cards Grid (3x2) -->
                        <Grid>
                            <Grid.RowDefinitions>
                                <RowDefinition Height="Auto"/>
                                <RowDefinition Height="Auto"/>
                                <RowDefinition Height="Auto"/>
                            </Grid.RowDefinitions>
                            <Grid.ColumnDefinitions>
                                <ColumnDefinition Width="*"/>
                                <ColumnDefinition Width="*"/>
                            </Grid.ColumnDefinitions>

                            <!-- Card 1: GPU High Performance & CPU High Priority -->
                            <Border Grid.Row="0" Grid.Column="0" Background="#1E2235" CornerRadius="12" Padding="18" Margin="0,0,10,14">
                                <StackPanel>
                                    <Grid Margin="0,0,0,10">
                                        <TextBlock Text="🖥️ Prioridade Alta de CPU &amp; GPU Dedicada" FontSize="15" FontWeight="Bold" Foreground="White"/>
                                        <Border Name="BadgeLolGpuCpu" HorizontalAlignment="Right" Background="#334155" CornerRadius="6" Padding="8,3">
                                            <TextBlock Name="TxtBadgeLolGpuCpu" Text="Checando..." FontSize="11" FontWeight="Bold" Foreground="White"/>
                                        </Border>
                                    </Grid>
                                    <TextBlock Name="TxtDescLolGpuCpu" Text="O LoL é altamente dependente de Single-Core nas teamfights 5v5. Vincular GPU dedicada e prioridade alta de CPU evita quedas no Barão/Ancião." TextWrapping="Wrap" Foreground="#94A3B8" FontSize="12" Margin="0,0,0,14" MinHeight="44"/>
                                    <Button Name="BtnLolGpuCpu" Content="⚡ Vincular GPU Máxima &amp; Prioridade Alta" Background="#10B981"/>
                                </StackPanel>
                            </Border>

                            <!-- Card 2: Fullscreen Optimizations (FSO), High-DPI & GameDVR -->
                            <Border Grid.Row="0" Grid.Column="1" Background="#1E2235" CornerRadius="12" Padding="18" Margin="10,0,0,14">
                                <StackPanel>
                                    <Grid Margin="0,0,0,10">
                                        <TextBlock Text="🎯 Clique Instantâneo (Sem FSO, DPI &amp; GameDVR)" FontSize="15" FontWeight="Bold" Foreground="White"/>
                                        <Border Name="BadgeLolInput" HorizontalAlignment="Right" Background="#334155" CornerRadius="6" Padding="8,3">
                                            <TextBlock Name="TxtBadgeLolInput" Text="Checando..." FontSize="11" FontWeight="Bold" Foreground="White"/>
                                        </Border>
                                    </Grid>
                                    <TextBlock Name="TxtDescLolInput" Text="Desativa Otimizações de Tela Cheia (DWM), aplica escala nativa High-DPI no executável do jogo e desliga gravações em segundo plano (GameDVR)." TextWrapping="Wrap" Foreground="#94A3B8" FontSize="12" Margin="0,0,0,14" MinHeight="44"/>
                                    <Button Name="BtnLolInput" Content="🎯 Eliminar Input Lag de Tela Cheia &amp; DVR" Background="#10B981"/>
                                </StackPanel>
                            </Border>

                            <!-- Card 3: Competitive Pro-Play game.cfg Preset + Backup -->
                            <Border Grid.Row="1" Grid.Column="0" Background="#1E2235" CornerRadius="12" Padding="18" Margin="0,0,10,14">
                                <StackPanel>
                                    <Grid Margin="0,0,0,10">
                                        <TextBlock Text="⚔️ Preset Gráfico Competitivo (game.cfg)" FontSize="15" FontWeight="Bold" Foreground="White"/>
                                        <Border Name="BadgeLolCfg" HorizontalAlignment="Right" Background="#334155" CornerRadius="6" Padding="8,3">
                                            <TextBlock Name="TxtBadgeLolCfg" Text="Checando..." FontSize="11" FontWeight="Bold" Foreground="White"/>
                                        </Border>
                                    </Grid>
                                    <TextBlock Name="TxtDescLolCfg" Text="Desliga sombras pesadas, enfeites visuais do mapa (Eye Candy/Godrays), V-Sync e Previsão de Movimento sem alterar seus atalhos, áudio ou câmera." TextWrapping="Wrap" Foreground="#94A3B8" FontSize="12" Margin="0,0,0,14" MinHeight="44"/>
                                    <Grid>
                                        <Grid.ColumnDefinitions>
                                            <ColumnDefinition Width="2*"/>
                                            <ColumnDefinition Width="*"/>
                                        </Grid.ColumnDefinitions>
                                        <Button Grid.Column="0" Name="BtnLolApplyCfg" Content="⚔️ Aplicar Preset Pro-Play" Background="#4F46E5" Margin="0,0,5,0"/>
                                        <Button Grid.Column="1" Name="BtnLolRestoreCfg" Content="↩️ Restaurar" Background="#334155" Margin="5,0,0,0"/>
                                    </Grid>
                                </StackPanel>
                            </Border>

                            <!-- Card 4: Riot / League Client Low-Spec & Close During Match -->
                            <Border Grid.Row="1" Grid.Column="1" Background="#1E2235" CornerRadius="12" Padding="18" Margin="10,0,0,14">
                                <StackPanel>
                                    <Grid Margin="0,0,0,10">
                                        <TextBlock Text="🚀 Otimização do League Client (CEF / RAM)" FontSize="15" FontWeight="Bold" Foreground="White"/>
                                        <Border Name="BadgeLolClient" HorizontalAlignment="Right" Background="#334155" CornerRadius="6" Padding="8,3">
                                            <TextBlock Name="TxtBadgeLolClient" Text="Checando..." FontSize="11" FontWeight="Bold" Foreground="White"/>
                                        </Border>
                                    </Grid>
                                    <TextBlock Name="TxtDescLolClient" Text="Os processos LeagueClientUxRender consomem até 1.5 GB de RAM durante a partida. Ativar o Modo Leve libera CPU e memória para o jogo." TextWrapping="Wrap" Foreground="#94A3B8" FontSize="12" Margin="0,0,0,14" MinHeight="44"/>
                                    <Grid>
                                        <Grid.ColumnDefinitions>
                                            <ColumnDefinition Width="2*"/>
                                            <ColumnDefinition Width="*"/>
                                        </Grid.ColumnDefinitions>
                                        <Button Grid.Column="0" Name="BtnLolClientFast" Content="🚀 Ativar Cliente Ultra-Leve" Background="#4F46E5" Margin="0,0,5,0"/>
                                        <Button Grid.Column="1" Name="BtnLolClientNormal" Content="Padrão" Background="#334155" Margin="5,0,0,0"/>
                                    </Grid>
                                </StackPanel>
                            </Border>

                            <!-- Card 5: WebCache & Logs Cleanup -->
                            <Border Grid.Row="2" Grid.Column="0" Background="#1E2235" CornerRadius="12" Padding="18" Margin="0,0,10,0">
                                <StackPanel>
                                    <Grid Margin="0,0,0,10">
                                        <TextBlock Text="🧹 Limpeza de WebCache (Loja/Espólios) &amp; Logs" FontSize="15" FontWeight="Bold" Foreground="White"/>
                                        <Border Name="BadgeLolCache" HorizontalAlignment="Right" Background="#334155" CornerRadius="6" Padding="8,3">
                                            <TextBlock Name="TxtBadgeLolCache" Text="Calculando..." FontSize="11" FontWeight="Bold" Foreground="White"/>
                                        </Border>
                                    </Grid>
                                    <TextBlock Name="TxtDescLolCache" Text="Corrige cliente travando na tela de Espólios, Loja lenta, tela preta pós-jogo e libera espaço ocupado por logs antigos de partidas e crashes." TextWrapping="Wrap" Foreground="#94A3B8" FontSize="12" Margin="0,0,0,14" MinHeight="44"/>
                                    <Grid>
                                        <Grid.ColumnDefinitions>
                                            <ColumnDefinition Width="2*"/>
                                            <ColumnDefinition Width="*"/>
                                        </Grid.ColumnDefinitions>
                                        <Button Grid.Column="0" Name="BtnLolCleanCache" Content="🧹 Limpar WebCache &amp; Logs" Background="#4F46E5" Margin="0,0,5,0"/>
                                        <Button Grid.Column="1" Name="BtnLolOpenFolder" Content="📂 Pasta LoL" Background="#334155" Margin="5,0,0,0"/>
                                    </Grid>
                                </StackPanel>
                            </Border>

                                    <!-- Card 6: Jitter & Kiting Stability Diagnostic -->
                            <Border Grid.Row="2" Grid.Column="1" Background="#1E2235" CornerRadius="12" Padding="18" Margin="10,0,0,0">
                                <StackPanel>
                                    <Grid Margin="0,0,0,10">
                                        <TextBlock Text="📡 Diagnóstico de Jitter &amp; Kiting (Ranked)" FontSize="15" FontWeight="Bold" Foreground="White"/>
                                        <Border Name="BadgeLolJitter" HorizontalAlignment="Right" Background="#334155" CornerRadius="6" Padding="8,3">
                                            <TextBlock Name="TxtBadgeLolJitter" Text="Pronto" FontSize="11" FontWeight="Bold" Foreground="White"/>
                                        </Border>
                                    </Grid>
                                    <TextBlock Name="TxtDescLolJitter" Text="No LoL, a oscilação entre pacotes (Jitter) trava o kiting/orbwalking e atrasa desvios de skillshots mesmo quando o ping médio parece baixo." TextWrapping="Wrap" Foreground="#94A3B8" FontSize="12" Margin="0,0,0,14" MinHeight="44"/>
                                    <Button Name="BtnLolTestJitter" Content="📡 Medir Ping, Jitter &amp; Perda de Pacotes" Background="#10B981"/>
                                </StackPanel>
                            </Border>
                        </Grid>
                    </StackPanel>
                </ScrollViewer>
            </TabItem>

            <!-- TAB VALORANT & DEADLOCK COMPETITIVE OPTIMIZER -->
            <TabItem Header="🎯 Valorant &amp; Deadlock">
                <ScrollViewer VerticalScrollBarVisibility="Auto" Margin="0,15,0,0">
                    <StackPanel>
                        <!-- Sub-Navigation Pill Selector -->
                        <Border Background="#181C2E" CornerRadius="10" Padding="8" Margin="0,0,0,14">
                            <Grid>
                                <Grid.ColumnDefinitions>
                                    <ColumnDefinition Width="*"/>
                                    <ColumnDefinition Width="*"/>
                                </Grid.ColumnDefinitions>
                                <Button Grid.Column="0" Name="BtnSwitchValorant" Content="🎯 VALORANT (Riot Games • Unreal Engine • 128-Tick)" Background="#E11D48" Margin="0,0,6,0" Height="38"/>
                                <Button Grid.Column="1" Name="BtnSwitchDeadlock" Content="🔮 DEADLOCK (Valve • Source 2 • 6v6 Shooter)" Background="#2A3048" Margin="6,0,0,0" Height="38"/>
                            </Grid>
                        </Border>

                        <!-- ================= PANEL 1: VALORANT ================= -->
                        <StackPanel Name="PanelValorant" Visibility="Visible">
                            <!-- Top Header Banner for Valorant -->
                            <Border Background="#1E2235" CornerRadius="12" Padding="20" Margin="0,0,0,16">
                                <Grid>
                                    <Grid.ColumnDefinitions>
                                        <ColumnDefinition Width="*"/>
                                        <ColumnDefinition Width="Auto"/>
                                    </Grid.ColumnDefinitions>
                                    <StackPanel Grid.Column="0" Margin="0,0,14,0">
                                        <StackPanel Orientation="Horizontal" Margin="0,0,0,6">
                                            <TextBlock Text="🎯 Central Competitiva — VALORANT" FontSize="18" FontWeight="Bold" Foreground="#FB7185"/>
                                            <Border Background="#E11D48" CornerRadius="6" Padding="8,2" Margin="10,2,0,2">
                                                <TextBlock Text="UNREAL ENGINE &amp; 128-TICK" FontSize="11" FontWeight="Bold" Foreground="White"/>
                                            </Border>
                                        </StackPanel>
                                        <TextBlock Name="TxtValOverall" Text="Localizando diretório do VALORANT e perfis GameUserSettings.ini..." FontSize="13" Foreground="#94A3B8" TextWrapping="Wrap"/>
                                    </StackPanel>
                                    <StackPanel Grid.Column="1" Orientation="Horizontal" VerticalAlignment="Center">
                                        <Button Name="BtnValOptimizeAll" Content="⚡ Otimizar Tudo p/ Valorant (1 Clique)" Background="#E11D48" Margin="0,0,10,0" Height="38"/>
                                        <Border Name="BadgeValOverall" Background="#334155" CornerRadius="8" Padding="14,8" VerticalAlignment="Center">
                                            <TextBlock Name="TxtBadgeValOverall" Text="ANALISANDO..." FontSize="12" FontWeight="Bold" Foreground="White"/>
                                        </Border>
                                    </StackPanel>
                                </Grid>
                            </Border>

                            <!-- Valorant 6 Cards Grid (3x2) -->
                            <Grid>
                                <Grid.RowDefinitions>
                                    <RowDefinition Height="Auto"/>
                                    <RowDefinition Height="Auto"/>
                                    <RowDefinition Height="Auto"/>
                                </Grid.RowDefinitions>
                                <Grid.ColumnDefinitions>
                                    <ColumnDefinition Width="*"/>
                                    <ColumnDefinition Width="*"/>
                                </Grid.ColumnDefinitions>

                                <!-- Val Card 1: GPU High Perf & CPU High Priority -->
                                <Border Grid.Row="0" Grid.Column="0" Background="#1E2235" CornerRadius="12" Padding="18" Margin="0,0,10,14">
                                    <StackPanel>
                                        <Grid Margin="0,0,0,10">
                                            <TextBlock Text="🖥️ Prioridade Alta de CPU &amp; GPU Dedicada" FontSize="15" FontWeight="Bold" Foreground="White"/>
                                            <Border Name="BadgeValGpuCpu" HorizontalAlignment="Right" Background="#334155" CornerRadius="6" Padding="8,3">
                                                <TextBlock Name="TxtBadgeValGpuCpu" Text="Checando..." FontSize="11" FontWeight="Bold" Foreground="White"/>
                                            </Border>
                                        </Grid>
                                        <TextBlock Name="TxtDescValGpuCpu" Text="O Valorant é intensivo em CPU (Render Thread). Vincular 'VALORANT-Win64-Shipping.exe' à GPU máxima e CPU High Priority eleva o 1% Low durante execs com smokes/ults." TextWrapping="Wrap" Foreground="#94A3B8" FontSize="12" Margin="0,0,0,14" MinHeight="44"/>
                                        <Button Name="BtnValGpuCpu" Content="⚡ Vincular GPU Máxima &amp; Prioridade Alta" Background="#10B981"/>
                                    </StackPanel>
                                </Border>

                                <!-- Val Card 2: Zero Aim Input Lag (FSO, High-DPI & GameDVR) -->
                                <Border Grid.Row="0" Grid.Column="1" Background="#1E2235" CornerRadius="12" Padding="18" Margin="10,0,0,14">
                                    <StackPanel>
                                        <Grid Margin="0,0,0,10">
                                            <TextBlock Text="🎯 Mira Pura 1:1 (Sem FSO, High-DPI &amp; DVR)" FontSize="15" FontWeight="Bold" Foreground="White"/>
                                            <Border Name="BadgeValInput" HorizontalAlignment="Right" Background="#334155" CornerRadius="6" Padding="8,3">
                                                <TextBlock Name="TxtBadgeValInput" Text="Checando..." FontSize="11" FontWeight="Bold" Foreground="White"/>
                                            </Border>
                                        </Grid>
                                        <TextBlock Name="TxtDescValInput" Text="Desativa Otimizações de Tela Cheia (FSO) no binário Shipping, aplica override High-DPI nativo e desliga o Xbox GameDVR para zero atraso em microajustes e flicks." TextWrapping="Wrap" Foreground="#94A3B8" FontSize="12" Margin="0,0,0,14" MinHeight="44"/>
                                        <Button Name="BtnValInput" Content="🎯 Eliminar Input Lag de Tela Cheia &amp; DVR" Background="#10B981"/>
                                    </StackPanel>
                                </Border>

                                <!-- Val Card 3: GameUserSettings.ini Radiant Preset -->
                                <Border Grid.Row="1" Grid.Column="0" Background="#1E2235" CornerRadius="12" Padding="18" Margin="0,0,10,14">
                                    <StackPanel>
                                        <Grid Margin="0,0,0,10">
                                            <TextBlock Text="⚙️ Preset Radiante (GameUserSettings.ini)" FontSize="15" FontWeight="Bold" Foreground="White"/>
                                            <Border Name="BadgeValIni" HorizontalAlignment="Right" Background="#334155" CornerRadius="6" Padding="8,3">
                                                <TextBlock Name="TxtBadgeValIni" Text="Checando..." FontSize="11" FontWeight="Bold" Foreground="White"/>
                                            </Border>
                                        </Grid>
                                        <TextBlock Name="TxtDescValIni" Text="Ajusta ScalabilityGroups para Competitivo (Sombras/Efeitos/Pós-Proc em 0, Escala 100%, V-Sync Off e Tela Cheia Exclusiva) preservando mira e sensibilidade." TextWrapping="Wrap" Foreground="#94A3B8" FontSize="12" Margin="0,0,0,14" MinHeight="44"/>
                                        <Grid>
                                            <Grid.ColumnDefinitions>
                                                <ColumnDefinition Width="2*"/>
                                                <ColumnDefinition Width="*"/>
                                            </Grid.ColumnDefinitions>
                                            <Button Grid.Column="0" Name="BtnValApplyIni" Content="🎯 Aplicar Preset Radiante" Background="#E11D48" Margin="0,0,5,0"/>
                                            <Button Grid.Column="1" Name="BtnValRestoreIni" Content="↩️ Restaurar" Background="#334155" Margin="5,0,0,0"/>
                                        </Grid>
                                    </StackPanel>
                                </Border>

                                <!-- Val Card 4: Vanguard VGC & Riot Client CEF Priority -->
                                <Border Grid.Row="1" Grid.Column="1" Background="#1E2235" CornerRadius="12" Padding="18" Margin="10,0,0,14">
                                    <StackPanel>
                                        <Grid Margin="0,0,0,10">
                                            <TextBlock Text="🛡️ Estabilidade Vanguard &amp; Riot Client Leve" FontSize="15" FontWeight="Bold" Foreground="White"/>
                                            <Border Name="BadgeValVanguard" HorizontalAlignment="Right" Background="#334155" CornerRadius="6" Padding="8,3">
                                                <TextBlock Name="TxtBadgeValVanguard" Text="Checando..." FontSize="11" FontWeight="Bold" Foreground="White"/>
                                            </Border>
                                        </Grid>
                                        <TextBlock Name="TxtDescValVanguard" Text="Garante serviço 'vgc' em Inicialização Automática (evita VAN 1067/84) e reduz a prioridade de CPU do RiotClientUxRender em segundo plano durante a partida." TextWrapping="Wrap" Foreground="#94A3B8" FontSize="12" Margin="0,0,0,14" MinHeight="44"/>
                                        <Button Name="BtnValFixVanguard" Content="🛡️ Estabilizar VGC &amp; Riot Client em Fundo" Background="#4F46E5"/>
                                    </StackPanel>
                                </Border>

                                <!-- Val Card 5: Logs, CrashDumps & WebCache Cleanup -->
                                <Border Grid.Row="2" Grid.Column="0" Background="#1E2235" CornerRadius="12" Padding="18" Margin="0,0,10,0">
                                    <StackPanel>
                                        <Grid Margin="0,0,0,10">
                                            <TextBlock Text="🧹 Limpeza de Logs, Crashes &amp; WebCache" FontSize="15" FontWeight="Bold" Foreground="White"/>
                                            <Border Name="BadgeValCache" HorizontalAlignment="Right" Background="#334155" CornerRadius="6" Padding="8,3">
                                                <TextBlock Name="TxtBadgeValCache" Text="0 MB" FontSize="11" FontWeight="Bold" Foreground="White"/>
                                            </Border>
                                        </Grid>
                                        <TextBlock Name="TxtDescValCache" Text="Remove CrashDumps pesados, logs antigos e cache CEF acumulado em %LOCALAPPDATA%\VALORANT\Saved sem apagar seus perfis ou keybinds." TextWrapping="Wrap" Foreground="#94A3B8" FontSize="12" Margin="0,0,0,14" MinHeight="44"/>
                                        <Grid>
                                            <Grid.ColumnDefinitions>
                                                <ColumnDefinition Width="2*"/>
                                                <ColumnDefinition Width="*"/>
                                            </Grid.ColumnDefinitions>
                                            <Button Grid.Column="0" Name="BtnValCleanCache" Content="🧹 Limpar Logs &amp; Crashes" Background="#4F46E5" Margin="0,0,5,0"/>
                                            <Button Grid.Column="1" Name="BtnValOpenConfig" Content="📂 Configs" Background="#334155" Margin="5,0,0,0"/>
                                        </Grid>
                                    </StackPanel>
                                </Border>

                                <!-- Val Card 6: 128-Tick Sub-Frame Jitter Check -->
                                <Border Grid.Row="2" Grid.Column="1" Background="#1E2235" CornerRadius="12" Padding="18" Margin="10,0,0,0">
                                    <StackPanel>
                                        <Grid Margin="0,0,0,10">
                                            <TextBlock Text="📡 Teste de Estabilidade 128-Tick (7.8ms)" FontSize="15" FontWeight="Bold" Foreground="White"/>
                                            <Border Name="BadgeValJitter" HorizontalAlignment="Right" Background="#334155" CornerRadius="6" Padding="8,3">
                                                <TextBlock Name="TxtBadgeValJitter" Text="Pronto" FontSize="11" FontWeight="Bold" Foreground="White"/>
                                            </Border>
                                        </Grid>
                                        <TextBlock Name="TxtDescValJitter" Text="Servidores 128-tick do Valorant atualizam a cada 7.8ms. Oscilações acima disso causam 'Network Problem', teleporte no strafe e tiros não registrados." TextWrapping="Wrap" Foreground="#94A3B8" FontSize="12" Margin="0,0,0,14" MinHeight="44"/>
                                        <Button Name="BtnValTestJitter" Content="📡 Testar Estabilidade 128-Tick Agora" Background="#10B981"/>
                                    </StackPanel>
                                </Border>
                            </Grid>
                        </StackPanel>

                        <!-- ================= PANEL 2: DEADLOCK ================= -->
                        <StackPanel Name="PanelDeadlock" Visibility="Collapsed">
                            <!-- Top Header Banner for Deadlock -->
                            <Border Background="#1E2235" CornerRadius="12" Padding="20" Margin="0,0,0,16">
                                <Grid>
                                    <Grid.ColumnDefinitions>
                                        <ColumnDefinition Width="*"/>
                                        <ColumnDefinition Width="Auto"/>
                                    </Grid.ColumnDefinitions>
                                    <StackPanel Grid.Column="0" Margin="0,0,14,0">
                                        <StackPanel Orientation="Horizontal" Margin="0,0,0,6">
                                            <TextBlock Text="🔮 Central Competitiva — DEADLOCK" FontSize="18" FontWeight="Bold" Foreground="#F59E0B"/>
                                            <Border Background="#D97706" CornerRadius="6" Padding="8,2" Margin="10,2,0,2">
                                                <TextBlock Text="VALVE SOURCE 2 • APPID 1422450" FontSize="11" FontWeight="Bold" Foreground="#0F111A"/>
                                            </Border>
                                        </StackPanel>
                                        <TextBlock Name="TxtDlOverall" Text="Localizando biblioteca Steam, binário deadlock.exe e perfis Source 2..." FontSize="13" Foreground="#94A3B8" TextWrapping="Wrap"/>
                                    </StackPanel>
                                    <StackPanel Grid.Column="1" Orientation="Horizontal" VerticalAlignment="Center">
                                        <Button Name="BtnDlOptimizeAll" Content="⚡ Otimizar Tudo p/ Deadlock (1 Clique)" Background="#D97706" Margin="0,0,10,0" Height="38"/>
                                        <Border Name="BadgeDlOverall" Background="#334155" CornerRadius="8" Padding="14,8" VerticalAlignment="Center">
                                            <TextBlock Name="TxtBadgeDlOverall" Text="ANALISANDO..." FontSize="12" FontWeight="Bold" Foreground="White"/>
                                        </Border>
                                    </StackPanel>
                                </Grid>
                            </Border>

                            <!-- Deadlock 6 Cards Grid (3x2) -->
                            <Grid>
                                <Grid.RowDefinitions>
                                    <RowDefinition Height="Auto"/>
                                    <RowDefinition Height="Auto"/>
                                    <RowDefinition Height="Auto"/>
                                </Grid.RowDefinitions>
                                <Grid.ColumnDefinitions>
                                    <ColumnDefinition Width="*"/>
                                    <ColumnDefinition Width="*"/>
                                </Grid.ColumnDefinitions>

                                <!-- DL Card 1: GPU Max & CPU High Priority (deadlock.exe) -->
                                <Border Grid.Row="0" Grid.Column="0" Background="#1E2235" CornerRadius="12" Padding="18" Margin="0,0,10,14">
                                    <StackPanel>
                                        <Grid Margin="0,0,0,10">
                                            <TextBlock Text="🖥️ Prioridade Alta Source 2 &amp; GPU Dedicada" FontSize="15" FontWeight="Bold" Foreground="White"/>
                                            <Border Name="BadgeDlGpuCpu" HorizontalAlignment="Right" Background="#334155" CornerRadius="6" Padding="8,3">
                                                <TextBlock Name="TxtBadgeDlGpuCpu" Text="Checando..." FontSize="11" FontWeight="Bold" Foreground="White"/>
                                            </Border>
                                        </Grid>
                                        <TextBlock Name="TxtDescDlGpuCpu" Text="As lutas 6v6 no Patrono com dezenas de creeps/partículas exigem muito da CPU na engine Source 2. Vincula 'deadlock.exe' à GPU máxima e CPU High Priority." TextWrapping="Wrap" Foreground="#94A3B8" FontSize="12" Margin="0,0,0,14" MinHeight="44"/>
                                        <Button Name="BtnDlGpuCpu" Content="⚡ Vincular GPU Máxima &amp; Prioridade Alta" Background="#10B981"/>
                                    </StackPanel>
                                </Border>

                                <!-- DL Card 2: Bypass DWM (FSO Off, High-DPI 1:1 & GameDVR Off) -->
                                <Border Grid.Row="0" Grid.Column="1" Background="#1E2235" CornerRadius="12" Padding="18" Margin="10,0,0,14">
                                    <StackPanel>
                                        <Grid Margin="0,0,0,10">
                                            <TextBlock Text="🎯 Tracking &amp; Dash-Jump Instantâneo (Sem FSO)" FontSize="15" FontWeight="Bold" Foreground="White"/>
                                            <Border Name="BadgeDlInput" HorizontalAlignment="Right" Background="#334155" CornerRadius="6" Padding="8,3">
                                                <TextBlock Name="TxtBadgeDlInput" Text="Checando..." FontSize="11" FontWeight="Bold" Foreground="White"/>
                                            </Border>
                                        </Grid>
                                        <TextBlock Name="TxtDescDlInput" Text="Remove a camada de Otimizações de Tela Cheia (FSO), ativa High-DPI 1:1 no 'deadlock.exe' e desliga o GameDVR para tracking fluido de almas (denies) e movimentação." TextWrapping="Wrap" Foreground="#94A3B8" FontSize="12" Margin="0,0,0,14" MinHeight="44"/>
                                        <Button Name="BtnDlInput" Content="🎯 Eliminar Input Lag no Deadlock" Background="#10B981"/>
                                    </StackPanel>
                                </Border>

                                <!-- DL Card 3: Competitive autoexec.cfg Generator -->
                                <Border Grid.Row="1" Grid.Column="0" Background="#1E2235" CornerRadius="12" Padding="18" Margin="0,0,10,14">
                                    <StackPanel>
                                        <Grid Margin="0,0,0,10">
                                            <TextBlock Text="📜 Gerador Competitivo autoexec.cfg (Source 2)" FontSize="15" FontWeight="Bold" Foreground="White"/>
                                            <Border Name="BadgeDlAutoexec" HorizontalAlignment="Right" Background="#334155" CornerRadius="6" Padding="8,3">
                                                <TextBlock Name="TxtBadgeDlAutoexec" Text="Checando..." FontSize="11" FontWeight="Bold" Foreground="White"/>
                                            </Border>
                                        </Grid>
                                        <TextBlock Name="TxtDescDlAutoexec" Text="Configura 'game\citadel\cfg\autoexec.cfg' com convars oficiais seguras (fps_max 0, low_latency_sleep, rate máxima 786432 e interp mínima) com backup reversível." TextWrapping="Wrap" Foreground="#94A3B8" FontSize="12" Margin="0,0,0,14" MinHeight="44"/>
                                        <Grid>
                                            <Grid.ColumnDefinitions>
                                                <ColumnDefinition Width="2*"/>
                                                <ColumnDefinition Width="*"/>
                                            </Grid.ColumnDefinitions>
                                            <Button Grid.Column="0" Name="BtnDlApplyAutoexec" Content="🔮 Gerar autoexec.cfg Pro" Background="#D97706" Margin="0,0,5,0"/>
                                            <Button Grid.Column="1" Name="BtnDlRestoreAutoexec" Content="↩️ Restaurar" Background="#334155" Margin="5,0,0,0"/>
                                        </Grid>
                                    </StackPanel>
                                </Border>

                                <!-- DL Card 4: Source 2 video.txt Competitive Preset -->
                                <Border Grid.Row="1" Grid.Column="1" Background="#1E2235" CornerRadius="12" Padding="18" Margin="10,0,0,14">
                                    <StackPanel>
                                        <Grid Margin="0,0,0,10">
                                            <TextBlock Text="🎬 Otimização Gráfica Source 2 (video.txt)" FontSize="15" FontWeight="Bold" Foreground="White"/>
                                            <Border Name="BadgeDlVideo" HorizontalAlignment="Right" Background="#334155" CornerRadius="6" Padding="8,3">
                                                <TextBlock Name="TxtBadgeDlVideo" Text="Checando..." FontSize="11" FontWeight="Bold" Foreground="White"/>
                                            </Border>
                                        </Grid>
                                        <TextBlock Name="TxtDescDlVideo" Text="Desativa Motion Blur, V-Sync, SSAO, Bloom, Depth of Field, Fog e Sombras pesadas no 'video.txt' da sua conta Steam, ativando Low Latency (Reflex)." TextWrapping="Wrap" Foreground="#94A3B8" FontSize="12" Margin="0,0,0,14" MinHeight="44"/>
                                        <Grid>
                                            <Grid.ColumnDefinitions>
                                                <ColumnDefinition Width="2*"/>
                                                <ColumnDefinition Width="*"/>
                                            </Grid.ColumnDefinitions>
                                            <Button Grid.Column="0" Name="BtnDlApplyVideo" Content="🎬 Otimizar video.txt" Background="#4F46E5" Margin="0,0,5,0"/>
                                            <Button Grid.Column="1" Name="BtnDlRestoreVideo" Content="↩️ Restaurar" Background="#334155" Margin="5,0,0,0"/>
                                        </Grid>
                                    </StackPanel>
                                </Border>

                                <!-- DL Card 5: ShaderCache 1422450 & Crash Dumps Cleanup -->
                                <Border Grid.Row="2" Grid.Column="0" Background="#1E2235" CornerRadius="12" Padding="18" Margin="0,0,10,0">
                                    <StackPanel>
                                        <Grid Margin="0,0,0,10">
                                            <TextBlock Text="🧹 ShaderCache Source 2 &amp; Dumps (.mdmp)" FontSize="15" FontWeight="Bold" Foreground="White"/>
                                            <Border Name="BadgeDlCache" HorizontalAlignment="Right" Background="#334155" CornerRadius="6" Padding="8,3">
                                                <TextBlock Name="TxtBadgeDlCache" Text="0 MB" FontSize="11" FontWeight="Bold" Foreground="White"/>
                                            </Border>
                                        </Grid>
                                        <TextBlock Name="TxtDescDlCache" Text="Limpa arquivos .mdmp de crash em 'bin\win64' e caches corrompidos em 'shadercache\1422450' que causam travadinhas após patches frequentes do Deadlock." TextWrapping="Wrap" Foreground="#94A3B8" FontSize="12" Margin="0,0,0,14" MinHeight="44"/>
                                        <Grid>
                                            <Grid.ColumnDefinitions>
                                                <ColumnDefinition Width="2*"/>
                                                <ColumnDefinition Width="*"/>
                                            </Grid.ColumnDefinitions>
                                            <Button Grid.Column="0" Name="BtnDlCleanCache" Content="🧹 Limpar ShaderCache &amp; Dumps" Background="#4F46E5" Margin="0,0,5,0"/>
                                            <Button Grid.Column="1" Name="BtnDlOpenFolder" Content="📂 Pasta Cfg" Background="#334155" Margin="5,0,0,0"/>
                                        </Grid>
                                    </StackPanel>
                                </Border>

                                <!-- DL Card 6: Tailored Steam Launch Options -->
                                <Border Grid.Row="2" Grid.Column="1" Background="#1E2235" CornerRadius="12" Padding="18" Margin="10,0,0,0">
                                    <StackPanel>
                                        <Grid Margin="0,0,0,10">
                                            <TextBlock Text="🚀 Opções de Inicialização Steam Sob Medida" FontSize="15" FontWeight="Bold" Foreground="White"/>
                                            <Border Name="BadgeDlLaunch" HorizontalAlignment="Right" Background="#065F46" CornerRadius="6" Padding="8,3">
                                                <TextBlock Name="TxtBadgeDlLaunch" Text="PRONTO" FontSize="11" FontWeight="Bold" Foreground="#34D399"/>
                                            </Border>
                                        </Grid>
                                        <TextBlock Name="TxtDescDlLaunch" Text="Gera e copia os parâmetros ideais da Steam (-novid +exec autoexec.cfg -threads) calibrados para os núcleos reais do seu processador." TextWrapping="Wrap" Foreground="#94A3B8" FontSize="12" Margin="0,0,0,14" MinHeight="44"/>
                                        <Button Name="BtnDlCopyLaunch" Content="📋 Copiar Opções de Inicialização Steam" Background="#10B981"/>
                                    </StackPanel>
                                </Border>
                            </Grid>
                        </StackPanel>
                    </StackPanel>
                </ScrollViewer>
            </TabItem>

            <!-- TAB 5: REDE & PING GAMER -->
            <TabItem Header="🌐 Rede &amp; Ping">
                <ScrollViewer VerticalScrollBarVisibility="Auto" Margin="0,15,0,0">
                    <StackPanel>
                        <!-- Top Header Banner for Network -->
                        <Border Background="#1E2235" CornerRadius="12" Padding="20" Margin="0,0,0,18">
                            <Grid>
                                <Grid.ColumnDefinitions>
                                    <ColumnDefinition Width="*"/>
                                    <ColumnDefinition Width="Auto"/>
                                </Grid.ColumnDefinitions>
                                <StackPanel Grid.Column="0">
                                    <StackPanel Orientation="Horizontal" Margin="0,0,0,6">
                                        <TextBlock Text="🌐 Otimização de Rede &amp; Latência Competitiva" FontSize="18" FontWeight="Bold" Foreground="#38BDF8"/>
                                        <Border Background="#6366F1" CornerRadius="6" Padding="8,2" Margin="10,2,0,2">
                                            <TextBlock Text="PING &amp; TCP/IP" FontSize="11" FontWeight="Bold" Foreground="White"/>
                                        </Border>
                                    </StackPanel>
                                    <TextBlock Name="TxtNetworkOverall" Text="Analisando parâmetros de rede, DNS e latência do protocolo TCP/IP..." FontSize="13" Foreground="#94A3B8"/>
                                </StackPanel>
                                <Border Grid.Column="1" Name="BadgeNetworkOverall" Background="#10B981" CornerRadius="8" Padding="16,8">
                                    <TextBlock Name="TxtBadgeNetworkOverall" Text="REDE OTIMIZADA" FontSize="13" FontWeight="Bold" Foreground="#042F2E"/>
                                </Border>
                            </Grid>
                        </Border>

                        <!-- Network Grid Cards -->
                        <Grid>
                            <Grid.RowDefinitions>
                                <RowDefinition Height="Auto"/>
                                <RowDefinition Height="Auto"/>
                            </Grid.RowDefinitions>
                            <Grid.ColumnDefinitions>
                                <ColumnDefinition Width="*"/>
                                <ColumnDefinition Width="*"/>
                            </Grid.ColumnDefinitions>

                            <!-- Card 1: Algoritmo de Nagle (TcpAckFrequency & TCPNoDelay) -->
                            <Border Grid.Row="0" Grid.Column="0" Background="#1E2235" CornerRadius="12" Padding="18" Margin="0,0,10,14">
                                <StackPanel>
                                    <Grid Margin="0,0,0,10">
                                        <TextBlock Text="⚡ Algoritmo de Nagle (Atraso de Pacotes)" FontSize="15" FontWeight="Bold" Foreground="White"/>
                                        <Border Name="BadgeNagle" HorizontalAlignment="Right" Background="#334155" CornerRadius="6" Padding="8,3">
                                            <TextBlock Name="TxtBadgeNagle" Text="Checando..." FontSize="12" FontWeight="Bold" Foreground="White"/>
                                        </Border>
                                    </Grid>
                                    <TextBlock Name="TxtDescNagle" Text="O Windows agrupa pequenos pacotes por padrão. Desativar força o envio imediato, eliminando atrasos de comando nos jogos." TextWrapping="Wrap" Foreground="#94A3B8" FontSize="12" Margin="0,0,0,14" Height="42"/>
                                    <Button Name="BtnFixNagle" Content="⚡ Desativar Algoritmo de Nagle (1 Clique)" Background="#10B981"/>
                                </StackPanel>
                            </Border>

                            <!-- Card 2: Throttling de Rede (SystemProfile) -->
                            <Border Grid.Row="0" Grid.Column="1" Background="#1E2235" CornerRadius="12" Padding="18" Margin="10,0,0,14">
                                <StackPanel>
                                    <Grid Margin="0,0,0,10">
                                        <TextBlock Text="🚀 Throttling de Rede (Network Throttling)" FontSize="15" FontWeight="Bold" Foreground="White"/>
                                        <Border Name="BadgeThrottling" HorizontalAlignment="Right" Background="#334155" CornerRadius="6" Padding="8,3">
                                            <TextBlock Name="TxtBadgeThrottling" Text="Checando..." FontSize="12" FontWeight="Bold" Foreground="White"/>
                                        </Border>
                                    </Grid>
                                    <TextBlock Name="TxtDescThrottling" Text="O Windows limita tráfego não-multimídia a 10 pacotes/ms para economizar CPU. Desativar libera 100% da banda da placa de rede." TextWrapping="Wrap" Foreground="#94A3B8" FontSize="12" Margin="0,0,0,14" Height="42"/>
                                    <Button Name="BtnFixThrottling" Content="⚡ Liberar Tráfego Total de Rede" Background="#10B981"/>
                                </StackPanel>
                            </Border>

                            <!-- Card 3: DNS Gamer de Baixa Latência -->
                            <Border Grid.Row="1" Grid.Column="0" Background="#1E2235" CornerRadius="12" Padding="18" Margin="0,0,10,0">
                                <StackPanel>
                                    <Grid Margin="0,0,0,10">
                                        <TextBlock Text="🌍 DNS Gamer de Alta Performance" FontSize="15" FontWeight="Bold" Foreground="White"/>
                                        <Border Name="BadgeDns" HorizontalAlignment="Right" Background="#334155" CornerRadius="6" Padding="8,3">
                                            <TextBlock Name="TxtBadgeDns" Text="Checando..." FontSize="12" FontWeight="Bold" Foreground="White"/>
                                        </Border>
                                    </Grid>
                                    <TextBlock Name="TxtDescDns" Text="Servidores DNS otimizados reduzem o tempo de busca de servidores de jogos e evitam rotas congestionadas de operadoras." TextWrapping="Wrap" Foreground="#94A3B8" FontSize="12" Margin="0,0,0,14" Height="42"/>
                                    <Grid>
                                        <Grid.ColumnDefinitions>
                                            <ColumnDefinition Width="*"/>
                                            <ColumnDefinition Width="*"/>
                                            <ColumnDefinition Width="*"/>
                                        </Grid.ColumnDefinitions>
                                        <Button Grid.Column="0" Name="BtnApplyCloudflareDns" Content="Cloudflare (1.1.1.1)" Background="#6366F1" Margin="0,0,4,0"/>
                                        <Button Grid.Column="1" Name="BtnApplyGoogleDns" Content="Google (8.8.8.8)" Background="#3B82F6" Margin="2,0,2,0"/>
                                        <Button Grid.Column="2" Name="BtnApplyDhcpDns" Content="Padrão (DHCP)" Background="#334155" Margin="4,0,0,0"/>
                                    </Grid>
                                </StackPanel>
                            </Border>

                            <!-- Card 4: Diagnóstico de Ping & Limpeza de Cache -->
                            <Border Grid.Row="1" Grid.Column="1" Background="#1E2235" CornerRadius="12" Padding="18" Margin="10,0,0,0">
                                <StackPanel>
                                    <Grid Margin="0,0,0,10">
                                        <TextBlock Text="📡 Diagnóstico de Latência &amp; Flush DNS" FontSize="15" FontWeight="Bold" Foreground="White"/>
                                        <Border Name="BadgePing" HorizontalAlignment="Right" Background="#334155" CornerRadius="6" Padding="8,3">
                                            <TextBlock Name="TxtBadgePing" Text="-- ms" FontSize="12" FontWeight="Bold" Foreground="White"/>
                                        </Border>
                                    </Grid>
                                    <TextBlock Name="TxtDescPing" Text="Meça o ping em tempo real e limpe o cache DNS local e as rotas de socket acumuladas pelo Windows para resolver engasgos de conexão." TextWrapping="Wrap" Foreground="#94A3B8" FontSize="12" Margin="0,0,0,14" Height="42"/>
                                    <Grid>
                                        <Grid.ColumnDefinitions>
                                            <ColumnDefinition Width="*"/>
                                            <ColumnDefinition Width="*"/>
                                        </Grid.ColumnDefinitions>
                                        <Button Grid.Column="0" Name="BtnTestPing" Content="🎯 Testar Ping ao Vivo" Background="#10B981" Margin="0,0,5,0"/>
                                        <Button Grid.Column="1" Name="BtnFlushDns" Content="🧹 Flush DNS &amp; Reset" Background="#334155" Margin="5,0,0,0"/>
                                    </Grid>
                                </StackPanel>
                            </Border>
                        </Grid>
                    </StackPanel>
                </ScrollViewer>
            </TabItem>

            <!-- TAB 6: CALCULADORA VISUAL DE FPS POR JOGO -->
            <TabItem Header="🎯 Estimador FPS">
                <ScrollViewer VerticalScrollBarVisibility="Auto" Margin="0,15,0,0">
                    <StackPanel>
                        <!-- Top Header Banner for FPS Estimator -->
                        <Border Background="#1E2235" CornerRadius="12" Padding="20" Margin="0,0,0,18">
                            <Grid>
                                <Grid.ColumnDefinitions>
                                    <ColumnDefinition Width="*"/>
                                    <ColumnDefinition Width="Auto"/>
                                </Grid.ColumnDefinitions>
                                <StackPanel Grid.Column="0">
                                    <StackPanel Orientation="Horizontal" Margin="0,0,0,6">
                                        <TextBlock Text="🎯 Calculadora Visual de Performance &amp; FPS por Jogo" FontSize="18" FontWeight="Bold" Foreground="#38BDF8"/>
                                        <Border Background="#8B5CF6" CornerRadius="6" Padding="8,2" Margin="10,2,0,2">
                                            <TextBlock Text="1080p &amp; 1440p" FontSize="11" FontWeight="Bold" Foreground="White"/>
                                        </Border>
                                    </StackPanel>
                                    <TextBlock Name="TxtFpsSummary" Text="Calculando estimativa de FPS para a sua combinação de CPU, GPU, RAM e otimizações..." FontSize="13" Foreground="#94A3B8" TextWrapping="Wrap"/>
                                </StackPanel>
                                <Border Grid.Column="1" Name="BadgeFpsBoost" Background="#065F46" CornerRadius="8" Padding="16,8" VerticalAlignment="Center" Margin="12,0,0,0">
                                    <TextBlock Name="TxtBadgeFpsBoost" Text="MÁXIMO FPS ATIVO" FontSize="13" FontWeight="Bold" Foreground="#34D399"/>
                                </Border>
                            </Grid>
                        </Border>

                        <!-- Dynamic FPS Game Cards Container -->
                        <UniformGrid Name="ContainerFpsGames" Columns="2" VerticalAlignment="Top"/>
                    </StackPanel>
                </ScrollViewer>
            </TabItem>

            <!-- TAB 7: PÓS-FORMATAÇÃO, DRIVERS & APPS GAMER (WINGET) -->
            <TabItem Header="📦 Pós-Formatação">
                <ScrollViewer VerticalScrollBarVisibility="Auto" Margin="0,15,0,0">
                    <StackPanel>
                        <!-- Top Header Banner for Post-Format Setup -->
                        <Border Background="#1E2235" CornerRadius="12" Padding="20" Margin="0,0,0,16">
                            <Grid>
                                <Grid.ColumnDefinitions>
                                    <ColumnDefinition Width="*"/>
                                    <ColumnDefinition Width="Auto"/>
                                </Grid.ColumnDefinitions>
                                <StackPanel Grid.Column="0">
                                    <StackPanel Orientation="Horizontal" Margin="0,0,0,6">
                                        <TextBlock Text="📦 Central Pós-Formatação: Drivers, Runtimes &amp; Apps Gamer" FontSize="18" FontWeight="Bold" Foreground="#38BDF8"/>
                                        <Border Background="#10B981" CornerRadius="6" Padding="8,2" Margin="10,2,0,2">
                                            <TextBlock Text="WINGET AUTOMATION" FontSize="11" FontWeight="Bold" Foreground="#042F2E"/>
                                        </Border>
                                    </StackPanel>
                                    <TextBlock Name="TxtSetupSummary" Text="Verificando disponibilidade do WinGet, Runtimes Visual C++ e drivers de GPU..." FontSize="13" Foreground="#94A3B8" TextWrapping="Wrap"/>
                                </StackPanel>
                                <Border Grid.Column="1" Name="BadgeWingetStatus" Background="#065F46" CornerRadius="8" Padding="14,8" VerticalAlignment="Center" Margin="12,0,0,0">
                                    <TextBlock Name="TxtBadgeWingetStatus" Text="WINGET PRONTO" FontSize="12" FontWeight="Bold" Foreground="#34D399"/>
                                </Border>
                            </Grid>
                        </Border>

                        <!-- Drivers & Quick Selection Bar -->
                        <Border Background="#1E2235" CornerRadius="12" Padding="18" Margin="0,0,0,16">
                            <Grid>
                                <Grid.ColumnDefinitions>
                                    <ColumnDefinition Width="*"/>
                                    <ColumnDefinition Width="Auto"/>
                                </Grid.ColumnDefinitions>
                                <StackPanel Grid.Column="0" Margin="0,0,14,0">
                                    <TextBlock Text="🖥️ Drivers Oficiais de Vídeo, Chipset &amp; Windows Update" FontSize="15" FontWeight="Bold" Foreground="White" Margin="0,0,0,4"/>
                                    <TextBlock Name="TxtSetupDriverInfo" Text="Detectando fabricante da placa de vídeo e versão atual do driver..." FontSize="12" Foreground="#94A3B8" TextWrapping="Wrap"/>
                                </StackPanel>
                                <StackPanel Grid.Column="1" Orientation="Horizontal" VerticalAlignment="Center">
                                    <Button Name="BtnInstallGpuOfficial" Content="🎮 Driver / App Oficial da GPU" Background="#6366F1" Margin="0,0,8,0"/>
                                    <Button Name="BtnTriggerWinUpdate" Content="🔄 Buscar Drivers (Windows Update)" Background="#334155"/>
                                </StackPanel>
                            </Grid>
                        </Border>

                        <!-- Action Toolbar -->
                        <Border Background="#171B2B" CornerRadius="10" Padding="14" Margin="0,0,0,16">
                            <Grid>
                                <Grid.ColumnDefinitions>
                                    <ColumnDefinition Width="Auto"/>
                                    <ColumnDefinition Width="*"/>
                                    <ColumnDefinition Width="Auto"/>
                                </Grid.ColumnDefinitions>
                                <StackPanel Grid.Column="0" Orientation="Horizontal">
                                    <Button Name="BtnSelectEssentials" Content="⭐ Marcar Essenciais" Background="#334155" Margin="0,0,8,0"/>
                                    <Button Name="BtnSelectAllPkgs" Content="☑️ Marcar Todos" Background="#334155" Margin="0,0,8,0"/>
                                    <Button Name="BtnClearAllPkgs" Content="⬜ Limpar Seleção" Background="#334155"/>
                                </StackPanel>
                                <StackPanel Grid.Column="2" Orientation="Horizontal">
                                    <Button Name="BtnDryRunSetup" Content="🔍 Simular Comandos (Dry-Run)" Background="#2A3048" Margin="0,0,10,0"/>
                                    <Button Name="BtnRunWingetInstall" Content="🚀 Instalar Pacotes Selecionados (1 Clique)" Background="#10B981"/>
                                </StackPanel>
                            </Grid>
                        </Border>

                        <!-- 4 Category Cards Grid -->
                        <Grid>
                            <Grid.RowDefinitions>
                                <RowDefinition Height="Auto"/>
                                <RowDefinition Height="Auto"/>
                            </Grid.RowDefinitions>
                            <Grid.ColumnDefinitions>
                                <ColumnDefinition Width="*"/>
                                <ColumnDefinition Width="*"/>
                            </Grid.ColumnDefinitions>

                            <!-- Category 1: Runtimes Essenciais -->
                            <Border Grid.Row="0" Grid.Column="0" Background="#1E2235" CornerRadius="12" Padding="18" Margin="0,0,8,14">
                                <StackPanel>
                                    <Grid Margin="0,0,0,8">
                                        <TextBlock Text="⚙️ Runtimes Essenciais (Anti-Erro DLL)" FontSize="15" FontWeight="Bold" Foreground="White"/>
                                        <Border Name="BadgeSetupRuntimes" HorizontalAlignment="Right" Background="#334155" CornerRadius="6" Padding="8,3">
                                            <TextBlock Name="TxtBadgeSetupRuntimes" Text="Checando..." FontSize="11" FontWeight="Bold" Foreground="White"/>
                                        </Border>
                                    </Grid>
                                    <TextBlock Text="Evita erros clássicos como VCRUNTIME140.dll, MSVCP140.dll e d3dx9_43.dll ao abrir jogos em PCs recém-formatados." Foreground="#94A3B8" FontSize="12" TextWrapping="Wrap" Margin="0,0,0,12"/>
                                    <CheckBox Name="ChkPkgVcX64" Content="Microsoft Visual C++ 2015–2022 Redistributable (x64)" Foreground="#ECEFF4" FontSize="13" Margin="0,0,0,8" IsChecked="True"/>
                                    <CheckBox Name="ChkPkgVcX86" Content="Microsoft Visual C++ 2015–2022 Redistributable (x86)" Foreground="#ECEFF4" FontSize="13" Margin="0,0,0,8" IsChecked="True"/>
                                    <CheckBox Name="ChkPkgDirectX" Content="Microsoft DirectX End-User Runtime" Foreground="#ECEFF4" FontSize="13" Margin="0,0,0,8" IsChecked="True"/>
                                    <CheckBox Name="ChkPkgDotNet8" Content="Microsoft .NET Desktop Runtime 8.0" Foreground="#ECEFF4" FontSize="13" Margin="0,0,0,4" IsChecked="True"/>
                                </StackPanel>
                            </Border>

                            <!-- Category 2: Launchers de Jogos -->
                            <Border Grid.Row="0" Grid.Column="1" Background="#1E2235" CornerRadius="12" Padding="18" Margin="8,0,0,14">
                                <StackPanel>
                                    <TextBlock Text="🎮 Launchers &amp; Lojas de Jogos" FontSize="15" FontWeight="Bold" Foreground="White" Margin="0,0,0,8"/>
                                    <TextBlock Text="Principais plataformas oficiais de distribuição de jogos para PC." Foreground="#94A3B8" FontSize="12" TextWrapping="Wrap" Margin="0,0,0,12"/>
                                    <UniformGrid Columns="2">
                                        <CheckBox Name="ChkPkgSteam" Content="Steam (Valve)" Foreground="#ECEFF4" FontSize="13" Margin="0,0,6,8" IsChecked="True"/>
                                        <CheckBox Name="ChkPkgEpic" Content="Epic Games Launcher" Foreground="#ECEFF4" FontSize="13" Margin="0,0,0,8"/>
                                        <CheckBox Name="ChkPkgUbisoft" Content="Ubisoft Connect" Foreground="#ECEFF4" FontSize="13" Margin="0,0,6,8"/>
                                        <CheckBox Name="ChkPkgEaApp" Content="EA App" Foreground="#ECEFF4" FontSize="13" Margin="0,0,0,8"/>
                                        <CheckBox Name="ChkPkgGog" Content="GOG Galaxy" Foreground="#ECEFF4" FontSize="13" Margin="0,0,6,4"/>
                                        <CheckBox Name="ChkPkgBattleNet" Content="Blizzard Battle.net" Foreground="#ECEFF4" FontSize="13" Margin="0,0,0,4"/>
                                    </UniformGrid>
                                </StackPanel>
                            </Border>

                            <!-- Category 3: Comunicação & Streaming -->
                            <Border Grid.Row="1" Grid.Column="0" Background="#1E2235" CornerRadius="12" Padding="18" Margin="0,0,8,0">
                                <StackPanel>
                                    <TextBlock Text="🎙️ Comunicação &amp; Criação de Conteúdo" FontSize="15" FontWeight="Bold" Foreground="White" Margin="0,0,0,8"/>
                                    <TextBlock Text="Comunicação por voz em baixa latência e gravação/transmissão acelerada por GPU (NVENC/AMF)." Foreground="#94A3B8" FontSize="12" TextWrapping="Wrap" Margin="0,0,0,12"/>
                                    <CheckBox Name="ChkPkgDiscord" Content="Discord (Chat de Voz &amp; Comunidades)" Foreground="#ECEFF4" FontSize="13" Margin="0,0,0,8" IsChecked="True"/>
                                    <CheckBox Name="ChkPkgObs" Content="OBS Studio (Gravação &amp; Lives)" Foreground="#ECEFF4" FontSize="13" Margin="0,0,0,4"/>
                                </StackPanel>
                            </Border>

                            <!-- Category 4: Utilitários & Monitoramento -->
                            <Border Grid.Row="1" Grid.Column="1" Background="#1E2235" CornerRadius="12" Padding="18" Margin="8,0,0,0">
                                <StackPanel>
                                    <TextBlock Text="🛠️ Utilitários &amp; Telemetria de Hardware" FontSize="15" FontWeight="Bold" Foreground="White" Margin="0,0,0,8"/>
                                    <TextBlock Text="Ferramentas consagradas para overlay de FPS/temperaturas em tempo real, sensores e compactação." Foreground="#94A3B8" FontSize="12" TextWrapping="Wrap" Margin="0,0,0,12"/>
                                    <CheckBox Name="ChkPkgAfterburner" Content="MSI Afterburner (+ RivaTuner Overlay)" Foreground="#ECEFF4" FontSize="13" Margin="0,0,0,8"/>
                                    <CheckBox Name="ChkPkgHwinfo" Content="HWiNFO (Sensores Térmicos &amp; Tensões)" Foreground="#ECEFF4" FontSize="13" Margin="0,0,0,8"/>
                                    <CheckBox Name="ChkPkg7Zip" Content="7-Zip (Descompactador Ultraleve)" Foreground="#ECEFF4" FontSize="13" Margin="0,0,0,4" IsChecked="True"/>
                                </StackPanel>
                            </Border>
                        </Grid>
                    </StackPanel>
                </ScrollViewer>
            </TabItem>
        </TabControl>
    </Grid>
</Window>
"@

$reader = New-Object System.Xml.XmlNodeReader $xaml
$window = [Windows.Markup.XamlReader]::Load($reader)

# Element References
$TxtSpecs = $window.FindName("TxtSpecs")
$BtnReescanear = $window.FindName("BtnReescanear")
$BtnRestauracao = $window.FindName("BtnRestauracao")
$BtnLaudo = $window.FindName("BtnLaudo")

# Tab 1 Dynamic Per-Component Hardware Diagnostics
$TxtSpecProfileSummary = $window.FindName("TxtSpecProfileSummary")
$BtnOptimizeAllSpecs = $window.FindName("BtnOptimizeAllSpecs")
$BadgeSpecOverall = $window.FindName("BadgeSpecOverall")
$TxtBadgeSpecOverall = $window.FindName("TxtBadgeSpecOverall")
$ContainerSpecOptimizations = $window.FindName("ContainerSpecOptimizations")

# Card 1 Rebar
$BadgeRebar = $window.FindName("BadgeRebar")
$TxtBadgeRebar = $window.FindName("TxtBadgeRebar")
$TxtDescRebar = $window.FindName("TxtDescRebar")
$BtnGuiaRebar = $window.FindName("BtnGuiaRebar")

# Card 2 VBS
$BadgeVbs = $window.FindName("BadgeVbs")
$TxtBadgeVbs = $window.FindName("TxtBadgeVbs")
$TxtDescVbs = $window.FindName("TxtDescVbs")
$BtnAbrirVbs = $window.FindName("BtnAbrirVbs")

# Card 3 RAM
$BadgeRam = $window.FindName("BadgeRam")
$TxtBadgeRam = $window.FindName("TxtBadgeRam")
$TxtDescRam = $window.FindName("TxtDescRam")
$BtnInfoRam = $window.FindName("BtnInfoRam")

# Card 4 Power
$BadgePower = $window.FindName("BadgePower")
$TxtBadgePower = $window.FindName("TxtBadgePower")
$TxtDescPower = $window.FindName("TxtDescPower")
$BtnAtivarPower = $window.FindName("BtnAtivarPower")

# Card 5 Clean
$BadgeLixo = $window.FindName("BadgeLixo")
$TxtBadgeLixo = $window.FindName("TxtBadgeLixo")
$TxtDescLixo = $window.FindName("TxtDescLixo")
$BtnLimparTudo = $window.FindName("BtnLimparTudo")

# Card 6 Startup
$BadgeStartup = $window.FindName("BadgeStartup")
$TxtBadgeStartup = $window.FindName("TxtBadgeStartup")
$TxtDescStartup = $window.FindName("TxtDescStartup")
$BtnGerenciadorTarefas = $window.FindName("BtnGerenciadorTarefas")

# Card 7 Monitor
$BadgeMonitor = $window.FindName("BadgeMonitor")
$TxtBadgeMonitor = $window.FindName("TxtBadgeMonitor")
$TxtDescMonitor = $window.FindName("TxtDescMonitor")
$BtnAjustarMonitor = $window.FindName("BtnAjustarMonitor")

# Card 8 Game Mode
$BadgeGameMode = $window.FindName("BadgeGameMode")
$TxtBadgeGameMode = $window.FindName("TxtBadgeGameMode")
$TxtDescGameMode = $window.FindName("TxtDescGameMode")
$BtnConfigGameMode = $window.FindName("BtnConfigGameMode")
$BtnMouseFix = $window.FindName("BtnMouseFix")

# Tab 2 Upgrade Advisor
$TxtNivelHardware = $window.FindName("TxtNivelHardware")
$BadgeTierHardware = $window.FindName("BadgeTierHardware")
$TxtTierHardware = $window.FindName("TxtTierHardware")
$ContainerRecomendacoes = $window.FindName("ContainerRecomendacoes")

# Tab 3 Checklist
$TxtScoreGeral = $window.FindName("TxtScoreGeral")
$BadgeScoreGeral = $window.FindName("BadgeScoreGeral")
$TxtScoreNumero = $window.FindName("TxtScoreNumero")
$ContainerChecklist = $window.FindName("ContainerChecklist")

# Tab 4 Riot Vanguard & Valorant Doctor
$TxtVanguardOverall = $window.FindName("TxtVanguardOverall")
$BadgeVanguardOverall = $window.FindName("BadgeVanguardOverall")
$TxtBadgeVanguardOverall = $window.FindName("TxtBadgeVanguardOverall")
$BadgeTpm = $window.FindName("BadgeTpm")
$TxtBadgeTpm = $window.FindName("TxtBadgeTpm")
$TxtDescTpm = $window.FindName("TxtDescTpm")
$BtnGuiaTpm = $window.FindName("BtnGuiaTpm")
$BadgeSecureBoot = $window.FindName("BadgeSecureBoot")
$TxtBadgeSecureBoot = $window.FindName("TxtBadgeSecureBoot")
$TxtDescSecureBoot = $window.FindName("TxtDescSecureBoot")
$BtnGuiaSecureBoot = $window.FindName("BtnGuiaSecureBoot")
$BadgeVgc = $window.FindName("BadgeVgc")
$TxtBadgeVgc = $window.FindName("TxtBadgeVgc")
$TxtDescVgc = $window.FindName("TxtDescVgc")
$BtnFixVgc = $window.FindName("BtnFixVgc")
$BadgeTestSigning = $window.FindName("BadgeTestSigning")
$TxtBadgeTestSigning = $window.FindName("TxtBadgeTestSigning")
$TxtDescTestSigning = $window.FindName("TxtDescTestSigning")
$BtnFixIntegrity = $window.FindName("BtnFixIntegrity")

# Tab 5 Rede & Ping Gamer
$TxtNetworkOverall = $window.FindName("TxtNetworkOverall")
$BadgeNetworkOverall = $window.FindName("BadgeNetworkOverall")
$TxtBadgeNetworkOverall = $window.FindName("TxtBadgeNetworkOverall")
$BadgeNagle = $window.FindName("BadgeNagle")
$TxtBadgeNagle = $window.FindName("TxtBadgeNagle")
$TxtDescNagle = $window.FindName("TxtDescNagle")
$BtnFixNagle = $window.FindName("BtnFixNagle")
$BadgeThrottling = $window.FindName("BadgeThrottling")
$TxtBadgeThrottling = $window.FindName("TxtBadgeThrottling")
$TxtDescThrottling = $window.FindName("TxtDescThrottling")
$BtnFixThrottling = $window.FindName("BtnFixThrottling")
$BadgeDns = $window.FindName("BadgeDns")
$TxtBadgeDns = $window.FindName("TxtBadgeDns")
$TxtDescDns = $window.FindName("TxtDescDns")
$BtnApplyCloudflareDns = $window.FindName("BtnApplyCloudflareDns")
$BtnApplyGoogleDns = $window.FindName("BtnApplyGoogleDns")
$BtnApplyDhcpDns = $window.FindName("BtnApplyDhcpDns")
$BadgePing = $window.FindName("BadgePing")
$TxtBadgePing = $window.FindName("TxtBadgePing")
$TxtDescPing = $window.FindName("TxtDescPing")
$BtnTestPing = $window.FindName("BtnTestPing")
$BtnFlushDns = $window.FindName("BtnFlushDns")

# Tab 6 Estimador de FPS
$TxtFpsSummary = $window.FindName("TxtFpsSummary")
$BadgeFpsBoost = $window.FindName("BadgeFpsBoost")
$TxtBadgeFpsBoost = $window.FindName("TxtBadgeFpsBoost")
$ContainerFpsGames = $window.FindName("ContainerFpsGames")

# Tab 7 Pós-Formatação & Apps (WinGet)
$TxtSetupSummary = $window.FindName("TxtSetupSummary")
$BadgeWingetStatus = $window.FindName("BadgeWingetStatus")
$TxtBadgeWingetStatus = $window.FindName("TxtBadgeWingetStatus")
$TxtSetupDriverInfo = $window.FindName("TxtSetupDriverInfo")
$BtnInstallGpuOfficial = $window.FindName("BtnInstallGpuOfficial")
$BtnTriggerWinUpdate = $window.FindName("BtnTriggerWinUpdate")
$BtnSelectEssentials = $window.FindName("BtnSelectEssentials")
$BtnSelectAllPkgs = $window.FindName("BtnSelectAllPkgs")
$BtnClearAllPkgs = $window.FindName("BtnClearAllPkgs")
$BtnDryRunSetup = $window.FindName("BtnDryRunSetup")
$BtnRunWingetInstall = $window.FindName("BtnRunWingetInstall")
$BadgeSetupRuntimes = $window.FindName("BadgeSetupRuntimes")
$TxtBadgeSetupRuntimes = $window.FindName("TxtBadgeSetupRuntimes")

$ChkPkgVcX64 = $window.FindName("ChkPkgVcX64")
$ChkPkgVcX86 = $window.FindName("ChkPkgVcX86")
$ChkPkgDirectX = $window.FindName("ChkPkgDirectX")
$ChkPkgDotNet8 = $window.FindName("ChkPkgDotNet8")
$ChkPkgSteam = $window.FindName("ChkPkgSteam")
$ChkPkgEpic = $window.FindName("ChkPkgEpic")
$ChkPkgUbisoft = $window.FindName("ChkPkgUbisoft")
$ChkPkgEaApp = $window.FindName("ChkPkgEaApp")
$ChkPkgGog = $window.FindName("ChkPkgGog")
$ChkPkgBattleNet = $window.FindName("ChkPkgBattleNet")
$ChkPkgDiscord = $window.FindName("ChkPkgDiscord")
$ChkPkgObs = $window.FindName("ChkPkgObs")
$ChkPkgAfterburner = $window.FindName("ChkPkgAfterburner")
$ChkPkgHwinfo = $window.FindName("ChkPkgHwinfo")
$ChkPkg7Zip = $window.FindName("ChkPkg7Zip")

# Tab League of Legends Optimizer
$TxtLolOverall = $window.FindName("TxtLolOverall")
$BtnLolOptimizeAll = $window.FindName("BtnLolOptimizeAll")
$BadgeLolOverall = $window.FindName("BadgeLolOverall")
$TxtBadgeLolOverall = $window.FindName("TxtBadgeLolOverall")

$BadgeLolGpuCpu = $window.FindName("BadgeLolGpuCpu")
$TxtBadgeLolGpuCpu = $window.FindName("TxtBadgeLolGpuCpu")
$TxtDescLolGpuCpu = $window.FindName("TxtDescLolGpuCpu")
$BtnLolGpuCpu = $window.FindName("BtnLolGpuCpu")

$BadgeLolInput = $window.FindName("BadgeLolInput")
$TxtBadgeLolInput = $window.FindName("TxtBadgeLolInput")
$TxtDescLolInput = $window.FindName("TxtDescLolInput")
$BtnLolInput = $window.FindName("BtnLolInput")

$BadgeLolCfg = $window.FindName("BadgeLolCfg")
$TxtBadgeLolCfg = $window.FindName("TxtBadgeLolCfg")
$TxtDescLolCfg = $window.FindName("TxtDescLolCfg")
$BtnLolApplyCfg = $window.FindName("BtnLolApplyCfg")
$BtnLolRestoreCfg = $window.FindName("BtnLolRestoreCfg")

$BadgeLolClient = $window.FindName("BadgeLolClient")
$TxtBadgeLolClient = $window.FindName("TxtBadgeLolClient")
$TxtDescLolClient = $window.FindName("TxtDescLolClient")
$BtnLolClientFast = $window.FindName("BtnLolClientFast")
$BtnLolClientNormal = $window.FindName("BtnLolClientNormal")

$BadgeLolCache = $window.FindName("BadgeLolCache")
$TxtBadgeLolCache = $window.FindName("TxtBadgeLolCache")
$TxtDescLolCache = $window.FindName("TxtDescLolCache")
$BtnLolCleanCache = $window.FindName("BtnLolCleanCache")
$BtnLolOpenFolder = $window.FindName("BtnLolOpenFolder")

$BadgeLolJitter = $window.FindName("BadgeLolJitter")
$TxtBadgeLolJitter = $window.FindName("TxtBadgeLolJitter")
$TxtDescLolJitter = $window.FindName("TxtDescLolJitter")
$BtnLolTestJitter = $window.FindName("BtnLolTestJitter")

# Tab Valorant & Deadlock Optimizer
$BtnSwitchValorant = $window.FindName("BtnSwitchValorant")
$BtnSwitchDeadlock = $window.FindName("BtnSwitchDeadlock")
$PanelValorant = $window.FindName("PanelValorant")
$PanelDeadlock = $window.FindName("PanelDeadlock")

# Valorant Controls
$TxtValOverall = $window.FindName("TxtValOverall")
$BtnValOptimizeAll = $window.FindName("BtnValOptimizeAll")
$BadgeValOverall = $window.FindName("BadgeValOverall")
$TxtBadgeValOverall = $window.FindName("TxtBadgeValOverall")

$BadgeValGpuCpu = $window.FindName("BadgeValGpuCpu")
$TxtBadgeValGpuCpu = $window.FindName("TxtBadgeValGpuCpu")
$TxtDescValGpuCpu = $window.FindName("TxtDescValGpuCpu")
$BtnValGpuCpu = $window.FindName("BtnValGpuCpu")

$BadgeValInput = $window.FindName("BadgeValInput")
$TxtBadgeValInput = $window.FindName("TxtBadgeValInput")
$TxtDescValInput = $window.FindName("TxtDescValInput")
$BtnValInput = $window.FindName("BtnValInput")

$BadgeValIni = $window.FindName("BadgeValIni")
$TxtBadgeValIni = $window.FindName("TxtBadgeValIni")
$TxtDescValIni = $window.FindName("TxtDescValIni")
$BtnValApplyIni = $window.FindName("BtnValApplyIni")
$BtnValRestoreIni = $window.FindName("BtnValRestoreIni")

$BadgeValVanguard = $window.FindName("BadgeValVanguard")
$TxtBadgeValVanguard = $window.FindName("TxtBadgeValVanguard")
$TxtDescValVanguard = $window.FindName("TxtDescValVanguard")
$BtnValFixVanguard = $window.FindName("BtnValFixVanguard")

$BadgeValCache = $window.FindName("BadgeValCache")
$TxtBadgeValCache = $window.FindName("TxtBadgeValCache")
$TxtDescValCache = $window.FindName("TxtDescValCache")
$BtnValCleanCache = $window.FindName("BtnValCleanCache")
$BtnValOpenConfig = $window.FindName("BtnValOpenConfig")

$BadgeValJitter = $window.FindName("BadgeValJitter")
$TxtBadgeValJitter = $window.FindName("TxtBadgeValJitter")
$TxtDescValJitter = $window.FindName("TxtDescValJitter")
$BtnValTestJitter = $window.FindName("BtnValTestJitter")

# Deadlock Controls
$TxtDlOverall = $window.FindName("TxtDlOverall")
$BtnDlOptimizeAll = $window.FindName("BtnDlOptimizeAll")
$BadgeDlOverall = $window.FindName("BadgeDlOverall")
$TxtBadgeDlOverall = $window.FindName("TxtBadgeDlOverall")

$BadgeDlGpuCpu = $window.FindName("BadgeDlGpuCpu")
$TxtBadgeDlGpuCpu = $window.FindName("TxtBadgeDlGpuCpu")
$TxtDescDlGpuCpu = $window.FindName("TxtDescDlGpuCpu")
$BtnDlGpuCpu = $window.FindName("BtnDlGpuCpu")

$BadgeDlInput = $window.FindName("BadgeDlInput")
$TxtBadgeDlInput = $window.FindName("TxtBadgeDlInput")
$TxtDescDlInput = $window.FindName("TxtDescDlInput")
$BtnDlInput = $window.FindName("BtnDlInput")

$BadgeDlAutoexec = $window.FindName("BadgeDlAutoexec")
$TxtBadgeDlAutoexec = $window.FindName("TxtBadgeDlAutoexec")
$TxtDescDlAutoexec = $window.FindName("TxtDescDlAutoexec")
$BtnDlApplyAutoexec = $window.FindName("BtnDlApplyAutoexec")
$BtnDlRestoreAutoexec = $window.FindName("BtnDlRestoreAutoexec")

$BadgeDlVideo = $window.FindName("BadgeDlVideo")
$TxtBadgeDlVideo = $window.FindName("TxtBadgeDlVideo")
$TxtDescDlVideo = $window.FindName("TxtDescDlVideo")
$BtnDlApplyVideo = $window.FindName("BtnDlApplyVideo")
$BtnDlRestoreVideo = $window.FindName("BtnDlRestoreVideo")

$BadgeDlCache = $window.FindName("BadgeDlCache")
$TxtBadgeDlCache = $window.FindName("TxtBadgeDlCache")
$TxtDescDlCache = $window.FindName("TxtDescDlCache")
$BtnDlCleanCache = $window.FindName("BtnDlCleanCache")
$BtnDlOpenFolder = $window.FindName("BtnDlOpenFolder")

$BadgeDlLaunch = $window.FindName("BadgeDlLaunch")
$TxtBadgeDlLaunch = $window.FindName("TxtBadgeDlLaunch")
$TxtDescDlLaunch = $window.FindName("TxtDescDlLaunch")
$BtnDlCopyLaunch = $window.FindName("BtnDlCopyLaunch")

# Helper function to set badge colors
function Set-BadgeColor($badge, $textBlock, $text, $type) {
    $textBlock.Text = $text
    switch ($type) {
        "success" {
            $badge.Background = [Windows.Media.BrushConverter]::new().ConvertFromString("#065F46")
            $textBlock.Foreground = [Windows.Media.BrushConverter]::new().ConvertFromString("#34D399")
        }
        "warning" {
            $badge.Background = [Windows.Media.BrushConverter]::new().ConvertFromString("#78350F")
            $textBlock.Foreground = [Windows.Media.BrushConverter]::new().ConvertFromString("#FBBF24")
        }
        "danger" {
            $badge.Background = [Windows.Media.BrushConverter]::new().ConvertFromString("#7F1D1D")
            $textBlock.Foreground = [Windows.Media.BrushConverter]::new().ConvertFromString("#F87171")
        }
        default {
            $badge.Background = [Windows.Media.BrushConverter]::new().ConvertFromString("#334155")
            $textBlock.Foreground = [Windows.Media.BrushConverter]::new().ConvertFromString("#94A3B8")
        }
    }
}

# Global state to track pending restart and hold scan results
$global:PendingRestart = $false
$global:PendingRestartActions = [System.Collections.Generic.List[string]]::new()
$global:RestartOnExitConfirmed = $false

# Helper function: Mark restart as pending and notify user (actual restart prompt runs on window close)
function Ask-RestartPrompt($actionDescription) {
    $global:PendingRestart = $true
    $summaryLine = ($actionDescription -split "`r?`n" | Where-Object { $_.Trim() -ne "" } | Select-Object -First 1)
    if ($summaryLine) {
        $summaryLine = $summaryLine.Trim()
        if (-not $global:PendingRestartActions.Contains($summaryLine)) {
            $global:PendingRestartActions.Add($summaryLine)
        }
    }
    $msg = "$actionDescription`n`nℹ️ Reinicialização pendente: o aviso para reiniciar o computador será exibido apenas quando você fechar o GameReady PC Doctor, para que você possa continuar aplicando outras otimizações."
    [System.Windows.MessageBox]::Show(
        $msg,
        "Otimização Aplicada",
        [System.Windows.MessageBoxButton]::OK,
        [System.Windows.MessageBoxImage]::Information
    ) | Out-Null
}

$global:DiagnosticState = @{}

# Function: Run Complete Audit Scan
function Run-AuditScan {
    $TxtSpecs.Text = "Analisando hardware e configurações do sistema..."

    # 1. CPU
    $cpuObj = Get-CimInstance Win32_Processor | Select-Object -First 1 Name, NumberOfCores, NumberOfLogicalProcessors
    $cpuName = $cpuObj.Name.Trim()
    $cpuCores = $cpuObj.NumberOfCores
    $cpuThreads = $cpuObj.NumberOfLogicalProcessors

    # 2. GPU
    $gpuObj = Get-CimInstance Win32_VideoController | Select-Object -First 1 Name, DriverVersion, AdapterRAM
    $gpuName = $gpuObj.Name
    $isIntegratedGpu = ($gpuName -match "Intel\(R\) HD|Intel\(R\) UHD|Iris|Radeon\(TM\) Graphics|Vega" -and $gpuName -notmatch "RTX|GTX|Radeon RX")

    # 3. Motherboard, OS & Chassis (Desktop vs Notebook)
    $boardObj = Get-CimInstance Win32_BaseBoard | Select-Object -First 1 Manufacturer, Product
    $boardInfo = "$($boardObj.Manufacturer) $($boardObj.Product)"

    $osObj = Get-CimInstance Win32_OperatingSystem -ErrorAction SilentlyContinue | Select-Object -First 1 Caption, BuildNumber
    $osCaption = if ($osObj -and $osObj.Caption) { $osObj.Caption.Trim() } else { "Windows" }
    $osBuild = if ($osObj -and $osObj.BuildNumber) { [int]$osObj.BuildNumber } else { 19045 }
    $isWin11 = ($osBuild -ge 22000)

    $hasBattery = $false
    try {
        $bat = @(Get-CimInstance Win32_Battery -ErrorAction SilentlyContinue)
        if ($bat.Count -gt 0) { $hasBattery = $true }
    } catch {}
    $chassisLabel = if ($hasBattery) { "Notebook Gamer" } else { "Desktop" }

    $global:DiagnosticState.OS = @{ Caption = $osCaption; Build = $osBuild; IsWin11 = $isWin11 }
    $global:DiagnosticState.Chassis = @{ IsLaptop = $hasBattery; Label = $chassisLabel }

    $TxtSpecs.Text = "$cpuName | $gpuName | Placa-Mãe: $boardInfo"

    # 4. Universal Resizable BAR / AMD SAM Check
    $gpuVendor = "NVIDIA"
    $rebarTechName = "Resizable BAR"
    if ($gpuName -match "AMD|Radeon|RX\s*\d") {
        $gpuVendor = "AMD"
        $rebarTechName = "AMD Smart Access Memory (SAM)"
    } elseif ($gpuName -match "Intel.*Arc") {
        $gpuVendor = "Intel"
        $rebarTechName = "Intel Arc Resizable BAR"
    }

    $rebarActive = $false
    $barTotal = 0
    $pcieGen = 3
    $pcieWidth = 16

    # Method A: NVIDIA via nvidia-smi
    $gpuTemp = $null
    if ($gpuVendor -eq "NVIDIA") {
        try {
            $nvidiaQuery = nvidia-smi -q 2>$null | Select-String -Pattern "BAR1 Memory Usage" -Context 0,2
            if ($nvidiaQuery) {
                foreach ($line in $nvidiaQuery.Context.PostContext) {
                    if ($line -match "Total\s*:\s*(\d+)\s*MiB") {
                        $barTotal = [int]$matches[1]
                        if ($barTotal -ge 2048) { $rebarActive = $true }
                    }
                }
            }
            $pcieRaw = nvidia-smi --query-gpu=pcie.link.gen.current,pcie.link.width.current --format=csv,noheader,nounits 2>$null
            if ($pcieRaw) {
                $parts = $pcieRaw.Trim().Split(',')
                if ($parts.Count -ge 2) {
                    $pcieGen = [int]$parts[0].Trim()
                    $pcieWidth = [int]$parts[1].Trim()
                }
            }
            $tRaw = nvidia-smi --query-gpu=temperature.gpu --format=csv,noheader,nounits 2>$null
            if ($tRaw) { $gpuTemp = [math]::Round([double]$tRaw.Trim(), 0) }
        } catch {}
    }

    # Method B: AMD Radeon SAM / Intel Arc via Registry Class check
    if (-not $rebarActive) {
        try {
            $gpuKeys = Get-ChildItem -Path 'HKLM:\SYSTEM\CurrentControlSet\Control\Class\{4d36e968-e325-11ce-bfc1-08002be10318}' -ErrorAction SilentlyContinue
            foreach ($k in $gpuKeys) {
                $prop = Get-ItemProperty -Path $k.PSPath -ErrorAction SilentlyContinue
                if ($prop.DriverDesc -and $prop.DriverDesc -match $gpuName) {
                    if ($prop.KMD_EnableSAM -eq 1 -or $prop.SAMStatus -eq 1 -or $prop.EnableLargePageSupport -eq 1) {
                        $rebarActive = $true
                        $barTotal = [math]::Round(($gpuObj.AdapterRAM / 1MB), 0)
                    }
                }
            }
        } catch {}
    }

    $global:DiagnosticState.Rebar = $rebarActive
    $global:DiagnosticState.BarTotal = $barTotal
    $global:DiagnosticState.PcieGen = $pcieGen
    $global:DiagnosticState.PcieWidth = $pcieWidth
    $global:DiagnosticState.Cpu = @{ Name = $cpuName; Cores = $cpuCores; Threads = $cpuThreads }
    $global:DiagnosticState.Gpu = @{ Name = $gpuName; Vendor = $gpuVendor; TechName = $rebarTechName; IsIntegrated = $isIntegratedGpu; Temp = $gpuTemp; DriverVersion = "$($gpuObj.DriverVersion)" }
    $global:DiagnosticState.Motherboard = $boardInfo

    $tempStr = if ($gpuTemp) { " | Temp GPU: $gpuTemp °C" } else { "" }
    $TxtSpecs.Text = "$cpuName | $gpuName$tempStr | Placa-Mãe: $boardInfo"

    if ($rebarActive) {
        $badgeText = if ($gpuVendor -eq "AMD") { "SAM ATIVADO" } else { "ATIVADO ($barTotal MiB)" }
        Set-BadgeColor $BadgeRebar $TxtBadgeRebar $badgeText "success"
        if ($gpuVendor -eq "AMD") {
            $TxtDescRebar.Text = "Excelente! O AMD Smart Access Memory (SAM) está ativo, permitindo acesso total à VRAM da Radeon."
        } else {
            $TxtDescRebar.Text = "Excelente! A CPU acessa toda a VRAM da sua GPU sem gargalo de barramento."
        }
        $BtnGuiaRebar.IsEnabled = $false
        $BtnGuiaRebar.Content = "✅ Ativo e Funcional"
    } else {
        $badgeText = if ($gpuVendor -eq "AMD") { "SAM DESATIVADO" } else { "DESATIVADO" }
        Set-BadgeColor $BadgeRebar $TxtBadgeRebar $badgeText "danger"
        if ($gpuVendor -eq "AMD") {
            $TxtDescRebar.Text = "O AMD Smart Access Memory (SAM) está desativado na BIOS. Ative para ganhar até 15% de FPS na sua Radeon."
        } else {
            $TxtDescRebar.Text = "Sua placa de vídeo está transferindo dados em blocos pequenos de 256MB. Ative na BIOS para ganho imediato de FPS."
        }
        $BtnGuiaRebar.IsEnabled = $true
        $BtnGuiaRebar.Content = "📘 Como Ativar na BIOS"
    }

    # 5. VBS / Core Isolation Check
    $vbsActive = $false
    try {
        $dg = Get-CimInstance -ClassName Win32_DeviceGuard -Namespace root\Microsoft\Windows\DeviceGuard -ErrorAction SilentlyContinue
        if ($dg -and $dg.VirtualizationBasedSecurityStatus -eq 2) {
            $vbsActive = $true
        }
    } catch {}

    $global:DiagnosticState.VBS = $vbsActive
    if (-not $vbsActive) {
        Set-BadgeColor $BadgeVbs $TxtBadgeVbs "DESATIVADO (IDEAL)" "success"
        $TxtDescVbs.Text = "Perfeito para jogos! Seus núcleos de CPU rodam com acesso direto ao hardware sem camada de virtualização."
    } else {
        Set-BadgeColor $BadgeVbs $TxtBadgeVbs "ATIVADO (GARGALO)" "warning"
        $TxtDescVbs.Text = "O Windows está rodando com isolamento de memória de segurança. Isso custa de 3% a 8% de FPS no seu processador."
    }

    # 6. RAM Check (Speed, Modules, Channels, Capacity)
    $ramModules = Get-CimInstance Win32_PhysicalMemory -ErrorAction SilentlyContinue
    $ramCount = $ramModules.Count
    $ramSpeed = ($ramModules | Select-Object -First 1).ConfiguredClockSpeed
    $ramCapGB = [math]::Round((($ramModules | Measure-Object -Property Capacity -Sum).Sum / 1GB), 0)
    $ramDual = ($ramCount -ge 2)

    $global:DiagnosticState.RAM = @{ 
        Speed = $ramSpeed; 
        Dual = $ramDual; 
        Cap = $ramCapGB; 
        Count = $ramCount 
    }

    if ($ramDual -and $ramSpeed -ge 3200) {
        Set-BadgeColor $BadgeRam $TxtBadgeRam "OTIMIZADA ($ramCapGB GB @ $ramSpeed MHz)" "success"
        $TxtDescRam.Text = "Dual Channel ativo e frequência XMP/DOCP configurada em alta velocidade ($ramSpeed MHz)."
    } elseif ($ramDual) {
        Set-BadgeColor $BadgeRam $TxtBadgeRam "DUAL-CHANNEL ($ramSpeed MHz)" "warning"
        $TxtDescRam.Text = "Dual Channel ativo, mas confira na BIOS se o perfil XMP/DOCP para frequências maiores está disponível."
    } else {
        Set-BadgeColor $BadgeRam $TxtBadgeRam "SINGLE CHANNEL ($ramCapGB GB)" "danger"
        $TxtDescRam.Text = "Apenas 1 canal de memória detectado. Adicionar outro pente dobra a largura de banda da CPU."
    }

    # 7. Power Plan Check
    $powerScheme = powercfg /getactivescheme
    $isMaxPerf = ($powerScheme -match "Desempenho M|Ultimate|High")
    $global:DiagnosticState.Power = $isMaxPerf

    if ($isMaxPerf) {
        Set-BadgeColor $BadgePower $TxtBadgePower "DESEMPENHO MÁXIMO" "success"
        $TxtDescPower.Text = "Excelente! O gerenciador de energia do Windows mantém os clocks de resposta imediata sem economia de clock."
        $BtnAtivarPower.IsEnabled = $false
        $BtnAtivarPower.Content = "✅ Já Configurado"
        $BtnAtivarPower.Background = [Windows.Media.BrushConverter]::new().ConvertFromString("#334155")
    } else {
        Set-BadgeColor $BadgePower $TxtBadgePower "EQUILIBRADO / COMUM" "warning"
        $TxtDescPower.Text = "O Windows pode reduzir clocks dinamicamente para poupar energia, gerando pequenos micro-stutters."
        $BtnAtivarPower.IsEnabled = $true
        $BtnAtivarPower.Content = "⚡ Ativar Desempenho Máximo (1 Clique)"
        $BtnAtivarPower.Background = [Windows.Media.BrushConverter]::new().ConvertFromString("#10B981")
    }

    # 8. Disk Space & Storage Type Check (SSD vs HDD vs NVMe for the EXACT C: Drive)
    $cDrive = Get-CimInstance Win32_LogicalDisk -Filter "DeviceID='C:'" -ErrorAction SilentlyContinue
    $diskFreeGB = [math]::Round(($cDrive.FreeSpace / 1GB), 1)
    $diskTotalGB = [math]::Round(($cDrive.Size / 1GB), 1)
    $diskPercentFree = [math]::Round((($cDrive.FreeSpace / $cDrive.Size) * 100), 1)

    # Associate C: partition directly to its physical drive (prevents picking secondary SATA drive)
    $cDisk = $null
    try {
        $cPart = Get-CimInstance Win32_LogicalDiskToPartition | Where-Object { $_.Dependent.DeviceID -eq 'C:' }
        if ($cPart) {
            $diskPart = Get-CimInstance Win32_DiskDriveToDiskPartition | Where-Object { $_.Dependent.DeviceID -eq $cPart.Antecedent.DeviceID }
            if ($diskPart) {
                $cDisk = Get-CimInstance Win32_DiskDrive | Where-Object { $_.DeviceID -eq $diskPart.Antecedent.DeviceID }
            }
        }
    } catch {}

    if (-not $cDisk) {
        $cDisk = Get-CimInstance Win32_DiskDrive | Select-Object -First 1
    }

    # Advanced Multi-Layer NVMe / SSD / HDD Detection
    $modelStr = "$($cDisk.Model)"
    $pnpStr = "$($cDisk.PNPDeviceID)"
    $interfaceStr = "$($cDisk.InterfaceType)"

    $isNVMe = ($pnpStr -match "NVME|VEN_NVME|DEV_NVME|PCI\\VEN" -or 
               $modelStr -match "NVMe|M\.2|PCIe|SN5\d\d|SN7\d\d|SN8\d\d|970\s*(?:EVO|PRO)|980|990|KC2500|KC3000|NM620|NM790|P3|P5|A2000|SX8200|S70|FireCuda|MP600|CS3030|VMD|Optane" -or
               $interfaceStr -match "NVMe")

    $isSSD = $isNVMe -or 
             ($modelStr -match "SSD|SATA SSD|EVO|BX500|MX500|A400|SU650|QVO|870|860|SanDisk|Solid State" -or
              $pnpStr -match "SSD|SOLID")

    if ($isNVMe) { $isSSD = $true }

    # Fallback to PhysicalDisk query if available
    if (-not $isSSD) {
        try {
            $phys = Get-PhysicalDisk | Where-Object { $_.FriendlyName -eq $cDisk.Model }
            if ($phys -and ($phys.MediaType -eq 'SSD' -or $phys.BusType -eq 'NVMe')) {
                $isSSD = $true
                if ($phys.BusType -eq 'NVMe') { $isNVMe = $true }
            }
        } catch {}
    }

    $driveTypeLabel = if ($isNVMe) { "NVMe M.2 SSD" } elseif ($isSSD) { "SATA SSD" } else { "HDD Mecânico" }

    $global:DiagnosticState.Storage = @{
        FreeGB = $diskFreeGB;
        TotalGB = $diskTotalGB;
        PercentFree = $diskPercentFree;
        IsSSD = $isSSD;
        IsNVMe = $isNVMe;
        DriveType = $driveTypeLabel;
        Model = $cDisk.Model
    }

    # 9. Universal Multi-GPU Shader Cache & Junk Scan (NVIDIA, AMD Radeon, Intel Arc & Windows)
    $junkBytes = 0
    $junkPaths = @(
        # NVIDIA Shader Caches
        (Join-Path $env:LOCALAPPDATA "NVIDIA\DXCache"),
        (Join-Path $env:LOCALAPPDATA "NVIDIA\GLCache"),
        (Join-Path $env:LOCALAPPDATA "D3DSCache"),
        # AMD Radeon Shader Caches
        (Join-Path $env:LOCALAPPDATA "AMD\DxCache"),
        (Join-Path $env:LOCALAPPDATA "AMD\GLCache"),
        (Join-Path $env:LOCALAPPDATA "AMD\D3DCache"),
        (Join-Path $env:LOCALAPPDATA "AMD\OglCache"),
        # Intel Arc Shader Caches
        (Join-Path $env:LOCALAPPDATA "Intel\ShaderCache"),
        (Join-Path $env:LOCALAPPDATA "Intel\DXCache"),
        # General & CrashDumps
        $env:TEMP,
        (Join-Path $env:LOCALAPPDATA "CrashDumps")
    )
    foreach ($p in $junkPaths) {
        if (Test-Path $p) {
            $junkBytes += (Get-ChildItem -Path $p -Recurse -File -Force -ErrorAction SilentlyContinue | Measure-Object -Property Length -Sum).Sum
        }
    }
    $junkMB = [math]::Round(($junkBytes / 1MB), 0)
    $global:DiagnosticState.JunkMB = $junkMB

    if ($junkMB -gt 5000) {
        $junkGB = [math]::Round(($junkMB / 1024), 1)
        Set-BadgeColor $BadgeLixo $TxtBadgeLixo "$junkGB GB ACUMULADOS" "danger"
        $TxtDescLixo.Text = "Muito lixo acumulado em caches de shaders antigos (NVIDIA/AMD/Intel) e temporários. Recomendado limpar para evitar stuttering."
    } elseif ($junkMB -gt 1000) {
        $junkGB = [math]::Round(($junkMB / 1024), 1)
        Set-BadgeColor $BadgeLixo $TxtBadgeLixo "$junkGB GB ENCONTRADOS" "warning"
        $TxtDescLixo.Text = "Caches de shaders de GPU e arquivos temporários podem ser esvaziados para liberar espaço no SSD."
    } else {
        Set-BadgeColor $BadgeLixo $TxtBadgeLixo "SISTEMA LIMPO ($junkMB MB)" "success"
        $TxtDescLixo.Text = "Seu SSD está livre de acúmulos pesados de shaders ou temporários."
    }

    # 10. Startup Bloat Check (Enabled vs Disabled)
    $allStartup = [System.Collections.Generic.List[PSObject]]::new()

    function Get-StartupEntryStatus($name, $isFolder, $isHKLM, $subKey = "Run") {
        $regKey = if ($isHKLM) {
            if ($isFolder) { "HKLM:\Software\Microsoft\Windows\CurrentVersion\Explorer\StartupApproved\StartupFolder" }
            else { "HKLM:\Software\Microsoft\Windows\CurrentVersion\Explorer\StartupApproved\$subKey" }
        } else {
            if ($isFolder) { "HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\StartupApproved\StartupFolder" }
            else { "HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\StartupApproved\$subKey" }
        }
        if (Test-Path $regKey) {
            $val = (Get-ItemProperty -Path $regKey -Name $name -ErrorAction SilentlyContinue).$name
            if ($null -ne $val -and $val.Length -gt 0) {
                if (($val[0] -band 1) -eq 1) { return "Disabled" }
                else { return "Enabled" }
            }
        }
        return "Enabled"
    }

    # 10.1 HKCU Run
    $hkcuRun = "HKCU:\Software\Microsoft\Windows\CurrentVersion\Run"
    if (Test-Path $hkcuRun) {
        (Get-ItemProperty $hkcuRun).PSObject.Properties | Where-Object { $_.Name -notmatch "^PS" } | ForEach-Object {
            $status = Get-StartupEntryStatus $_.Name $false $false "Run"
            $allStartup.Add([PSCustomObject]@{ Name = $_.Name; Status = $status; Location = "HKCU Run" })
        }
    }

    # 10.2 HKLM Run
    $hklmRun = "HKLM:\Software\Microsoft\Windows\CurrentVersion\Run"
    if (Test-Path $hklmRun) {
        (Get-ItemProperty $hklmRun).PSObject.Properties | Where-Object { $_.Name -notmatch "^PS" } | ForEach-Object {
            $status = Get-StartupEntryStatus $_.Name $false $true "Run"
            $allStartup.Add([PSCustomObject]@{ Name = $_.Name; Status = $status; Location = "HKLM Run" })
        }
    }

    # 10.3 HKLM Wow6432Node Run
    $hklmWowRun = "HKLM:\Software\Wow6432Node\Microsoft\Windows\CurrentVersion\Run"
    if (Test-Path $hklmWowRun) {
        (Get-ItemProperty $hklmWowRun).PSObject.Properties | Where-Object { $_.Name -notmatch "^PS" } | ForEach-Object {
            $status = Get-StartupEntryStatus $_.Name $false $true "Run32"
            $allStartup.Add([PSCustomObject]@{ Name = $_.Name; Status = $status; Location = "HKLM Wow6432 Run" })
        }
    }

    # 10.4 Startup Folders
    $userStartup = [Environment]::GetFolderPath("Startup")
    if (Test-Path $userStartup) {
        Get-ChildItem -Path $userStartup -File -ErrorAction SilentlyContinue | ForEach-Object {
            $status = Get-StartupEntryStatus $_.Name $true $false
            $allStartup.Add([PSCustomObject]@{ Name = $_.Name; Status = $status; Location = "User Startup Folder" })
        }
    }
    $commonStartup = [Environment]::GetFolderPath("CommonStartup")
    if (Test-Path $commonStartup) {
        Get-ChildItem -Path $commonStartup -File -ErrorAction SilentlyContinue | ForEach-Object {
            $status = Get-StartupEntryStatus $_.Name $true $true
            $allStartup.Add([PSCustomObject]@{ Name = $_.Name; Status = $status; Location = "Common Startup Folder" })
        }
    }

    $enabledCount = ($allStartup | Where-Object { $_.Status -eq "Enabled" }).Count
    $disabledCount = ($allStartup | Where-Object { $_.Status -eq "Disabled" }).Count
    $totalStartupCount = $allStartup.Count

    $global:DiagnosticState.Startup = @{
        Total = $totalStartupCount
        Enabled = $enabledCount
        Disabled = $disabledCount
        Items = $allStartup
    }
    $global:DiagnosticState.StartupCount = $enabledCount

    if ($enabledCount -gt 7) {
        Set-BadgeColor $BadgeStartup $TxtBadgeStartup "$enabledCount HABILITADOS ($disabledCount DESATIVADOS)" "warning"
        $TxtDescStartup.Text = "$enabledCount aplicativos habilitados e $disabledCount desabilitados iniciando com o Windows (Total: $totalStartupCount). Desative lançadores desnecessários para acelerar o boot e liberar RAM."
    } else {
        Set-BadgeColor $BadgeStartup $TxtBadgeStartup "$enabledCount HABILITADOS ($disabledCount DESATIVADOS)" "success"
        $TxtDescStartup.Text = "Excelente! $enabledCount aplicativos habilitados e $disabledCount desabilitados no boot (Total: $totalStartupCount). Inicialização rápida e consumo mínimo de memória em repouso."
    }

    # 11. Monitor Refresh Rate (Hz) & Resolution Check
    $currentHz = 60
    $resX = 1920
    $resY = 1080
    try {
        $video = Get-CimInstance Win32_VideoController | Where-Object { $_.CurrentRefreshRate -gt 0 } | Select-Object -First 1
        if ($video) {
            $currentHz = [int]$video.CurrentRefreshRate
            if ($currentHz -eq 143) { $currentHz = 144 }
            if ($currentHz -eq 164) { $currentHz = 165 }
            if ($currentHz -eq 239) { $currentHz = 240 }
            $resX = [int]$video.CurrentHorizontalResolution
            $resY = [int]$video.CurrentVerticalResolution
        }
    } catch {}

    # Detect Max Supported Hz from EDID
    $maxHz = $currentHz
    try {
        $modes = Get-CimInstance -Namespace root\wmi -ClassName WmiMonitorListedSupportedSourceModes -ErrorAction SilentlyContinue
        if ($modes) {
            foreach ($m in $modes.MonitorSourceModes) {
                if ($m.VerticalRefreshRateDenominator -gt 0) {
                    $val = [math]::Round($m.VerticalRefreshRateNumerator / $m.VerticalRefreshRateDenominator)
                    if ($val -gt $maxHz) { $maxHz = $val }
                }
            }
        }
    } catch {}

    $isMonitorThrottled = ($maxHz -gt $currentHz -and ($maxHz - $currentHz) -ge 15)
    $global:DiagnosticState.Monitor = @{
        CurrentHz = $currentHz;
        MaxHz = $maxHz;
        ResX = $resX;
        ResY = $resY;
        IsThrottled = $isMonitorThrottled
    }

    if ($isMonitorThrottled) {
        Set-BadgeColor $BadgeMonitor $TxtBadgeMonitor "TRAVADO ($currentHz Hz)" "danger"
        $TxtDescMonitor.Text = "ALERTA: Seu monitor suporta até $maxHz Hz, mas o Windows está travado em $currentHz Hz! Clique abaixo para liberar a fluidez total."
    } elseif ($currentHz -ge 120) {
        Set-BadgeColor $BadgeMonitor $TxtBadgeMonitor "ALTA TAXA ($currentHz Hz)" "success"
        $TxtDescMonitor.Text = "Excelente! Monitor operando em alta fluidez ($currentHz Hz em ${resX}x${resY}) para menor latência."
    } else {
        Set-BadgeColor $BadgeMonitor $TxtBadgeMonitor "PADRÃO ($currentHz Hz)" "success"
        $TxtDescMonitor.Text = "Monitor operando na taxa nativa de $currentHz Hz em ${resX}x${resY}."
    }

    # 12. Windows Game Mode & Latency
    $gameModeActive = $true
    try {
        $gmVal = (Get-ItemProperty -Path 'HKCU:\Software\Microsoft\GameBar' -Name 'AutoGameModeEnabled' -ErrorAction SilentlyContinue).AutoGameModeEnabled
        if ($null -ne $gmVal -and $gmVal -eq 0) { $gameModeActive = $false }
    } catch {}

    # Mouse Acceleration & Input Lag Check
    $mouseAccelOff = $true
    try {
        $mSpeed = (Get-ItemProperty -Path 'HKCU:\Control Panel\Mouse' -Name 'MouseSpeed' -ErrorAction SilentlyContinue).MouseSpeed
        if ($mSpeed -and $mSpeed -ne "0") { $mouseAccelOff = $false }
    } catch {}

    $hagsActive = $false
    try {
        $hVal = (Get-ItemProperty -Path 'HKLM:\SYSTEM\CurrentControlSet\Control\GraphicsDrivers' -Name 'HwSchMode' -ErrorAction SilentlyContinue).HwSchMode
        if ($hVal -eq 2) { $hagsActive = $true }
    } catch {}

    $global:DiagnosticState.GameMode = $gameModeActive
    $global:DiagnosticState.MouseAccelOff = $mouseAccelOff
    $global:DiagnosticState.HAGS = $hagsActive

    if ($gameModeActive -and $mouseAccelOff) {
        Set-BadgeColor $BadgeGameMode $TxtBadgeGameMode "OTIMIZADO" "success"
        $TxtDescGameMode.Text = "Modo de Jogo ativo e mira 1:1 calibrada sem aceleração artificial no ponteiro."
    } elseif ($gameModeActive) {
        Set-BadgeColor $BadgeGameMode $TxtBadgeGameMode "MIRA ACELERADA" "warning"
        $TxtDescGameMode.Text = "Modo de Jogo ativo, mas a aceleração do mouse está ligada. Clique em 'Mira 1:1' para desligar."
    } else {
        Set-BadgeColor $BadgeGameMode $TxtBadgeGameMode "DESATIVADO" "warning"
        $TxtDescGameMode.Text = "O Modo de Jogo está desligado. Recomenda-se ativar para garantir prioridade de CPU para os jogos."
    }

    # Update Tab 1 Dynamic Per-Component Diagnostics
    Update-HardwareSpecificDiagnosticsTab

    # Update Tab 2: Individual Upgrade Advisor
    Update-UpgradeAdvisorTab

    # Update Tab 3: Success Checklist
    Update-ChecklistTab

    # Update Tab 4: Riot Vanguard & Valorant Doctor
    Update-VanguardTab

    # Update Tab 5: Rede & Ping Gamer
    Update-NetworkTab

    # Update Tab 6: Calculadora Visual de FPS por Jogo
    Update-FpsEstimatorTab

    # Update Tab 7: Pós-Formatação, Drivers & Apps Gamer
    Update-PostFormatSetupTab

    # Update Tab League of Legends Optimizer
    Update-LolOptimizerTab

    # Update Tab Valorant & Deadlock Optimizer
    Update-ValorantOptimizerTab
    Update-DeadlockOptimizerTab
}

# ==============================================================================
# TAB 1: DYNAMIC PER-COMPONENT HARDWARE & OS DIAGNOSTIC ENGINE
# ==============================================================================

function Invoke-SpecOptimizationByKey([string]$key) {
    $diag = $global:DiagnosticState
    if (-not $diag) { return }

    switch ($key) {
        "CPU" {
            # Quantum / Foreground priority boost for games + Core Unparking on AC
            [Microsoft.Win32.Registry]::SetValue("HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\PriorityControl", "Win32PrioritySeparation", 38, [Microsoft.Win32.RegistryValueKind]::DWord)
            powercfg /setacvalueindex SCHEME_CURRENT SUB_PROCESSOR CPMINCORES 100 2>$null
            powercfg /setactive SCHEME_CURRENT 2>$null
        }
        "GPU" {
            # MMCSS Games Task Priority (Official Windows Multimedia Class Scheduler)
            $mmcssGames = "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Games"
            [Microsoft.Win32.Registry]::SetValue($mmcssGames, "GPU Priority", 8, [Microsoft.Win32.RegistryValueKind]::DWord)
            [Microsoft.Win32.Registry]::SetValue($mmcssGames, "Priority", 6, [Microsoft.Win32.RegistryValueKind]::DWord)
            [Microsoft.Win32.Registry]::SetValue($mmcssGames, "Scheduling Category", "High", [Microsoft.Win32.RegistryValueKind]::String)
            [Microsoft.Win32.Registry]::SetValue($mmcssGames, "SFIO Priority", "High", [Microsoft.Win32.RegistryValueKind]::String)

            if ($diag.Gpu.Vendor -eq "NVIDIA" -and $diag.OS.Build -ge 19041) {
                [Microsoft.Win32.Registry]::SetValue("HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\GraphicsDrivers", "HwSchMode", 2, [Microsoft.Win32.RegistryValueKind]::DWord)
            } elseif ($diag.Gpu.Vendor -eq "AMD") {
                try {
                    $gpuKeys = Get-ChildItem -Path 'HKLM:\SYSTEM\CurrentControlSet\Control\Class\{4d36e968-e325-11ce-bfc1-08002be10318}' -ErrorAction SilentlyContinue
                    foreach ($k in $gpuKeys) {
                        $prop = Get-ItemProperty -Path $k.PSPath -ErrorAction SilentlyContinue
                        if ($null -ne $prop.EnableUlps) {
                            Set-ItemProperty -Path $k.PSPath -Name "EnableUlps" -Value 0 -ErrorAction SilentlyContinue
                        }
                    }
                } catch {}
            }
            if ($diag.Gpu.IsIntegrated) {
                [Microsoft.Win32.Registry]::SetValue("HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Themes\Personalize", "EnableTransparency", 0, [Microsoft.Win32.RegistryValueKind]::DWord)
            }
        }
        "RAM" {
            # Match SvcHostSplitThresholdInKB to exact installed physical RAM
            $ramKB = [int]([math]::Max(4, [int]$diag.RAM.Cap) * 1024 * 1024)
            [Microsoft.Win32.Registry]::SetValue("HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control", "SvcHostSplitThresholdInKB", $ramKB, [Microsoft.Win32.RegistryValueKind]::DWord)
            if ($diag.RAM.Cap -le 16) {
                [Microsoft.Win32.Registry]::SetValue("HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications", "GlobalUserDisabled", 1, [Microsoft.Win32.RegistryValueKind]::DWord)
            }
        }
        "Storage" {
            if ($diag.Storage.IsSSD) {
                fsutil behavior set disablelastaccess 1 2>$null | Out-Null
                fsutil behavior set DisableDeleteNotification 0 2>$null | Out-Null
            } else {
                # HDD: Keep SysMain enabled to accelerate asset loading
                $sm = Get-Service -Name "SysMain" -ErrorAction SilentlyContinue
                if ($sm) {
                    Set-Service -Name "SysMain" -StartupType Automatic -ErrorAction SilentlyContinue
                    if ($sm.Status -ne "Running") { Start-Service -Name "SysMain" -ErrorAction SilentlyContinue }
                }
            }
        }
        "OS" {
            [Microsoft.Win32.Registry]::SetValue("HKEY_CURRENT_USER\Software\Microsoft\GameBar", "AutoGameModeEnabled", 1, [Microsoft.Win32.RegistryValueKind]::DWord)
            [Microsoft.Win32.Registry]::SetValue("HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\GameDVR", "AppCaptureEnabled", 0, [Microsoft.Win32.RegistryValueKind]::DWord)
            [Microsoft.Win32.Registry]::SetValue("HKEY_CURRENT_USER\System\GameConfigStore", "GameDVR_Enabled", 0, [Microsoft.Win32.RegistryValueKind]::DWord)
            [Microsoft.Win32.Registry]::SetValue("HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\DeliveryOptimization", "DODownloadMode", 0, [Microsoft.Win32.RegistryValueKind]::DWord)
            Set-ItemProperty -Path 'HKCU:\Control Panel\Mouse' -Name 'MouseSpeed' -Value '0' -ErrorAction SilentlyContinue
            Set-ItemProperty -Path 'HKCU:\Control Panel\Mouse' -Name 'MouseThreshold1' -Value '0' -ErrorAction SilentlyContinue
            Set-ItemProperty -Path 'HKCU:\Control Panel\Mouse' -Name 'MouseThreshold2' -Value '0' -ErrorAction SilentlyContinue
        }
        "Power" {
            powercfg -duplicatescheme e9a42b02-d5df-448d-aa00-03f14749eb61 2>$null | Out-Null
            $schemes = powercfg /list
            $guid = $null
            foreach ($line in $schemes) {
                if ($line -match "([a-f0-9\-]{36})\s+\((?:Desempenho M|Ultimate)") { $guid = $matches[1]; break }
            }
            if ($guid) { powercfg /setactive $guid 2>$null | Out-Null }
            else { powercfg /setactive 8c5e7fda-e8bf-4a96-9a85-a6e23a8c635c 2>$null | Out-Null }
            # Disable PCIe Link State Power Management (ASPM) on AC for zero GPU/NVMe wakeup latency
            powercfg /setacvalueindex SCHEME_CURRENT SUB_PCIEXPRESS ASPM 0 2>$null
            powercfg /setactive SCHEME_CURRENT 2>$null
        }
    }
}

function Update-HardwareSpecificDiagnosticsTab {
    $ContainerSpecOptimizations.Children.Clear()
    $diag = $global:DiagnosticState
    if (-not $diag -or -not $diag.Cpu) { return }

    $cpuName = $diag.Cpu.Name
    $cpuCores = [int]$diag.Cpu.Cores
    $cpuThreads = [int]$diag.Cpu.Threads
    $gpuName = $diag.Gpu.Name
    $gpuVendor = $diag.Gpu.Vendor
    $isIgpu = $diag.Gpu.IsIntegrated
    $ramGB = [int]$diag.RAM.Cap
    $ramSpeed = $diag.RAM.Speed
    $ramDual = $diag.RAM.Dual
    $diskType = $diag.Storage.DriveType
    $isSSD = $diag.Storage.IsSSD
    $osCaption = $diag.OS.Caption
    $osBuild = [int]$diag.OS.Build
    $isWin11 = $diag.OS.IsWin11
    $chassisLabel = $diag.Chassis.Label

    $TxtSpecProfileSummary.Text = "Perfil detectado neste PC ($chassisLabel): $cpuName ($cpuCores N/$cpuThreads T) | $gpuName | $ramGB GB RAM @ $ramSpeed MHz | Disco C: $diskType | $osCaption (Build $osBuild)."

    [System.Collections.Generic.List[PSObject]]$specCards = [System.Collections.Generic.List[PSObject]]::new()

    # 1. CPU Audit (Win32PrioritySeparation + Core Unpark)
    $win32Prio = [Microsoft.Win32.Registry]::GetValue("HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\PriorityControl", "Win32PrioritySeparation", 2)
    $cpuOptOk = ([int]$win32Prio -eq 38)
    $cpuArchHint = if ($cpuName -match "AMD|Ryzen") {
        if ($cpuName -match "X3D") { "Arquitetura AMD Ryzen X3D detectada (3D V-Cache sensível a latência de threads)." }
        else { "Arquitetura AMD Ryzen detectada ($cpuCores núcleos / $cpuThreads threads)." }
    } elseif ($cpuName -match "1[2-5]\d{3}|Ultra") {
        "Arquitetura Intel Híbrida (P-Cores + E-Cores) detectada ($cpuCores núcleos / $cpuThreads threads)."
    } else {
        "Processador $cpuCores núcleos / $cpuThreads threads detectado."
    }
    $specCards.Add([PSCustomObject]@{
        Key = "CPU"
        Title = "🖥️ Processador (CPU)"
        Subtitle = $cpuName
        IsOk = $cpuOptOk
        BadgeText = if ($cpuOptOk) { "QUANTUM 0x26 OK" } else { "OTIMIZAR CPU" }
        Desc = "$cpuArchHint $(if ($cpuOptOk) { 'Win32PrioritySeparation=0x26 ativo: o Windows prioriza a janela do jogo e mantém 100% dos núcleos ativos na tomada.' } else { 'O escalonamento padrão divide tempo de CPU igualmente com apps em fundo. Aplicar Quantum 0x26 + Core Unpark reduz micro-stuttering.' })"
        BtnText = if ($cpuOptOk) { "✅ CPU Priorizada p/ Jogos" } else { "⚡ Priorizar CPU p/ Jogos (0x26 + Unpark)" }
    })

    # 2. GPU Audit (MMCSS Games + Vendor-Specific: NVIDIA HAGS / AMD ULPS / iGPU Transparency)
    $mmcssGames = "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Games"
    $mmGpuPrio = [Microsoft.Win32.Registry]::GetValue($mmcssGames, "GPU Priority", 0)
    $mmSched = [Microsoft.Win32.Registry]::GetValue($mmcssGames, "Scheduling Category", "")
    $mmOk = ([int]$mmGpuPrio -eq 8 -and "$mmSched" -eq "High")

    $vendorOk = $true
    $gpuAdvice = ""
    if ($gpuVendor -eq "NVIDIA" -and $osBuild -ge 19041) {
        $hagsVal = [Microsoft.Win32.Registry]::GetValue("HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\GraphicsDrivers", "HwSchMode", 0)
        $vendorOk = ([int]$hagsVal -eq 2)
        $gpuAdvice = "NVIDIA detectada: agendamento MMCSS Games + HAGS (Hardware-Accelerated GPU Scheduling) reduzem fila de renderização e liberam DLSS 3/Reflex."
    } elseif ($gpuVendor -eq "AMD") {
        $ulpsActive = $false
        try {
            $gpuKeys = Get-ChildItem -Path 'HKLM:\SYSTEM\CurrentControlSet\Control\Class\{4d36e968-e325-11ce-bfc1-08002be10318}' -ErrorAction SilentlyContinue
            foreach ($k in $gpuKeys) {
                $prop = Get-ItemProperty -Path $k.PSPath -ErrorAction SilentlyContinue
                if ($null -ne $prop.EnableUlps -and [int]$prop.EnableUlps -eq 1) { $ulpsActive = $true }
            }
        } catch {}
        $vendorOk = (-not $ulpsActive)
        $gpuAdvice = "AMD Radeon detectada: desativar ULPS (Ultra Low Power State) evita quedas bruscas de clock e engasgos + prioridade MMCSS Games."
    } elseif ($isIgpu) {
        $transp = [Microsoft.Win32.Registry]::GetValue("HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Themes\Personalize", "EnableTransparency", 1)
        $vendorOk = ([int]$transp -eq 0)
        $gpuAdvice = "Vídeo Integrado (iGPU) detectado: desativar transparências do Windows e priorizar MMCSS economiza banda compartilhada de VRAM/RAM."
    } else {
        $gpuAdvice = "GPU dedicada detectada: configura prioridade máxima MMCSS Games (GPU Priority=8, Scheduling=High) no agendador DirectX."
    }
    $gpuSpecOk = ($mmOk -and $vendorOk)
    $specCards.Add([PSCustomObject]@{
        Key = "GPU"
        Title = "🎮 Placa de Vídeo ($gpuVendor)"
        Subtitle = $gpuName
        IsOk = $gpuSpecOk
        BadgeText = if ($gpuSpecOk) { "GPU OTIMIZADA" } else { "OTIMIZAR $gpuVendor" }
        Desc = $gpuAdvice
        BtnText = if ($gpuSpecOk) { "✅ GPU & MMCSS Ativos" } else { "⚡ Otimizar GPU ($gpuVendor) & MMCSS" }
    })

    # 3. RAM Audit (SvcHostSplitThresholdInKB matched to physical RAM + Background Apps if <=16GB)
    $expectedKB = [int]([math]::Max(4, $ramGB) * 1024 * 1024)
    $currSplit = [Microsoft.Win32.Registry]::GetValue("HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control", "SvcHostSplitThresholdInKB", 380000)
    $splitOk = ([int]$currSplit -ge ($expectedKB - 1024))
    $bgOk = $true
    if ($ramGB -le 16) {
        $bgVal = [Microsoft.Win32.Registry]::GetValue("HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications", "GlobalUserDisabled", 0)
        $bgOk = ([int]$bgVal -eq 1)
    }
    $ramSpecOk = ($splitOk -and $bgOk)
    $ramChanNote = if ($ramDual) { "Dual-Channel ativo" } else { "Single-Channel (considere 2º pente)" }
    $specCards.Add([PSCustomObject]@{
        Key = "RAM"
        Title = "🧠 Memória RAM ($ramGB GB)"
        Subtitle = "$ramGB GB @ $ramSpeed MHz ($ramChanNote)"
        IsOk = $ramSpecOk
        BadgeText = if ($ramSpecOk) { "CALIBRADA ($ramGB GB)" } else { "OTIMIZAR RAM" }
        Desc = if ($ramGB -le 16) {
            "PC com $ramGB GB: calibra SvcHostSplitThresholdInKB exatamente para $ramGB GB e bloqueia apps UWP em segundo plano para sobrar memória livre nos jogos."
        } else {
            "PC com $ramGB GB: calibra SvcHostSplitThresholdInKB para $ramGB GB, consolidando serviços do Windows e reduzindo trocas de contexto na CPU."
        }
        BtnText = if ($ramSpecOk) { "✅ RAM Calibrada" } else { "⚡ Calibrar RAM ($ramGB GB) & Fundo" }
    })

    # 4. Storage C: Audit (SSD NTFS LastAccess + TRIM vs HDD SysMain)
    $storageSpecOk = $false
    $storageDesc = ""
    if ($isSSD) {
        $laDisabled = $false
        $trimEnabled = $true
        try {
            $laOut = (fsutil behavior query disablelastaccess 2>$null) -join " "
            if ($laOut -match "=\s*1\b|=\s*3\b") { $laDisabled = $true }
            $trOut = (fsutil behavior query DisableDeleteNotification 2>$null) -join " "
            if ($trOut -match "=\s*1\b") { $trimEnabled = $false }
        } catch {}
        $storageSpecOk = ($laDisabled -and $trimEnabled)
        $storageDesc = "Unidade C: é $diskType ($($diag.Storage.Model)). Desativar o carimbo 'Last Access' NTFS e garantir TRIM ativo evita escritas inúteis e micro-travadas ao carregar mapas."
    } else {
        $sm = Get-Service -Name "SysMain" -ErrorAction SilentlyContinue
        $storageSpecOk = ($null -ne $sm -and $sm.StartType -eq "Automatic")
        $storageDesc = "Unidade C: é HDD Mecânico ($($diag.Storage.Model)). Diferente de SSDs, em HDDs o serviço SysMain DEVE ficar ligado para pré-carregar arquivos e evitar travamentos."
    }
    $specCards.Add([PSCustomObject]@{
        Key = "Storage"
        Title = "💾 Armazenamento ($diskType)"
        Subtitle = "$($diag.Storage.Model) ($($diag.Storage.FreeGB) GB livres)"
        IsOk = $storageSpecOk
        BadgeText = if ($storageSpecOk) { "DISCO OTIMIZADO" } else { "OTIMIZAR DISCO" }
        Desc = $storageDesc
        BtnText = if ($storageSpecOk) { "✅ Disco Otimizado" } elseif ($isSSD) { "⚡ Otimizar SSD (NTFS + TRIM)" } else { "⚡ Garantir SysMain no HDD" }
    })

    # 5. Windows OS Audit (Game Mode + GameDVR Off + Mouse 1:1 + Delivery Optimization P2P Off)
    $dvrApp = [Microsoft.Win32.Registry]::GetValue("HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\GameDVR", "AppCaptureEnabled", 1)
    $doMode = [Microsoft.Win32.Registry]::GetValue("HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\DeliveryOptimization", "DODownloadMode", -1)
    $osSpecOk = ($diag.GameMode -and $diag.MouseAccelOff -and [int]$dvrApp -eq 0 -and [int]$doMode -eq 0)
    $winTag = if ($isWin11) { "Windows 11 (Build $osBuild)" } else { "Windows 10 (Build $osBuild)" }
    $specCards.Add([PSCustomObject]@{
        Key = "OS"
        Title = "🪟 Sistema Operacional"
        Subtitle = $winTag
        IsOk = $osSpecOk
        BadgeText = if ($osSpecOk) { "WINDOWS OTIMIZADO" } else { "OTIMIZAR WINDOWS" }
        Desc = "Ativa Modo de Jogo, desliga gravação oculta GameDVR, aplica Mira 1:1 (MouseSpeed=0) e bloqueia upload P2P do Windows Update (Delivery Optimization) para não dar lag."
        BtnText = if ($osSpecOk) { "✅ Windows Calibrado" } else { "⚡ Otimizar Windows p/ Jogos" }
    })

    # 6. Chassis & Power Audit (Desktop vs Notebook + PCIe ASPM Off)
    $powerSpecOk = $diag.Power
    $specCards.Add([PSCustomObject]@{
        Key = "Power"
        Title = "💻 Chassi & Energia ($chassisLabel)"
        Subtitle = if ($diag.Chassis.IsLaptop) { "Perfil Notebook Gamer (Tomada AC)" } else { "Perfil Desktop (Performance Máxima)" }
        IsOk = $powerSpecOk
        BadgeText = if ($powerSpecOk) { "ENERGIA MÁXIMA" } else { "OTIMIZAR ENERGIA" }
        Desc = if ($diag.Chassis.IsLaptop) {
            "Notebook detectado: ativa Desempenho Máximo e desliga economia PCIe Link State (ASPM) na tomada para a GPU dedicada e NVMe não sofrerem throttling (jogue conectado)."
        } else {
            "Desktop detectado: ativa Desempenho Máximo e desliga economia de energia PCIe Link State (ASPM) para resposta instantânea da placa de vídeo e SSD."
        }
        BtnText = if ($powerSpecOk) { "✅ Energia no Máximo" } else { "⚡ Otimizar Energia ($chassisLabel)" }
    })

    $doneCount = @($specCards | Where-Object { $_.IsOk -eq $true }).Count
    $totalCount = $specCards.Count
    if ($doneCount -eq $totalCount) {
        Set-BadgeColor $BadgeSpecOverall $TxtBadgeSpecOverall "100% OTIMIZADO P/ ESTE PC" "success"
    } else {
        Set-BadgeColor $BadgeSpecOverall $TxtBadgeSpecOverall "$doneCount/$totalCount OTIMIZADOS" "warning"
    }

    $global:DiagnosticState.SpecDiagnostics = $specCards

    for ($i = 0; $i -lt $specCards.Count; $i++) {
        $sc = $specCards[$i]
        $card = New-Object Windows.Controls.Border
        $card.Background = [Windows.Media.BrushConverter]::new().ConvertFromString("#1E2235")
        $card.CornerRadius = New-Object Windows.CornerRadius(12)
        $card.Padding = New-Object Windows.Thickness(16)
        $marginRight = if (($i % 2) -eq 0) { 8 } else { 0 }
        $marginLeft = if (($i % 2) -eq 1) { 8 } else { 0 }
        $card.Margin = New-Object Windows.Thickness($marginLeft, 0, $marginRight, 12)

        $stack = New-Object Windows.Controls.StackPanel

        $hdr = New-Object Windows.Controls.Grid
        $hdr.Margin = New-Object Windows.Thickness(0, 0, 0, 4)
        $tTitle = New-Object Windows.Controls.TextBlock
        $tTitle.Text = $sc.Title
        $tTitle.FontSize = 14.5
        $tTitle.FontWeight = "Bold"
        $tTitle.Foreground = [Windows.Media.BrushConverter]::new().ConvertFromString("#F8FAFC")
        $null = $hdr.Children.Add($tTitle)

        $bBadge = New-Object Windows.Controls.Border
        $bBadge.HorizontalAlignment = "Right"
        $bBadge.CornerRadius = New-Object Windows.CornerRadius(6)
        $bBadge.Padding = New-Object Windows.Thickness(8, 2, 8, 2)
        $bBadge.Background = [Windows.Media.BrushConverter]::new().ConvertFromString($(if ($sc.IsOk) { "#065F46" } else { "#78350F" }))
        $bTxt = New-Object Windows.Controls.TextBlock
        $bTxt.Text = $sc.BadgeText
        $bTxt.FontSize = 10.5
        $bTxt.FontWeight = "Bold"
        $bTxt.Foreground = [Windows.Media.BrushConverter]::new().ConvertFromString($(if ($sc.IsOk) { "#34D399" } else { "#FBBF24" }))
        $bBadge.Child = $bTxt
        $null = $hdr.Children.Add($bBadge)
        $null = $stack.Children.Add($hdr)

        $tSub = New-Object Windows.Controls.TextBlock
        $tSub.Text = $sc.Subtitle
        $tSub.FontSize = 11.5
        $tSub.FontWeight = "SemiBold"
        $tSub.Foreground = [Windows.Media.BrushConverter]::new().ConvertFromString("#38BDF8")
        $tSub.Margin = New-Object Windows.Thickness(0, 0, 0, 6)
        $null = $stack.Children.Add($tSub)

        $tDesc = New-Object Windows.Controls.TextBlock
        $tDesc.Text = $sc.Desc
        $tDesc.TextWrapping = "Wrap"
        $tDesc.FontSize = 11.5
        $tDesc.Foreground = [Windows.Media.BrushConverter]::new().ConvertFromString("#94A3B8")
        $tDesc.Margin = New-Object Windows.Thickness(0, 0, 0, 12)
        $tDesc.MinHeight = 40
        $null = $stack.Children.Add($tDesc)

        $btn = New-Object Windows.Controls.Button
        $btn.Content = $sc.BtnText
        $btn.Tag = $sc.Key
        $btn.IsEnabled = (-not $sc.IsOk)
        $btn.Background = [Windows.Media.BrushConverter]::new().ConvertFromString($(if ($sc.IsOk) { "#334155" } else { "#10B981" }))
        $btn.Add_Click({
            param($sender, $e)
            try {
                Invoke-SpecOptimizationByKey -key ([string]$sender.Tag)
                Run-AuditScan
                Ask-RestartPrompt "Otimização aplicada com sucesso para $($sender.Tag)!"
            } catch {
                [System.Windows.MessageBox]::Show("Erro ao aplicar otimização ($($sender.Tag)): $_", "Erro", [System.Windows.MessageBoxButton]::OK, [System.Windows.MessageBoxImage]::Error)
            }
        })
        $null = $stack.Children.Add($btn)

        $card.Child = $stack
        $null = $ContainerSpecOptimizations.Children.Add($card)
    }
}

# Function: Populate Tab 2 (Consultor de Upgrades & Avaliação Individual)
function Update-UpgradeAdvisorTab {
    $ContainerRecomendacoes.Children.Clear()

    # 1. Evaluate System Tier
    $cpuCores = $global:DiagnosticState.Cpu.Cores
    $ramGB = $global:DiagnosticState.RAM.Cap
    $isGpuIntegrated = $global:DiagnosticState.Gpu.IsIntegrated
    $gpuName = $global:DiagnosticState.Gpu.Name

    if ($isGpuIntegrated) {
        $TxtTierHardware.Text = "PC BÁSICO / ESPORTS"
        $BadgeTierHardware.Background = [Windows.Media.BrushConverter]::new().ConvertFromString("#D97706")
        $TxtNivelHardware.Text = "Hardware configurado para tarefas gerais e jogos leves/competitivos de entrada."
    } elseif ($cpuCores -ge 8 -and $ramGB -ge 32 -and ($gpuName -match "4070|4080|4090|4060|3080|7800|7900")) {
        $TxtTierHardware.Text = "ALTA PERFORMANCE GAMER"
        $BadgeTierHardware.Background = [Windows.Media.BrushConverter]::new().ConvertFromString("#065F46")
        $TxtNivelHardware.Text = "Configuração de alto nível para jogos em 1080p, 1440p e 4K competitivo."
    } elseif ($cpuCores -ge 6 -and $ramGB -ge 16) {
        $TxtTierHardware.Text = "INTERMEDIÁRIO GAMER"
        $BadgeTierHardware.Background = [Windows.Media.BrushConverter]::new().ConvertFromString("#4F46E5")
        $TxtNivelHardware.Text = "Configuração sólida e equilibrada para rodar a maioria dos jogos modernos em 1080p."
    } else {
        $TxtTierHardware.Text = "SETUP DE ENTRADA"
        $BadgeTierHardware.Background = [Windows.Media.BrushConverter]::new().ConvertFromString("#7C3AED")
        $TxtNivelHardware.Text = "Configuração funcional, mas que se beneficiará muito dos upgrades recomendados abaixo."
    }

    # 2. Build Dynamic Personalized Recommendations for THIS Specific PC
    $recs = [System.Collections.Generic.List[PSObject]]::new()

    # Dynamic Rule: RAM Capacity & Channel
    if ($ramGB -lt 16) {
        $recs.Add([PSCustomObject]@{
            Titulo = "UPGRADE DE MEMÓRIA: Aumentar para 16 GB ou mais"
            Categoria = "UPGRADE DE HARDWARE RECOMENDADO"
            Nivel = "danger"
            Desc = "Seu computador possui apenas $ramGB GB de RAM instalada. Jogos modernos exigem pelo menos 16 GB; menos que isso causa travamentos severos por falta de memória."
        })
    } elseif (-not $global:DiagnosticState.RAM.Dual) {
        $recs.Add([PSCustomObject]@{
            Titulo = "UPGRADE DE HARDWARE: Instalar um 2º pente de RAM (Dual Channel)"
            Categoria = "GANHO DE ATÉ 20-30% DE FPS EM JOGOS"
            Nivel = "danger"
            Desc = "Sua memória está operando em Canal Único (Single Channel). Adicionar um segundo módulo idêntico dobra a taxa de transferência com a CPU e elimina quedas bruscas de FPS."
        })
    } elseif ($global:DiagnosticState.RAM.Speed -lt 2933 -and $ramGB -ge 16) {
        $recs.Add([PSCustomObject]@{
            Titulo = "CONFIGURAÇÃO NA BIOS: Ativar perfil XMP/DOCP/EXPO da Memória"
            Categoria = "AJUSTE GRATUITO DE CONFIGURAÇÃO"
            Nivel = "warning"
            Desc = "Sua RAM está rodando a apenas $($global:DiagnosticState.RAM.Speed) MHz. Provavelmente seus módulos suportam velocidades maiores que podem ser ativadas ligando o XMP na BIOS."
        })
    } else {
        $recs.Add([PSCustomObject]@{
            Titulo = "MEMÓRIA RAM: Configuração Excelente ($ramGB GB @ $($global:DiagnosticState.RAM.Speed) MHz)"
            Categoria = "PONTO FORTE DO COMPUTADOR"
            Nivel = "success"
            Desc = "Seus módulos estão em Dual Channel de alta velocidade. Nenhuma necessidade de gastar com memória RAM neste computador."
        })
    }

    # Dynamic Rule: Resizable BAR / AMD SAM
    $gpuVen = $global:DiagnosticState.Gpu.Vendor
    if (-not $global:DiagnosticState.Rebar) {
        $rebarTitle = if ($gpuVen -eq "AMD") { "CONFIGURAÇÃO NA BIOS: Ativar o AMD Smart Access Memory (SAM)" } elseif ($gpuVen -eq "Intel") { "CONFIGURAÇÃO NA BIOS: Ativar o Resizable BAR da Intel Arc" } else { "CONFIGURAÇÃO NA BIOS: Ativar o Resizable BAR (ReBAR)" }
        $rebarDesc = if ($gpuVen -eq "AMD") { "Sua placa Radeon suporta AMD Smart Access Memory (SAM), mas está desligado na BIOS. Ativá-lo traz ganho imediato de 5% a 15% nos FPS mínimos." } elseif ($gpuVen -eq "Intel") { "Sua placa Intel Arc exige Resizable BAR para funcionar na velocidade máxima. Sem ele, a perda de FPS pode passar de 30%." } else { "Sua placa de vídeo suporta Resizable BAR, mas ele está desligado na BIOS. Ativá-lo permite que o processador envie texturas diretamente para a VRAM, estabilizando os FPS mínimos." }
        
        $recs.Add([PSCustomObject]@{
            Titulo = $rebarTitle
            Categoria = "AJUSTE DE ALTO IMPACTO (SEM CUSTO)"
            Nivel = "danger"
            Desc = $rebarDesc
        })
    } else {
        $rebarSuccessTitle = if ($gpuVen -eq "AMD") { "AMD SMART ACCESS MEMORY: SAM Ativado e Funcional" } else { "RESIZABLE BAR: Ativado e Operando em Capacidade Total" }
        $recs.Add([PSCustomObject]@{
            Titulo = $rebarSuccessTitle
            Categoria = "PONTO FORTE DO COMPUTADOR"
            Nivel = "success"
            Desc = "A CPU tem acesso direto e irrestrito à VRAM da sua placa de vídeo ($($global:DiagnosticState.BarTotal) MiB mapeados)."
        })
    }

    # Dynamic Rule: VBS / Core Isolation
    if ($global:DiagnosticState.VBS) {
        $recs.Add([PSCustomObject]@{
            Titulo = "SISTEMA: Desativar Isolamento do Núcleo (VBS) no Windows 11"
            Categoria = "RECUPERAÇÃO DE LATÊNCIA DA CPU"
            Nivel = "warning"
            Desc = "A camada de virtualização de segurança do Windows 11 está ativa, consumindo cerca de 3% a 8% do processamento em jogos. Pode ser desativada na aba Diagnóstico."
        })
    } else {
        $recs.Add([PSCustomObject]@{
            Titulo = "LATÊNCIA DE CPU: Isolamento de Núcleo Desativado"
            Categoria = "PONTO FORTE DO COMPUTADOR"
            Nivel = "success"
            Desc = "O processador opera com acesso direto ao hardware sem sobrecarga de máquina virtual do Windows."
        })
    }

    # Dynamic Rule: Storage (SSD vs HDD vs NVMe & Free Space)
    $storageInfo = $global:DiagnosticState.Storage
    if (-not $storageInfo.IsSSD) {
        $recs.Add([PSCustomObject]@{
            Titulo = "UPGRADE CRÍTICO: Migrar o Windows e Jogos para um SSD NVMe"
            Categoria = "O UPGRADE MAIS IMPORTANTE DESTE PC"
            Nivel = "danger"
            Desc = "Seu sistema está instalado em um disco mecânico ($($storageInfo.Model)). A troca por um SSD NVMe M.2 ou SATA reduzirá os tempos de carregamento em mais de 10x e acabará com travamentos de streaming de texturas."
        })
    } elseif ($storageInfo.PercentFree -lt 15) {
        $recs.Add([PSCustomObject]@{
            Titulo = "ALERTA DE ESPAÇO: Liberar Espaço no Drive C: ($($storageInfo.PercentFree)% livre)"
            Categoria = "PREVENÇÃO DE QUEDA DE DESEMPENHO NO SSD"
            Nivel = "danger"
            Desc = "Seu $($storageInfo.DriveType) possui menos de 15% de espaço livre. SSDs muito cheios sofrem com esgotamento de cache SLC, aumentando drasticamente o tempo de leitura e gravação."
        })
    } else {
        $nvmeLabel = if ($storageInfo.IsNVMe) { "SSD NVMe M.2 de Alta Velocidade" } else { "SSD SATA Rápido" }
        $recs.Add([PSCustomObject]@{
            Titulo = "ARMAZENAMENTO: $nvmeLabel ($($storageInfo.FreeGB) GB Livres)"
            Categoria = "PONTO FORTE DO COMPUTADOR"
            Nivel = "success"
            Desc = "Disco do sistema ($($storageInfo.Model) - $($storageInfo.DriveType)) operando com $($storageInfo.PercentFree)% de espaço livre. Carregamentos instantâneos e cache em estado ideal."
        })
    }

    # Dynamic Rule: PCIe 3.0 vs 8-Lane GPU
    if ($global:DiagnosticState.PcieWidth -le 8 -and $global:DiagnosticState.PcieGen -le 3 -and -not $isGpuIntegrated) {
        $recs.Add([PSCustomObject]@{
            Titulo = "UPGRADE FUTURO (OPCIONAL): Placa-Mãe com suporte a PCIe 4.0"
            Categoria = "DICA TÉCNICA DE LONGO PRAZO"
            Nivel = "info"
            Desc = "Sua placa de vídeo opera em PCIe 3.0 x8 devido ao chipset da placa-mãe. No futuro, migrar para uma placa-mãe PCIe 4.0 liberará o dobro de largura de banda para a GPU. Manter o Resizable BAR ativo compensa boa parte dessa diferença."
        })
    }

    # Dynamic Rule: Integrated GPU Alert
    if ($isGpuIntegrated) {
        $recs.Add([PSCustomObject]@{
            Titulo = "UPGRADE DE GPU: Adicionar Placa de Vídeo Dedicada"
            Categoria = "TRANSFORMAÇÃO COMPLETA PARA JOGOS"
            Nivel = "danger"
            Desc = "O computador está usando a GPU integrada do processador. Para jogar lançamentos com gráficos no alto a 60+ FPS, instalar uma placa dedicada (ex: RTX 4060 ou Radeon RX 6600) multiplicará o poder gráfico."
        })
    }

    # Dynamic Rule: Monitor Refresh Rate & High Hz Check
    $mon = $global:DiagnosticState.Monitor
    if ($mon.IsThrottled) {
        $recs.Add([PSCustomObject]@{
            Titulo = "MONITOR GAMER TRAVADO: Mudança de $($mon.CurrentHz) Hz para $($mon.MaxHz) Hz"
            Categoria = "CONFIGURAÇÃO GRATUITA DE ALTO IMPACTO"
            Nivel = "danger"
            Desc = "Seu monitor suporta $($mon.MaxHz) Hz, mas o Windows está configurado em apenas $($mon.CurrentHz) Hz! Você está recebendo menos da metade dos quadros reais que a sua tela consegue exibir. Clique no botão da aba Diagnóstico para mudar para $($mon.MaxHz) Hz imediatamente."
        })
    } elseif ($mon.CurrentHz -ge 120) {
        $recs.Add([PSCustomObject]@{
            Titulo = "MONITOR GAMER: Alta Taxa de Fluidez ($($mon.CurrentHz) Hz @ $($mon.ResX)x$($mon.ResY))"
            Categoria = "PONTO FORTE DO COMPUTADOR"
            Nivel = "success"
            Desc = "Sua tela está operando em alta taxa de atualização ($($mon.CurrentHz) Hz), entregando o menor tempo de resposta e fluidez máxima nos jogos."
        })
    } else {
        $recs.Add([PSCustomObject]@{
            Titulo = "MONITOR: Upgrade Futuro para Monitor Gamer 144Hz+"
            Categoria = "DICA DE UPGRADE VISUAL"
            Nivel = "info"
            Desc = "Seu monitor atual opera em $($mon.CurrentHz) Hz. Para jogos competitivos rápidos (FPS, tiro, corrida), a transição para um monitor de 144Hz ou superior é um dos upgrades visuais mais perceptíveis em fluidez."
        })
    }

    # Dynamic Rule: GPU Thermal Health
    $gTemp = $global:DiagnosticState.Gpu.Temp
    if ($gTemp -and $gTemp -ge 75) {
        $recs.Add([PSCustomObject]@{
            Titulo = "ALERTA TÉRMICO CRÍTICO: GPU Operando a $gTemp °C"
            Categoria = "MANUTENÇÃO FÍSICA URGENTE"
            Nivel = "danger"
            Desc = "Sua placa de vídeo está a $gTemp °C em repouso/carga leve. Superaquecimento causa Thermal Throttling severo (queda abrupta de FPS). Realize limpeza física de poeira e substituição da pasta térmica."
        })
    } elseif ($gTemp -and $gTemp -ge 60) {
        $recs.Add([PSCustomObject]@{
            Titulo = "AVISO TÉRMICO: Temperatura da GPU Elevada ($gTemp °C em Repouso)"
            Categoria = "MANUTENÇÃO RECOMENDADA"
            Nivel = "warning"
            Desc = "A placa de vídeo está com temperatura moderadamente alta em repouso ($gTemp °C). Verifique o fluxo de ar do gabinete e a rotação dos coolers."
        })
    } elseif ($gTemp) {
        $recs.Add([PSCustomObject]@{
            Titulo = "SAÚDE TÉRMICA: Temperatura Normal da GPU ($gTemp °C)"
            Categoria = "PONTO FORTE DO COMPUTADOR"
            Nivel = "success"
            Desc = "A placa de vídeo opera em faixa térmica segura e refrigerada, sem risco de thermal throttling."
        })
    }

    # Dynamic Rule: Mouse Acceleration (Input Lag)
    if (-not $global:DiagnosticState.MouseAccelOff) {
        $recs.Add([PSCustomObject]@{
            Titulo = "PRECISÃO DE MIRA: Aceleração do Mouse Ativada"
            Categoria = "CONFIGURAÇÃO COMPETITIVA RECOMENDADA"
            Nivel = "warning"
            Desc = "O recurso 'Aprimorar precisão do ponteiro' do Windows altera a distância percorrida pelo cursor com base na velocidade do movimento. Em jogos competitivos (CS2, Valorant), desligá-lo garante mira 1:1 consistente."
        })
    }

    # Render Recommendations Cards
    foreach ($r in $recs) {
        $card = New-Object Windows.Controls.Border
        $card.Background = [Windows.Media.BrushConverter]::new().ConvertFromString("#1E2235")
        $card.CornerRadius = New-Object Windows.CornerRadius(10)
        $card.Padding = New-Object Windows.Thickness(18)
        $card.Margin = New-Object Windows.Thickness(0, 0, 0, 12)

        $grid = New-Object Windows.Controls.Grid
        $col0 = New-Object Windows.Controls.ColumnDefinition
        $col0.Width = New-Object Windows.GridLength(1, [Windows.GridUnitType]::Star)
        $col1 = New-Object Windows.Controls.ColumnDefinition
        $col1.Width = [Windows.GridLength]::Auto
        $null = $grid.ColumnDefinitions.Add($col0)
        $null = $grid.ColumnDefinitions.Add($col1)

        $stack = New-Object Windows.Controls.StackPanel
        $catTxt = New-Object Windows.Controls.TextBlock
        $catTxt.Text = $r.Categoria
        $catTxt.FontSize = 11
        $catTxt.FontWeight = "Bold"
        $catTxt.Margin = New-Object Windows.Thickness(0, 0, 0, 4)

        $titleTxt = New-Object Windows.Controls.TextBlock
        $titleTxt.Text = $r.Titulo
        $titleTxt.FontSize = 15
        $titleTxt.FontWeight = "Bold"
        $titleTxt.Foreground = [Windows.Media.BrushConverter]::new().ConvertFromString("#F8FAFC")
        $titleTxt.Margin = New-Object Windows.Thickness(0, 0, 0, 6)

        $descTxt = New-Object Windows.Controls.TextBlock
        $descTxt.Text = $r.Desc
        $descTxt.FontSize = 13
        $descTxt.Foreground = [Windows.Media.BrushConverter]::new().ConvertFromString("#94A3B8")
        $descTxt.TextWrapping = [Windows.TextWrapping]::Wrap

        $null = $stack.Children.Add($catTxt)
        $null = $stack.Children.Add($titleTxt)
        $null = $stack.Children.Add($descTxt)
        [Windows.Controls.Grid]::SetColumn($stack, 0)
        $null = $grid.Children.Add($stack)

        $badge = New-Object Windows.Controls.Border
        $badge.CornerRadius = New-Object Windows.CornerRadius(6)
        $badge.Padding = New-Object Windows.Thickness(12, 6, 12, 6)
        $badge.VerticalAlignment = [Windows.VerticalAlignment]::Top

        $badgeTxt = New-Object Windows.Controls.TextBlock
        $badgeTxt.FontWeight = "Bold"
        $badgeTxt.FontSize = 12

        switch ($r.Nivel) {
            "danger" {
                $badge.Background = [Windows.Media.BrushConverter]::new().ConvertFromString("#7F1D1D")
                $badgeTxt.Text = "🔴 PRIORIDADE ALTA"
                $badgeTxt.Foreground = [Windows.Media.BrushConverter]::new().ConvertFromString("#FCA5A5")
                $catTxt.Foreground = [Windows.Media.BrushConverter]::new().ConvertFromString("#F87171")
            }
            "warning" {
                $badge.Background = [Windows.Media.BrushConverter]::new().ConvertFromString("#78350F")
                $badgeTxt.Text = "🟡 AJUSTE RECOMENDADO"
                $badgeTxt.Foreground = [Windows.Media.BrushConverter]::new().ConvertFromString("#FCD34D")
                $catTxt.Foreground = [Windows.Media.BrushConverter]::new().ConvertFromString("#FBBF24")
            }
            "info" {
                $badge.Background = [Windows.Media.BrushConverter]::new().ConvertFromString("#1E3A8A")
                $badgeTxt.Text = "🔵 LONGO PRAZO"
                $badgeTxt.Foreground = [Windows.Media.BrushConverter]::new().ConvertFromString("#93C5FD")
                $catTxt.Foreground = [Windows.Media.BrushConverter]::new().ConvertFromString("#60A5FA")
            }
            default {
                $badge.Background = [Windows.Media.BrushConverter]::new().ConvertFromString("#065F46")
                $badgeTxt.Text = "🟢 PONTO FORTE"
                $badgeTxt.Foreground = [Windows.Media.BrushConverter]::new().ConvertFromString("#34D399")
                $catTxt.Foreground = [Windows.Media.BrushConverter]::new().ConvertFromString("#34D399")
            }
        }

        $badge.Child = $badgeTxt
        [Windows.Controls.Grid]::SetColumn($badge, 1)
        $null = $grid.Children.Add($badge)

        $card.Child = $grid
        $null = $ContainerRecomendacoes.Children.Add($card)
    }
}

# Function: Populate Tab 3 (Checklist de Sucesso)
function Update-ChecklistTab {
    $ContainerChecklist.Children.Clear()
    $totalChecks = 7
    $scoreCount = 0

    $items = @(
        @{
            Name = "Resizable BAR (Acesso Direto à Memória da GPU)"
            Success = $global:DiagnosticState.Rebar
            SuccessDesc = "ATIVADO - A CPU se comunica na velocidade máxima com a VRAM da placa de vídeo."
            FailDesc = "DESATIVADO - A placa está limitada a blocos de 256MB. Ative na BIOS (Above 4G Decoding + Re-Size BAR)."
        },
        @{
            Name = "Isolamento do Núcleo / VBS (Virtualização da CPU)"
            Success = (-not $global:DiagnosticState.VBS)
            SuccessDesc = "DESATIVADO - O processador opera sem sobrecarga de virtualização de segurança nos jogos."
            FailDesc = "ATIVADO - A camada de virtualização do Windows 11 pode estar custando 3% a 8% de FPS."
        },
        @{
            Name = "Frequência e Dual-Channel da Memória RAM"
            Success = ($global:DiagnosticState.RAM.Dual -and $global:DiagnosticState.RAM.Speed -ge 3000)
            SuccessDesc = "PERFEITO - 2 ou mais canais ativos com alta frequência ($($global:DiagnosticState.RAM.Speed) MHz)."
            FailDesc = "ATENÇÃO - Memória operando em baixa frequência ou em canal único."
        },
        @{
            Name = "Plano de Energia do Windows"
            Success = $global:DiagnosticState.Power
            SuccessDesc = "DESEMPENHO MÁXIMO - O Windows não reduz o clock do processador entre os frames."
            FailDesc = "EQUILIBRADO - Ative o plano de Desempenho Máximo para evitar micro-travamentos."
        },
        @{
            Name = "Caches e Shaders do SSD"
            Success = ($global:DiagnosticState.JunkMB -lt 5000)
            SuccessDesc = "LIMPO - Menos de 5GB de arquivos temporários e shaders acumulados."
            FailDesc = "ACÚMULO ELEVADO - Caches antigos de drivers de vídeo estão ocupando espaço precioso."
        },
        @{
            Name = "Taxa de Atualização do Monitor (Hz)"
            Success = (-not $global:DiagnosticState.Monitor.IsThrottled)
            SuccessDesc = "OTIMIZADO - Monitor operando na taxa máxima ($($global:DiagnosticState.Monitor.CurrentHz) Hz)."
            FailDesc = "TRAVADO - Monitor suporta $($global:DiagnosticState.Monitor.MaxHz) Hz mas está em $($global:DiagnosticState.Monitor.CurrentHz) Hz."
        },
        @{
            Name = "Modo de Jogo & Precisão de Entrada (Latência)"
            Success = ($global:DiagnosticState.GameMode -and $global:DiagnosticState.MouseAccelOff)
            SuccessDesc = "OTIMIZADO - Modo de Jogo ativo e aceleração de ponteiro desligada (mira 1:1)."
            FailDesc = "AJUSTAR - Modo de Jogo desligado ou aceleração do mouse distorcendo a mira."
        }
    )

    foreach ($it in $items) {
        if ($it.Success) { $scoreCount++ }

        $card = New-Object Windows.Controls.Border
        $card.Background = [Windows.Media.BrushConverter]::new().ConvertFromString("#1E2235")
        $card.CornerRadius = New-Object Windows.CornerRadius(10)
        $card.Padding = New-Object Windows.Thickness(18)
        $card.Margin = New-Object Windows.Thickness(0, 0, 0, 12)

        $grid = New-Object Windows.Controls.Grid
        $col0 = New-Object Windows.Controls.ColumnDefinition
        $col0.Width = New-Object Windows.GridLength(1, [Windows.GridUnitType]::Star)
        $col1 = New-Object Windows.Controls.ColumnDefinition
        $col1.Width = [Windows.GridLength]::Auto
        $null = $grid.ColumnDefinitions.Add($col0)
        $null = $grid.ColumnDefinitions.Add($col1)

        $stack = New-Object Windows.Controls.StackPanel
        $title = New-Object Windows.Controls.TextBlock
        $title.Text = $it.Name
        $title.FontSize = 15
        $title.FontWeight = "Bold"
        $title.Foreground = [Windows.Media.BrushConverter]::new().ConvertFromString("#F8FAFC")
        $title.Margin = New-Object Windows.Thickness(0, 0, 0, 4)

        $desc = New-Object Windows.Controls.TextBlock
        if ($it.Success) {
            $desc.Text = $it.SuccessDesc
            $desc.Foreground = [Windows.Media.BrushConverter]::new().ConvertFromString("#10B981")
        } else {
            $desc.Text = $it.FailDesc
            $desc.Foreground = [Windows.Media.BrushConverter]::new().ConvertFromString("#F87171")
        }
        $desc.FontSize = 13

        $null = $stack.Children.Add($title)
        $null = $stack.Children.Add($desc)
        [Windows.Controls.Grid]::SetColumn($stack, 0)
        $null = $grid.Children.Add($stack)

        $badge = New-Object Windows.Controls.Border
        $badge.CornerRadius = New-Object Windows.CornerRadius(6)
        $badge.Padding = New-Object Windows.Thickness(12, 6, 12, 6)

        $badgeTxt = New-Object Windows.Controls.TextBlock
        if ($it.Success) {
            $badge.Background = [Windows.Media.BrushConverter]::new().ConvertFromString("#065F46")
            $badgeTxt.Text = "✅ CONCLUÍDO"
            $badgeTxt.Foreground = [Windows.Media.BrushConverter]::new().ConvertFromString("#34D399")
        } else {
            $badge.Background = [Windows.Media.BrushConverter]::new().ConvertFromString("#7F1D1D")
            $badgeTxt.Text = "⚠️ PENDENTE"
            $badgeTxt.Foreground = [Windows.Media.BrushConverter]::new().ConvertFromString("#FCA5A5")
        }
        $badgeTxt.FontWeight = "Bold"
        $badgeTxt.FontSize = 12

        $badge.Child = $badgeTxt
        [Windows.Controls.Grid]::SetColumn($badge, 1)
        $null = $grid.Children.Add($badge)

        $card.Child = $grid
        $null = $ContainerChecklist.Children.Add($card)
    }

    $pct = [math]::Round(($scoreCount / $totalChecks) * 100, 0)
    $TxtScoreNumero.Text = "$pct%"
    if ($pct -eq 100) {
        $TxtScoreGeral.Text = "Sensacional! Seu computador está 100% otimizado e rodando no limite máximo do hardware."
        $BadgeScoreGeral.Background = [Windows.Media.BrushConverter]::new().ConvertFromString("#065F46")
        $TxtScoreNumero.Foreground = [Windows.Media.BrushConverter]::new().ConvertFromString("#34D399")
    } elseif ($pct -ge 70) {
        $TxtScoreGeral.Text = "O PC está muito bom, mas ainda há $($totalChecks - $scoreCount) otimizações que podem liberar mais FPS."
        $BadgeScoreGeral.Background = [Windows.Media.BrushConverter]::new().ConvertFromString("#78350F")
        $TxtScoreNumero.Foreground = [Windows.Media.BrushConverter]::new().ConvertFromString("#FBBF24")
    } else {
        $TxtScoreGeral.Text = "Atenção: Seu hardware está sofrendo gargalos de configuração que reduzem o desempenho em jogos."
        $BadgeScoreGeral.Background = [Windows.Media.BrushConverter]::new().ConvertFromString("#7F1D1D")
        $TxtScoreNumero.Foreground = [Windows.Media.BrushConverter]::new().ConvertFromString("#F87171")
    }
}

# Function: Populate Tab 4 (Riot Vanguard & Valorant Doctor)
function Update-VanguardTab {
    # 1. TPM 2.0 Check (VAN 9001)
    $hasTpm2 = $false
    try {
        $tpm = Get-CimInstance Win32_PnPEntity -ErrorAction SilentlyContinue | Where-Object { $_.HardwareID -match 'MSFT0101|TPM' -or $_.Name -match 'Trusted Platform|TPM 2\.0' }
        if ($tpm) { $hasTpm2 = $true }
    } catch {}
    if (-not $hasTpm2) {
        try {
            $tpmWmi = Get-CimInstance -Namespace root\cimv2\Security\MicrosoftTpm -ClassName Win32_Tpm -ErrorAction SilentlyContinue
            if ($tpmWmi -and ($tpmWmi.SpecVersion -match "2\.0" -or $tpmWmi.IsEnabled_InitialValue)) {
                $hasTpm2 = $true
            }
        } catch {}
    }

    # 2. Secure Boot Check (VAN 9003)
    $isSecureBoot = $false
    try {
        $sbVal = (Get-ItemProperty -Path 'HKLM:\SYSTEM\CurrentControlSet\Control\SecureBoot\State' -Name 'UEFISecureBootEnabled' -ErrorAction SilentlyContinue).UEFISecureBootEnabled
        if ($sbVal -eq 1) { $isSecureBoot = $true }
    } catch {}
    if (-not $isSecureBoot) {
        try {
            $isSecureBoot = Confirm-SecureBootUEFI -ErrorAction SilentlyContinue
        } catch {}
    }

    # 3. Riot Vanguard Service 'vgc' Check (VAN 1067 / VAN 84)
    $vgcInstalled = $false
    $vgcRunning = $false
    $vgcAuto = $false
    $vgcObj = Get-Service -Name "vgc" -ErrorAction SilentlyContinue
    if ($vgcObj) {
        $vgcInstalled = $true
        if ($vgcObj.Status -eq "Running") { $vgcRunning = $true }
        if ($vgcObj.StartType -eq "Automatic") { $vgcAuto = $true }
    }

    # 4. Driver Integrity & Testsigning Check (VAN 128 / VAN 57)
    $testSigningOn = $false
    $noIntegrityOn = $false
    try {
        $startOpts = (Get-ItemProperty 'HKLM:\SYSTEM\CurrentControlSet\Control' -Name 'SystemStartOptions' -ErrorAction SilentlyContinue).SystemStartOptions
        if ($startOpts -match "TESTSIGNING|DISABLE_INTEGRITY_CHECKS") {
            $testSigningOn = $true
        }
    } catch {}
    try {
        $bcd = bcdedit 2>$null
        if ($bcd -match 'testsigning\s+(?:Yes|Sim|True|1)') { $testSigningOn = $true }
        if ($bcd -match 'nointegritychecks\s+(?:Yes|Sim|True|1)') { $noIntegrityOn = $true }
    } catch {}

    $global:DiagnosticState.Vanguard = @{
        Tpm = $hasTpm2
        SecureBoot = $isSecureBoot
        VgcInstalled = $vgcInstalled
        VgcRunning = $vgcRunning
        VgcAuto = $vgcAuto
        TestSigning = $testSigningOn
        NoIntegrity = $noIntegrityOn
    }

    # Update TPM UI
    if ($hasTpm2) {
        Set-BadgeColor $BadgeTpm $TxtBadgeTpm "ATIVO (TPM 2.0)" "success"
        $TxtDescTpm.Text = "Excelente! Módulo TPM 2.0 detectado e ativo na BIOS. Requisito VAN 9001 atendido com sucesso."
        $BtnGuiaTpm.IsEnabled = $true
        $BtnGuiaTpm.Content = "✅ TPM 2.0 Ativo (Ver Instruções)"
        $BtnGuiaTpm.Background = [Windows.Media.BrushConverter]::new().ConvertFromString("#334155")
    } else {
        Set-BadgeColor $BadgeTpm $TxtBadgeTpm "DESATIVADO / AUSENTE" "danger"
        $TxtDescTpm.Text = "ALERTA: TPM 2.0 não detectado! O Valorant/LoL não iniciará (Erro VAN 9001). Ative o fTPM (AMD) ou PTT (Intel) na BIOS."
        $BtnGuiaTpm.IsEnabled = $true
        $BtnGuiaTpm.Content = "📘 Como Ativar TPM 2.0 na BIOS"
        $BtnGuiaTpm.Background = [Windows.Media.BrushConverter]::new().ConvertFromString("#EF4444")
    }

    # Update Secure Boot UI
    if ($isSecureBoot) {
        Set-BadgeColor $BadgeSecureBoot $TxtBadgeSecureBoot "ATIVADO (UEFI)" "success"
        $TxtDescSecureBoot.Text = "Excelente! A Inicialização Segura está ativa em modo UEFI. Requisito VAN 9003 atendido com sucesso."
        $BtnGuiaSecureBoot.IsEnabled = $true
        $BtnGuiaSecureBoot.Content = "✅ Secure Boot Ativo (Ver Instruções)"
        $BtnGuiaSecureBoot.Background = [Windows.Media.BrushConverter]::new().ConvertFromString("#334155")
    } else {
        Set-BadgeColor $BadgeSecureBoot $TxtBadgeSecureBoot "DESATIVADO" "danger"
        $TxtDescSecureBoot.Text = "ALERTA: Secure Boot desativado! Causa o erro VAN 9003 no Windows 11. Ative o Secure Boot em modo UEFI na BIOS."
        $BtnGuiaSecureBoot.IsEnabled = $true
        $BtnGuiaSecureBoot.Content = "📘 Como Ativar Secure Boot na BIOS"
        $BtnGuiaSecureBoot.Background = [Windows.Media.BrushConverter]::new().ConvertFromString("#EF4444")
    }

    # Update VGC UI
    if (-not $vgcInstalled) {
        Set-BadgeColor $BadgeVgc $TxtBadgeVgc "NÃO INSTALADO" "warning"
        $TxtDescVgc.Text = "Riot Vanguard não está instalado neste PC. Será configurado automaticamente ao instalar o Valorant ou League of Legends."
        $BtnFixVgc.IsEnabled = $false
        $BtnFixVgc.Content = "Riot Vanguard não instalado"
        $BtnFixVgc.Background = [Windows.Media.BrushConverter]::new().ConvertFromString("#334155")
    } elseif ($vgcAuto -and $vgcRunning) {
        Set-BadgeColor $BadgeVgc $TxtBadgeVgc "OPERACIONAL (Auto)" "success"
        $TxtDescVgc.Text = "Excelente! O serviço VGC está em Inicialização Automática e Em Execução. Sem risco de erro VAN 1067 / VAN 84."
        $BtnFixVgc.IsEnabled = $false
        $BtnFixVgc.Content = "✅ Serviço VGC Perfeito"
        $BtnFixVgc.Background = [Windows.Media.BrushConverter]::new().ConvertFromString("#334155")
    } else {
        $statusStr = if ($vgcObj.StartType -ne "Automatic") { "Modo $($vgcObj.StartType)" } else { "Parado" }
        Set-BadgeColor $BadgeVgc $TxtBadgeVgc "INCORRETO ($statusStr)" "danger"
        $TxtDescVgc.Text = "ALERTA: O serviço VGC está como $($vgcObj.StartType)! Isso causa o erro VAN 1067 / 84 e fecha o jogo no meio da partida. Clique abaixo para reparar."
        $BtnFixVgc.IsEnabled = $true
        $BtnFixVgc.Content = "⚡ Configurar VGC como Automático (1 Clique)"
        $BtnFixVgc.Background = [Windows.Media.BrushConverter]::new().ConvertFromString("#10B981")
    }

    # Update Testsigning / Driver Integrity UI
    if ($testSigningOn -or $noIntegrityOn) {
        Set-BadgeColor $BadgeTestSigning $TxtBadgeTestSigning "TESTSIGNING ATIVO" "danger"
        $TxtDescTestSigning.Text = "ALERTA: O Windows está em modo de testes de drivers não assinados. O Vanguard bloqueará a inicialização (Erro VAN 128 / VAN 57)."
        $BtnFixIntegrity.IsEnabled = $true
        $BtnFixIntegrity.Content = "⚡ Reparar Integridade do Boot (1 Clique)"
        $BtnFixIntegrity.Background = [Windows.Media.BrushConverter]::new().ConvertFromString("#EF4444")
    } else {
        Set-BadgeColor $BadgeTestSigning $TxtBadgeTestSigning "INTEGRIDADE 100%" "success"
        $TxtDescTestSigning.Text = "Excelente! Drivers não assinados estão bloqueados e a integridade de boot do Windows está 100% segura para o Vanguard."
        $BtnFixIntegrity.IsEnabled = $false
        $BtnFixIntegrity.Content = "✅ Integridade 100% OK"
        $BtnFixIntegrity.Background = [Windows.Media.BrushConverter]::new().ConvertFromString("#334155")
    }

    # Vanguard Overall Status
    $vanguardReady = $hasTpm2 -and $isSecureBoot -and (-not $testSigningOn) -and (-not $noIntegrityOn)
    if ($vgcInstalled -and (-not $vgcAuto -or -not $vgcRunning)) {
        # If Vanguard is installed, VGC must also be automatic
        $vanguardReady = $false
    }

    if ($vanguardReady) {
        $TxtVanguardOverall.Text = "Este computador atende a todos os requisitos de segurança e integridade do Riot Vanguard. Pronto para jogar Valorant e LoL sem erros!"
        $BadgeVanguardOverall.Background = [Windows.Media.BrushConverter]::new().ConvertFromString("#065F46")
        $TxtBadgeVanguardOverall.Text = "100% COMPATÍVEL"
        $TxtBadgeVanguardOverall.Foreground = [Windows.Media.BrushConverter]::new().ConvertFromString("#34D399")
    } else {
        $TxtVanguardOverall.Text = "Atenção: Identificamos configurações que vão causar erros no Riot Vanguard (VAN 9001, 9003, 1067 ou 128). Use as correções abaixo!"
        $BadgeVanguardOverall.Background = [Windows.Media.BrushConverter]::new().ConvertFromString("#7F1D1D")
        $TxtBadgeVanguardOverall.Text = "AJUSTES NECESSÁRIOS"
        $TxtBadgeVanguardOverall.Foreground = [Windows.Media.BrushConverter]::new().ConvertFromString("#FCA5A5")
    }
}

# Function: Populate Tab 5 (Rede & Ping Gamer)
function Update-NetworkTab {
    # 1. Identify active network adapter
    $activeAdapter = Get-CimInstance Win32_NetworkAdapterConfiguration -ErrorAction SilentlyContinue | Where-Object { $_.IPEnabled -eq $true } | Select-Object -First 1

    # 2. Check Nagle's Algorithm (TcpAckFrequency & TCPNoDelay)
    $isNagleDisabled = $false
    if ($activeAdapter -and $activeAdapter.SettingID) {
        $tcpPath = "HKLM:\SYSTEM\CurrentControlSet\Services\Tcpip\Parameters\Interfaces\$($activeAdapter.SettingID)"
        $ackFreq = (Get-ItemProperty -Path $tcpPath -Name "TcpAckFrequency" -ErrorAction SilentlyContinue).TcpAckFrequency
        $noDelay = (Get-ItemProperty -Path $tcpPath -Name "TCPNoDelay" -ErrorAction SilentlyContinue).TCPNoDelay
        if ($ackFreq -eq 1 -and $noDelay -eq 1) {
            $isNagleDisabled = $true
        }
    }

    # 3. Check Network Throttling Index & System Responsiveness
    $isThrottlingDisabled = $false
    $profilePath = "HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile"
    $throttleVal = (Get-ItemProperty -Path $profilePath -Name "NetworkThrottlingIndex" -ErrorAction SilentlyContinue).NetworkThrottlingIndex
    if ($null -ne $throttleVal -and ($throttleVal -eq -1 -or [int64]$throttleVal -eq 4294967295 -or "$throttleVal" -eq "4294967295")) {
        $isThrottlingDisabled = $true
    }

    # 4. Check DNS Configuration
    $dnsType = "PADRÃO / OPERADORA"
    $dnsStr = ""
    $isDnsOptimized = $false
    if ($activeAdapter -and $activeAdapter.DNSServerSearchOrder) {
        $dnsStr = $activeAdapter.DNSServerSearchOrder -join ", "
        if ($dnsStr -match "1\.1\.1\.1") {
            $dnsType = "CLOUDFLARE (1.1.1.1)"
            $isDnsOptimized = $true
        } elseif ($dnsStr -match "8\.8\.8\.8") {
            $dnsType = "GOOGLE (8.8.8.8)"
            $isDnsOptimized = $true
        } else {
            $dnsType = "PERSONALIZADO"
        }
    } else {
        $dnsType = "AUTOMÁTICO (DHCP)"
    }

    # Save state
    $global:DiagnosticState.Network = @{
        AdapterName = if ($activeAdapter) { $activeAdapter.Description } else { "Nenhum adaptador ativo" }
        SettingID = if ($activeAdapter) { $activeAdapter.SettingID } else { $null }
        NagleDisabled = $isNagleDisabled
        ThrottlingDisabled = $isThrottlingDisabled
        DnsType = $dnsType
        DnsServers = $dnsStr
        IsDnsOptimized = $isDnsOptimized
    }

    # Update UI - Nagle
    if ($isNagleDisabled) {
        Set-BadgeColor $BadgeNagle $TxtBadgeNagle "DESATIVADO (SEM DELAY)" "success"
        $TxtDescNagle.Text = "Excelente! Algoritmo de Nagle desativado (TcpAckFrequency=1 / TCPNoDelay=1). Pacotes TCP de jogos são enviados imediatamente sem agrupamento."
        $BtnFixNagle.IsEnabled = $false
        $BtnFixNagle.Content = "✅ Nagle Desativado (Zero Delay)"
        $BtnFixNagle.Background = [Windows.Media.BrushConverter]::new().ConvertFromString("#334155")
    } else {
        Set-BadgeColor $BadgeNagle $TxtBadgeNagle "PADRÃO (ATRASO ATIVO)" "warning"
        $TxtDescNagle.Text = "O Windows está retendo e acumulando pequenos pacotes para poupar tráfego. Isso adiciona de 10 a 20ms de latência e micro-delays em jogos online."
        $BtnFixNagle.IsEnabled = $true
        $BtnFixNagle.Content = "⚡ Desativar Algoritmo de Nagle (1 Clique)"
        $BtnFixNagle.Background = [Windows.Media.BrushConverter]::new().ConvertFromString("#10B981")
    }

    # Update UI - Throttling
    if ($isThrottlingDisabled) {
        Set-BadgeColor $BadgeThrottling $TxtBadgeThrottling "LIBERADO (MÁXIMO)" "success"
        $TxtDescThrottling.Text = "Excelente! O limitador de pacotes do Windows está desativado (NetworkThrottlingIndex=Disabled). Tráfego total liberado para jogos."
        $BtnFixThrottling.IsEnabled = $false
        $BtnFixThrottling.Content = "✅ Tráfego 100% Liberado"
        $BtnFixThrottling.Background = [Windows.Media.BrushConverter]::new().ConvertFromString("#334155")
    } else {
        Set-BadgeColor $BadgeThrottling $TxtBadgeThrottling "LIMITADO (10 pct/ms)" "warning"
        $TxtDescThrottling.Text = "O Windows limita pacotes não-multimídia a 10 pacotes por milissegundo para economizar CPU. Desativar libera fluxo total."
        $BtnFixThrottling.IsEnabled = $true
        $BtnFixThrottling.Content = "⚡ Desativar Throttling de Rede (1 Clique)"
        $BtnFixThrottling.Background = [Windows.Media.BrushConverter]::new().ConvertFromString("#10B981")
    }

    # Update UI - DNS
    if ($isDnsOptimized) {
        Set-BadgeColor $BadgeDns $TxtBadgeDns $dnsType "success"
        $TxtDescDns.Text = "Conexão utilizando DNS gamer de baixa latência e alta privacidade ($dnsStr). Resolução de endereços em rotas otimizadas."
    } else {
        Set-BadgeColor $BadgeDns $TxtBadgeDns $dnsType "warning"
        $TxtDescDns.Text = "Seu computador está utilizando DNS padrão/operadora ($dnsStr). Aplicar Cloudflare (1.1.1.1) ou Google (8.8.8.8) reduz o tempo de busca e melhora o ping."
    }

    # Network Overall Status
    if ($isNagleDisabled -and $isThrottlingDisabled -and $isDnsOptimized) {
        $TxtNetworkOverall.Text = "Sua rede está com todos os parâmetros de baixa latência aplicados! Sem atraso de Nagle, sem throttling e com DNS gamer."
        $BadgeNetworkOverall.Background = [Windows.Media.BrushConverter]::new().ConvertFromString("#065F46")
        $TxtBadgeNetworkOverall.Text = "100% OTIMIZADA PARA JOGOS"
        $TxtBadgeNetworkOverall.Foreground = [Windows.Media.BrushConverter]::new().ConvertFromString("#34D399")
    } else {
        $TxtNetworkOverall.Text = "Parâmetros padrão do Windows estão limitando a sua rede. Clique nos botões abaixo para otimizar pacotes e reduzir seu ping!"
        $BadgeNetworkOverall.Background = [Windows.Media.BrushConverter]::new().ConvertFromString("#78350F")
        $TxtBadgeNetworkOverall.Text = "LATÊNCIA PADRÃO / OTIMIZÁVEL"
        $TxtBadgeNetworkOverall.Foreground = [Windows.Media.BrushConverter]::new().ConvertFromString("#FBBF24")
    }
}

# Function: Populate Tab 6 (Calculadora Visual de FPS por Jogo)
function Update-FpsEstimatorTab {
    $ContainerFpsGames.Children.Clear()

    $cpuName = $global:DiagnosticState.Cpu.Name
    $cpuCores = $global:DiagnosticState.Cpu.Cores
    $gpuName = $global:DiagnosticState.Gpu.Name
    $isIntegrated = $global:DiagnosticState.Gpu.IsIntegrated
    $ramGB = $global:DiagnosticState.RAM.Cap
    $ramDual = $global:DiagnosticState.RAM.Dual
    $ramSpeed = $global:DiagnosticState.RAM.Speed
    $monitorHz = $global:DiagnosticState.Monitor.MaxHz
    if (-not $monitorHz -or $monitorHz -lt 60) { $monitorHz = 60 }

    # 1. Calculate CPU Performance Index (1.0 = Ryzen 5 5600 / i5-12400 baseline)
    $cpuFactor = 1.0
    if ($cpuName -match "9800X3D|7800X3D|7950X3D|14900K|13900K") {
        $cpuFactor = 1.45
    } elseif ($cpuName -match "5800X3D|5700X3D|14700K|13700K|9700X|7700X|7900X") {
        $cpuFactor = 1.30
    } elseif ($cpuName -match "5700X|5800X|5900X|7600|7500F|13600K|14600K|12700K|12900K") {
        $cpuFactor = 1.15
    } elseif ($cpuName -match "5600|12400|13400|14400|12600|11700|11900|10700|10900|3700X|3800X") {
        $cpuFactor = 1.00
    } elseif ($cpuName -match "5500|3600|4500|10400|11400|12100|13100|14100|9700|8700") {
        $cpuFactor = 0.85
    } elseif ($cpuCores -ge 6) {
        $cpuFactor = 0.78
    } elseif ($cpuCores -eq 4) {
        $cpuFactor = 0.60
    } else {
        $cpuFactor = 0.40
    }

    # 2. Calculate GPU Performance Index (1.0 = RTX 3060 / RTX 4060 / RX 6600 XT / RX 7600 baseline)
    $gpuFactor = 1.0
    if ($isIntegrated) {
        if ($gpuName -match "780M|890M|680M|Arc") { $gpuFactor = 0.35 }
        else { $gpuFactor = 0.22 }
    } elseif ($gpuName -match "4090|5090") {
        $gpuFactor = 2.40
    } elseif ($gpuName -match "4080|7900\s*XTX|5080") {
        $gpuFactor = 2.05
    } elseif ($gpuName -match "4070\s*Ti|7900\s*XT|3090\s*Ti|3090") {
        $gpuFactor = 1.75
    } elseif ($gpuName -match "4070|7800\s*XT|6900\s*XT|6950\s*XT|3080") {
        $gpuFactor = 1.52
    } elseif ($gpuName -match "4060\s*Ti|3070|7700\s*XT|6800") {
        $gpuFactor = 1.25
    } elseif ($gpuName -match "6700\s*XT|6750\s*XT|3060\s*Ti|2080\s*Ti") {
        $gpuFactor = 1.15
    } elseif ($gpuName -match "4060|3060|7600|6600\s*XT|6650\s*XT|2070|2080|A770|A750") {
        $gpuFactor = 1.00
    } elseif ($gpuName -match "6600|3050|2060|1660|1080|1070|5700\s*XT|5600\s*XT|A580") {
        $gpuFactor = 0.76
    } elseif ($gpuName -match "1650|1060|580|570|6500\s*XT|5500\s*XT") {
        $gpuFactor = 0.54
    } elseif ($gpuName -match "1050|6400|560|550|960|970|750\s*Ti") {
        $gpuFactor = 0.38
    } else {
        $gpuFactor = 0.65
    }

    # 3. System & Optimization Modifiers
    $sysFactor = 1.0
    $potentialGainPct = 0

    if (-not $ramDual) {
        $sysFactor *= 0.85
        $potentialGainPct += 15
    } elseif ($ramSpeed -ge 3200) {
        $sysFactor *= 1.03
    } else {
        $potentialGainPct += 3
    }

    if ($ramGB -lt 16) {
        $sysFactor *= 0.86
        $potentialGainPct += 14
    }

    if ($global:DiagnosticState.Rebar) {
        $sysFactor *= 1.05
    } elseif (-not $isIntegrated) {
        $potentialGainPct += 6
    }

    if (-not $global:DiagnosticState.VBS) {
        $sysFactor *= 1.04
    } else {
        $potentialGainPct += 5
    }

    if (-not $global:DiagnosticState.Power) {
        $sysFactor *= 0.97
        $potentialGainPct += 3
    }

    # Update Top Banner Summary
    if ($potentialGainPct -ge 5) {
        $TxtFpsSummary.Text = "Hardware analisado: $cpuName + $gpuName ($ramGB GB RAM). Ativando as otimizações e upgrades recomendados neste app, seu PC pode ganhar até +$potentialGainPct% de FPS e estabilidade!"
        $BadgeFpsBoost.Background = [Windows.Media.BrushConverter]::new().ConvertFromString("#78350F")
        $TxtBadgeFpsBoost.Text = "⚡ +$potentialGainPct% FPS POTENCIAL"
        $TxtBadgeFpsBoost.Foreground = [Windows.Media.BrushConverter]::new().ConvertFromString("#FCD34D")
    } else {
        $TxtFpsSummary.Text = "Hardware analisado: $cpuName + $gpuName ($ramGB GB RAM). Seu sistema já está operando com todas as otimizações críticas ativas no teto máximo deste hardware!"
        $BadgeFpsBoost.Background = [Windows.Media.BrushConverter]::new().ConvertFromString("#065F46")
        $TxtBadgeFpsBoost.Text = "🚀 TETO MÁXIMO DE FPS"
        $TxtBadgeFpsBoost.Foreground = [Windows.Media.BrushConverter]::new().ConvertFromString("#34D399")
    }

    # 4. Game Profiles Catalog
    $gamesCatalog = @(
        @{ Name = "🎯 Valorant"; Preset = "Competitivo (1080p / 1440p)"; Base1080 = 330; CpuWeight = 0.65; GpuWeight = 0.35; Ratio1440 = 0.82 },
        @{ Name = "🔮 Deadlock (Source 2)"; Preset = "Competitivo 6v6 / Low Latency"; Base1080 = 165; CpuWeight = 0.55; GpuWeight = 0.45; Ratio1440 = 0.75 },
        @{ Name = "🔫 Counter-Strike 2 (CS2)"; Preset = "Competitivo / Sombras Médias"; Base1080 = 220; CpuWeight = 0.55; GpuWeight = 0.45; Ratio1440 = 0.76 },
        @{ Name = "⚔️ League of Legends"; Preset = "Qualidade Muito Alta"; Base1080 = 260; CpuWeight = 0.65; GpuWeight = 0.35; Ratio1440 = 0.85 },
        @{ Name = "🏗️ Fortnite"; Preset = "Modo Desempenho / Competitivo"; Base1080 = 230; CpuWeight = 0.55; GpuWeight = 0.45; Ratio1440 = 0.76 },
        @{ Name = "🚓 GTA V / FiveM (Roleplay)"; Preset = "Muito Alto / Cidade Cheia"; Base1080 = 115; CpuWeight = 0.50; GpuWeight = 0.50; Ratio1440 = 0.75 },
        @{ Name = "🪂 Call of Duty: Warzone"; Preset = "Competitivo + DLSS/FSR Qualidade"; Base1080 = 128; CpuWeight = 0.45; GpuWeight = 0.55; Ratio1440 = 0.74 },
        @{ Name = "🤖 Cyberpunk 2077"; Preset = "Qualidade Alta + Upscaling"; Base1080 = 92; CpuWeight = 0.28; GpuWeight = 0.72; Ratio1440 = 0.70 }
    )

    $estimatesList = [System.Collections.Generic.List[PSObject]]::new()

    for ($i = 0; $i -lt $gamesCatalog.Count; $i++) {
        $g = $gamesCatalog[$i]
        $weightedPerf = (($cpuFactor * $g.CpuWeight) + ($gpuFactor * $g.GpuWeight)) * $sysFactor
        if ($isIntegrated -and $g.GpuWeight -ge 0.50) {
            $weightedPerf = ($gpuFactor * 0.85 + $cpuFactor * 0.15) * $sysFactor
        }

        $fps1080 = [math]::Max(15, [int][math]::Round($g.Base1080 * $weightedPerf))
        $lowMult = if ($ramDual) { 0.74 } else { 0.58 }
        $fps1Low = [math]::Max(10, [int][math]::Round($fps1080 * $lowMult))
        $fps1440 = [math]::Max(12, [int][math]::Round($fps1080 * $g.Ratio1440))

        $tierText = ""
        $tierBg = ""
        $tierFg = ""
        $barColor = ""
        if ($fps1080 -ge 144) {
            $tierText = "🟢 144+ FPS COMPETITIVO"
            $tierBg = "#065F46"; $tierFg = "#34D399"; $barColor = "#10B981"
        } elseif ($fps1080 -ge 60) {
            $tierText = "🔵 60+ FPS FLUIDO"
            $tierBg = "#1E3A8A"; $tierFg = "#93C5FD"; $barColor = "#38BDF8"
        } elseif ($fps1080 -ge 30) {
            $tierText = "🟡 30+ FPS JOGÁVEL"
            $tierBg = "#78350F"; $tierFg = "#FCD34D"; $barColor = "#F59E0B"
        } else {
            $tierText = "🔴 ABAIXO DE 30 FPS"
            $tierBg = "#7F1D1D"; $tierFg = "#FCA5A5"; $barColor = "#EF4444"
        }

        $estimatesList.Add([PSCustomObject]@{
            Name = $g.Name
            Preset = $g.Preset
            Fps1080 = $fps1080
            Fps1Low = $fps1Low
            Fps1440 = $fps1440
            TierText = $tierText
            IsHigh = ($fps1080 -ge 60)
        })

        # Build WPF Card
        $card = New-Object Windows.Controls.Border
        $card.Background = [Windows.Media.BrushConverter]::new().ConvertFromString("#1E2235")
        $card.CornerRadius = New-Object Windows.CornerRadius(12)
        $card.Padding = New-Object Windows.Thickness(18)
        $marginRight = if (($i % 2) -eq 0) { 8 } else { 0 }
        $marginLeft = if (($i % 2) -eq 1) { 8 } else { 0 }
        $card.Margin = New-Object Windows.Thickness($marginLeft, 0, $marginRight, 14)

        $stack = New-Object Windows.Controls.StackPanel

        # Header Row
        $hdrGrid = New-Object Windows.Controls.Grid
        $c0 = New-Object Windows.Controls.ColumnDefinition; $c0.Width = New-Object Windows.GridLength(1, [Windows.GridUnitType]::Star)
        $c1 = New-Object Windows.Controls.ColumnDefinition; $c1.Width = [Windows.GridLength]::Auto
        $null = $hdrGrid.ColumnDefinitions.Add($c0)
        $null = $hdrGrid.ColumnDefinitions.Add($c1)

        $titleTxt = New-Object Windows.Controls.TextBlock
        $titleTxt.Text = $g.Name
        $titleTxt.FontSize = 15
        $titleTxt.FontWeight = "Bold"
        $titleTxt.Foreground = [Windows.Media.BrushConverter]::new().ConvertFromString("#F8FAFC")
        [Windows.Controls.Grid]::SetColumn($titleTxt, 0)
        $null = $hdrGrid.Children.Add($titleTxt)

        $badge = New-Object Windows.Controls.Border
        $badge.Background = [Windows.Media.BrushConverter]::new().ConvertFromString($tierBg)
        $badge.CornerRadius = New-Object Windows.CornerRadius(6)
        $badge.Padding = New-Object Windows.Thickness(8, 3, 8, 3)
        $badgeTxt = New-Object Windows.Controls.TextBlock
        $badgeTxt.Text = $tierText
        $badgeTxt.FontSize = 11
        $badgeTxt.FontWeight = "Bold"
        $badgeTxt.Foreground = [Windows.Media.BrushConverter]::new().ConvertFromString($tierFg)
        $badge.Child = $badgeTxt
        [Windows.Controls.Grid]::SetColumn($badge, 1)
        $null = $hdrGrid.Children.Add($badge)

        $null = $stack.Children.Add($hdrGrid)

        # Preset Subtitle
        $presetTxt = New-Object Windows.Controls.TextBlock
        $presetTxt.Text = "Qualidade: $($g.Preset)"
        $presetTxt.FontSize = 12
        $presetTxt.Foreground = [Windows.Media.BrushConverter]::new().ConvertFromString("#94A3B8")
        $presetTxt.Margin = New-Object Windows.Thickness(0, 4, 0, 12)
        $null = $stack.Children.Add($presetTxt)

        # FPS Metrics Row
        $metricsGrid = New-Object Windows.Controls.Grid
        $mc0 = New-Object Windows.Controls.ColumnDefinition; $mc0.Width = New-Object Windows.GridLength(1, [Windows.GridUnitType]::Star)
        $mc1 = New-Object Windows.Controls.ColumnDefinition; $mc1.Width = New-Object Windows.GridLength(1, [Windows.GridUnitType]::Star)
        $mc2 = New-Object Windows.Controls.ColumnDefinition; $mc2.Width = New-Object Windows.GridLength(1, [Windows.GridUnitType]::Star)
        $null = $metricsGrid.ColumnDefinitions.Add($mc0)
        $null = $metricsGrid.ColumnDefinitions.Add($mc1)
        $null = $metricsGrid.ColumnDefinitions.Add($mc2)

        # Box 1: 1080p Average
        $b1 = New-Object Windows.Controls.StackPanel
        $b1Lbl = New-Object Windows.Controls.TextBlock; $b1Lbl.Text = "MÉDIA 1080p (Full HD)"; $b1Lbl.FontSize = 10; $b1Lbl.FontWeight = "Bold"; $b1Lbl.Foreground = [Windows.Media.BrushConverter]::new().ConvertFromString("#94A3B8")
        $b1Val = New-Object Windows.Controls.TextBlock; $b1Val.Text = "~$fps1080 FPS"; $b1Val.FontSize = 18; $b1Val.FontWeight = "Bold"; $b1Val.Foreground = [Windows.Media.BrushConverter]::new().ConvertFromString($barColor)
        $null = $b1.Children.Add($b1Lbl); $null = $b1.Children.Add($b1Val)
        [Windows.Controls.Grid]::SetColumn($b1, 0); $null = $metricsGrid.Children.Add($b1)

        # Box 2: 1% Low
        $b2 = New-Object Windows.Controls.StackPanel
        $b2Lbl = New-Object Windows.Controls.TextBlock; $b2Lbl.Text = "1% LOW (Estabilidade)"; $b2Lbl.FontSize = 10; $b2Lbl.FontWeight = "Bold"; $b2Lbl.Foreground = [Windows.Media.BrushConverter]::new().ConvertFromString("#94A3B8")
        $b2Val = New-Object Windows.Controls.TextBlock; $b2Val.Text = "~$fps1Low FPS"; $b2Val.FontSize = 16; $b2Val.FontWeight = "SemiBold"; $b2Val.Foreground = [Windows.Media.BrushConverter]::new().ConvertFromString("#E2E8F0")
        $null = $b2.Children.Add($b2Lbl); $null = $b2.Children.Add($b2Val)
        [Windows.Controls.Grid]::SetColumn($b2, 1); $null = $metricsGrid.Children.Add($b2)

        # Box 3: 1440p Quad HD
        $b3 = New-Object Windows.Controls.StackPanel
        $b3Lbl = New-Object Windows.Controls.TextBlock; $b3Lbl.Text = "MÉDIA 1440p (Quad HD)"; $b3Lbl.FontSize = 10; $b3Lbl.FontWeight = "Bold"; $b3Lbl.Foreground = [Windows.Media.BrushConverter]::new().ConvertFromString("#94A3B8")
        $b3Val = New-Object Windows.Controls.TextBlock; $b3Val.Text = "~$fps1440 FPS"; $b3Val.FontSize = 16; $b3Val.FontWeight = "SemiBold"; $b3Val.Foreground = [Windows.Media.BrushConverter]::new().ConvertFromString("#38BDF8")
        $null = $b3.Children.Add($b3Lbl); $null = $b3.Children.Add($b3Val)
        [Windows.Controls.Grid]::SetColumn($b3, 2); $null = $metricsGrid.Children.Add($b3)

        $null = $stack.Children.Add($metricsGrid)

        # Visual Progress Bar
        $pBar = New-Object Windows.Controls.ProgressBar
        $pBar.Minimum = 0
        $pBar.Maximum = 300
        $pBar.Value = [math]::Min(300, $fps1080)
        $pBar.Height = 8
        $pBar.Margin = New-Object Windows.Thickness(0, 12, 0, 8)
        $pBar.Background = [Windows.Media.BrushConverter]::new().ConvertFromString("#0F111A")
        $pBar.Foreground = [Windows.Media.BrushConverter]::new().ConvertFromString($barColor)
        $pBar.BorderThickness = New-Object Windows.Thickness(0)
        $null = $stack.Children.Add($pBar)

        # Monitor Sync Note
        $monNote = New-Object Windows.Controls.TextBlock
        $monNote.FontSize = 11
        if ($fps1080 -ge $monitorHz) {
            $monNote.Text = "✅ Aproveita 100% da taxa máxima do seu monitor ($monitorHz Hz)."
            $monNote.Foreground = [Windows.Media.BrushConverter]::new().ConvertFromString("#34D399")
        } else {
            $monNote.Text = "ℹ️ Rodará a ~$fps1080 FPS no seu monitor de $monitorHz Hz."
            $monNote.Foreground = [Windows.Media.BrushConverter]::new().ConvertFromString("#94A3B8")
        }
        $null = $stack.Children.Add($monNote)

        $card.Child = $stack
        $null = $ContainerFpsGames.Children.Add($card)
    }

    $global:DiagnosticState.FpsEstimates = $estimatesList
}

# Helper: Catalog of Post-Format WinGet Packages
function Get-PostFormatPackagesCatalog {
    return @(
        @{ CheckBox = $ChkPkgVcX64;       Id = "Microsoft.VCRedist.2015+.x64";       BaseName = "Microsoft Visual C++ 2015–2022 Redistributable (x64)"; Category = "Runtimes"; Essential = $true }
        @{ CheckBox = $ChkPkgVcX86;       Id = "Microsoft.VCRedist.2015+.x86";       BaseName = "Microsoft Visual C++ 2015–2022 Redistributable (x86)"; Category = "Runtimes"; Essential = $true }
        @{ CheckBox = $ChkPkgDirectX;     Id = "Microsoft.DirectX";                  BaseName = "Microsoft DirectX End-User Runtime";                   Category = "Runtimes"; Essential = $true }
        @{ CheckBox = $ChkPkgDotNet8;     Id = "Microsoft.DotNet.DesktopRuntime.8";  BaseName = "Microsoft .NET Desktop Runtime 8.0";                   Category = "Runtimes"; Essential = $true }
        @{ CheckBox = $ChkPkgSteam;       Id = "Valve.Steam";                        BaseName = "Steam (Valve)";                                        Category = "Launchers"; Essential = $true }
        @{ CheckBox = $ChkPkgEpic;        Id = "EpicGames.EpicGamesLauncher";        BaseName = "Epic Games Launcher";                                  Category = "Launchers"; Essential = $false }
        @{ CheckBox = $ChkPkgUbisoft;     Id = "Ubisoft.Connect";                    BaseName = "Ubisoft Connect";                                      Category = "Launchers"; Essential = $false }
        @{ CheckBox = $ChkPkgEaApp;       Id = "ElectronicArts.EADesktop";           BaseName = "EA App";                                               Category = "Launchers"; Essential = $false }
        @{ CheckBox = $ChkPkgGog;         Id = "GOG.Galaxy";                         BaseName = "GOG Galaxy";                                           Category = "Launchers"; Essential = $false }
        @{ CheckBox = $ChkPkgBattleNet;   Id = "Blizzard.BattleNet";                 BaseName = "Blizzard Battle.net";                                  Category = "Launchers"; Essential = $false }
        @{ CheckBox = $ChkPkgDiscord;     Id = "Discord.Discord";                    BaseName = "Discord (Chat de Voz & Comunidades)";                  Category = "Comunicação"; Essential = $true }
        @{ CheckBox = $ChkPkgObs;         Id = "OBSProject.OBSStudio";               BaseName = "OBS Studio (Gravação & Lives)";                        Category = "Comunicação"; Essential = $false }
        @{ CheckBox = $ChkPkgAfterburner; Id = "Guru3D.Afterburner";                 BaseName = "MSI Afterburner (+ RivaTuner Overlay)";                Category = "Utilitários"; Essential = $false }
        @{ CheckBox = $ChkPkgHwinfo;      Id = "REALiX.HWiNFO";                      BaseName = "HWiNFO (Sensores Térmicos & Tensões)";                 Category = "Utilitários"; Essential = $false }
        @{ CheckBox = $ChkPkg7Zip;        Id = "7zip.7zip";                          BaseName = "7-Zip (Descompactador Ultraleve)";                     Category = "Utilitários"; Essential = $true }
    )
}

# Function: Populate Tab 7 (Pós-Formatação, Drivers & Apps Gamer)
function Update-PostFormatSetupTab {
    $wingetCmd = Get-Command winget -ErrorAction SilentlyContinue
    $hasWinget = ($null -ne $wingetCmd)

    # Fast local checks for essential runtimes
    $hasVcX64 = $false
    $hasVcX86 = $false
    $hasDotNet8 = $false

    try {
        $vc64 = Get-ItemProperty "HKLM:\SOFTWARE\Microsoft\VisualStudio\14.0\VC\Runtimes\x64" -ErrorAction SilentlyContinue
        if (-not $vc64) { $vc64 = Get-ItemProperty "HKLM:\SOFTWARE\WOW6432Node\Microsoft\VisualStudio\14.0\VC\Runtimes\x64" -ErrorAction SilentlyContinue }
        if ($vc64 -and $vc64.Installed -eq 1) { $hasVcX64 = $true }
    } catch {}

    try {
        $vc86 = Get-ItemProperty "HKLM:\SOFTWARE\WOW6432Node\Microsoft\VisualStudio\14.0\VC\Runtimes\x86" -ErrorAction SilentlyContinue
        if (-not $vc86) { $vc86 = Get-ItemProperty "HKLM:\SOFTWARE\Microsoft\VisualStudio\14.0\VC\Runtimes\x86" -ErrorAction SilentlyContinue }
        if ($vc86 -and $vc86.Installed -eq 1) { $hasVcX86 = $true }
    } catch {}

    try {
        if (Test-Path "C:\Program Files\dotnet\shared\Microsoft.WindowsDesktop.App\8.*") {
            $hasDotNet8 = $true
        }
    } catch {}

    $ChkPkgVcX64.Content = "Microsoft Visual C++ 2015–2022 (x64)" + $(if ($hasVcX64) { "  [✅ Instalado]" } else { "  [⚠️ Pendente]" })
    $ChkPkgVcX86.Content = "Microsoft Visual C++ 2015–2022 (x86)" + $(if ($hasVcX86) { "  [✅ Instalado]" } else { "  [⚠️ Pendente]" })
    $ChkPkgDotNet8.Content = "Microsoft .NET Desktop Runtime 8.0" + $(if ($hasDotNet8) { "  [✅ Instalado]" } else { "" })

    $runtimesComplete = ($hasVcX64 -and $hasVcX86)
    if ($runtimesComplete) {
        Set-BadgeColor $BadgeSetupRuntimes $TxtBadgeSetupRuntimes "VC++ INSTALADO" "success"
    } else {
        Set-BadgeColor $BadgeSetupRuntimes $TxtBadgeSetupRuntimes "FALTANDO VC++" "warning"
    }

    # Update WinGet status badge
    if ($hasWinget) {
        Set-BadgeColor $BadgeWingetStatus $TxtBadgeWingetStatus "WINGET ATIVO" "success"
        $TxtSetupSummary.Text = "Gerenciador oficial WinGet detectado! Selecione abaixo os runtimes, launchers e utilitários desejados para instalar silenciosamente sem adwares."
        $BtnRunWingetInstall.IsEnabled = $true
    } else {
        Set-BadgeColor $BadgeWingetStatus $TxtBadgeWingetStatus "WINGET AUSENTE" "danger"
        $TxtSetupSummary.Text = "Atenção: O 'Instalador de Aplicativo' (winget) não foi encontrado no PATH. Atualize o 'Instalador de Aplicativo' na Microsoft Store antes de usar a instalação em 1 clique."
        $BtnRunWingetInstall.IsEnabled = $false
    }

    # Update GPU Driver Assistant Info
    $gpuVen = $global:DiagnosticState.Gpu.Vendor
    $gpuNm = $global:DiagnosticState.Gpu.Name
    $drvVer = $global:DiagnosticState.Gpu.DriverVersion

    if ($gpuVen -eq "NVIDIA") {
        $TxtSetupDriverInfo.Text = "GPU NVIDIA detectada: $gpuNm (Driver WMI: $drvVer). Instale o NVIDIA App / GeForce Experience ou baixe o driver Game Ready mais recente."
        $BtnInstallGpuOfficial.Content = "🟢 NVIDIA App / Driver Oficial"
    } elseif ($gpuVen -eq "AMD") {
        $TxtSetupDriverInfo.Text = "GPU AMD Radeon detectada: $gpuNm (Driver WMI: $drvVer). Abra o portal oficial para baixar o instalador Auto-Detect do AMD Software: Adrenalin Edition."
        $BtnInstallGpuOfficial.Content = "🔴 Baixar AMD Adrenalin Oficial"
    } else {
        $TxtSetupDriverInfo.Text = "Gráficos Intel detectados: $gpuNm (Driver WMI: $drvVer). Instale o Intel Driver & Support Assistant via WinGet para manter GPU e Wi-Fi/Bluetooth atualizados."
        $BtnInstallGpuOfficial.Content = "🔵 Intel Driver & Support Assistant"
    }

    $global:DiagnosticState.Setup = @{
        HasWinget = $hasWinget
        HasVcX64 = $hasVcX64
        HasVcX86 = $hasVcX86
        HasDotNet8 = $hasDotNet8
        RuntimesComplete = $runtimesComplete
    }
}

# Helper: Locate League of Legends Installation Directory Automatically
function Find-LeagueOfLegendsPath {
    # 1. Check RiotClientInstalls.json
    $riotJsonPath = "C:\ProgramData\Riot Games\RiotClientInstalls.json"
    if (Test-Path $riotJsonPath) {
        try {
            $rj = Get-Content $riotJsonPath -Raw -Encoding UTF8 | ConvertFrom-Json
            if ($rj.associated_client) {
                foreach ($prop in $rj.associated_client.PSObject.Properties) {
                    if ($prop.Name -match "League of Legends") {
                        $cand = $prop.Name.Replace("/", "\").TrimEnd("\")
                        if (Test-Path (Join-Path $cand "Game\League of Legends.exe")) {
                            return $cand
                        }
                    }
                }
            }
        } catch {}
    }

    # 2. Check Windows Uninstall Registry
    foreach ($hive in @("HKCU:\Software\Microsoft\Windows\CurrentVersion\Uninstall\Riot Game league_of_legends.live", "HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\Riot Game league_of_legends.live")) {
        if (Test-Path $hive) {
            try {
                $loc = (Get-ItemProperty $hive -ErrorAction SilentlyContinue).InstallLocation
                if ($loc) {
                    $cand = $loc.Replace("/", "\").TrimEnd("\")
                    if (Test-Path (Join-Path $cand "Game\League of Legends.exe")) {
                        return $cand
                    }
                }
            } catch {}
        }
    }

    # 3. Check standard drives
    foreach ($drv in @("C:", "D:", "E:", "F:", "G:")) {
        $cand = "$drv\Riot Games\League of Legends"
        if (Test-Path (Join-Path $cand "Game\League of Legends.exe")) {
            return $cand
        }
    }

    return $null
}

# Helper: Read key inside a specific [Section] of an INI file (game.cfg)
function Get-LolIniValue($filePath, $sectionName, $keyName) {
    if (-not (Test-Path $filePath)) { return $null }
    $inSection = $false
    foreach ($line in (Get-Content $filePath -Encoding UTF8 -ErrorAction SilentlyContinue)) {
        $trimmed = $line.Trim()
        if ($trimmed -match '^\[(.+)\]$') {
            $inSection = ($matches[1] -ieq $sectionName)
            continue
        }
        if ($inSection -and $trimmed -match "^$([regex]::Escape($keyName))\s*=\s*(.*)$") {
            return $matches[1].Trim()
        }
    }
    return $null
}

# Helper: Surgically update keys per [Section] in game.cfg without touching keybinds/audio/HUD
function Set-LolIniValues($filePath, [hashtable]$sectionUpdates) {
    [System.Collections.Generic.List[string]]$lines = [System.Collections.Generic.List[string]]::new()
    if (Test-Path -LiteralPath $filePath) {
        foreach ($ln in @([System.IO.File]::ReadAllLines($filePath))) {
            $null = $lines.Add([string]$ln)
        }
    }

    foreach ($sec in $sectionUpdates.Keys) {
        $kvMap = $sectionUpdates[$sec]
        $secStart = -1
        $secEnd = $lines.Count

        for ($i = 0; $i -lt $lines.Count; $i++) {
            if ($lines[$i].Trim() -match '^\[(.+)\]$') {
                if ($matches[1] -ieq $sec) {
                    $secStart = $i
                } elseif ($secStart -ge 0 -and $secEnd -eq $lines.Count) {
                    $secEnd = $i
                    break
                }
            }
        }

        if ($secStart -lt 0) {
            if ($lines.Count -gt 0 -and $lines[$lines.Count - 1].Trim() -ne "") { $null = $lines.Add("") }
            $null = $lines.Add("[$sec]")
            foreach ($k in $kvMap.Keys) {
                $null = $lines.Add("$k=$($kvMap[$k])")
            }
        } else {
            foreach ($k in $kvMap.Keys) {
                $val = $kvMap[$k]
                $foundKey = $false
                for ($j = $secStart + 1; $j -lt $secEnd; $j++) {
                    if ($lines[$j].Trim() -match "^$([regex]::Escape($k))\s*=") {
                        $lines[$j] = "$k=$val"
                        $foundKey = $true
                        break
                    }
                }
                if (-not $foundKey) {
                    $lines.Insert($secEnd, "$k=$val")
                    $secEnd++
                }
            }
        }
    }

    $utf8NoBom = New-Object System.Text.UTF8Encoding($false)
    [System.IO.File]::WriteAllLines($filePath, [string[]]@($lines), $utf8NoBom)
}

# Helper: Check if LeagueClient or League of Legends match is currently running
function Test-LolProcessRunning {
    $inMatch = Get-Process -Name "League of Legends" -ErrorAction SilentlyContinue
    $inClient = Get-Process -Name "LeagueClient","LeagueClientUx" -ErrorAction SilentlyContinue
    return @{
        InMatch = ($null -ne $inMatch)
        InClient = ($null -ne $inClient)
        AnyRunning = (($null -ne $inMatch) -or ($null -ne $inClient))
    }
}

# Function: Populate League of Legends Optimizer Tab
function Update-LolOptimizerTab {
    $lolDir = Find-LeagueOfLegendsPath
    $isInstalled = ($null -ne $lolDir)

    if (-not $isInstalled) {
        $TxtLolOverall.Text = "League of Legends não foi localizado neste PC. Caso esteja em uma pasta personalizada, instale pelo Riot Client para liberar as otimizações automáticas de arquivos (as otimizações de rede/sistema continuam disponíveis)."
        Set-BadgeColor $BadgeLolOverall $TxtBadgeLolOverall "NÃO INSTALADO" "warning"
        $BtnLolOptimizeAll.IsEnabled = $false
        $BtnLolGpuCpu.IsEnabled = $false
        $BtnLolInput.IsEnabled = $false
        $BtnLolApplyCfg.IsEnabled = $false
        $BtnLolRestoreCfg.IsEnabled = $false
        $BtnLolClientFast.IsEnabled = $false
        $BtnLolClientNormal.IsEnabled = $false
        $BtnLolCleanCache.IsEnabled = $false
        $BtnLolOpenFolder.IsEnabled = $false

        Set-BadgeColor $BadgeLolGpuCpu $TxtBadgeLolGpuCpu "AGUARDANDO LOL" "default"
        Set-BadgeColor $BadgeLolInput $TxtBadgeLolInput "AGUARDANDO LOL" "default"
        Set-BadgeColor $BadgeLolCfg $TxtBadgeLolCfg "AGUARDANDO LOL" "default"
        Set-BadgeColor $BadgeLolClient $TxtBadgeLolClient "AGUARDANDO LOL" "default"
        Set-BadgeColor $BadgeLolCache $TxtBadgeLolCache "AGUARDANDO LOL" "default"

        $global:DiagnosticState.LoL = @{ Installed = $false }
        return
    }

    $gameExe = Join-Path $lolDir "Game\League of Legends.exe"
    $gameCfg = Join-Path $lolDir "Config\game.cfg"
    $gameCfgBak = Join-Path $lolDir "Config\game.cfg.gameready.bak"
    $lcuPrefs = Join-Path $lolDir "Config\LCULocalPreferences.yaml"
    $lcuSettings = Join-Path $lolDir "Config\LeagueClientSettings.yaml"

    # Detect region/locale
    $lolRegion = "BR"
    if (Test-Path $lcuSettings) {
        try {
            $rawSet = Get-Content $lcuSettings -Raw -Encoding UTF8
            if ($rawSet -match 'region:\s*"([^"]+)"') { $lolRegion = $matches[1] }
        } catch {}
    }

    # 1. Check GPU High Performance & CPU High Priority
    $hasGpuHigh = $false
    $hasCpuHigh = $false
    try {
        $gVal = [Microsoft.Win32.Registry]::GetValue("HKEY_CURRENT_USER\Software\Microsoft\DirectX\UserGpuPreferences", $gameExe, "")
        if ("$gVal" -match "GpuPreference=2") { $hasGpuHigh = $true }
    } catch {}
    try {
        $cVal = [Microsoft.Win32.Registry]::GetValue("HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\League of Legends.exe\PerfOptions", "CpuPriorityClass", $null)
        if ($null -ne $cVal -and [int]$cVal -eq 3) { $hasCpuHigh = $true }
    } catch {}
    $gpuCpuOk = ($hasGpuHigh -and $hasCpuHigh)

    if ($gpuCpuOk) {
        Set-BadgeColor $BadgeLolGpuCpu $TxtBadgeLolGpuCpu "GPU MÁX + CPU ALTA" "success"
        $TxtDescLolGpuCpu.Text = "Excelente! 'League of Legends.exe' está vinculado à GPU de Alto Desempenho e inicia automaticamente com Prioridade Alta de CPU nas teamfights."
        $BtnLolGpuCpu.IsEnabled = $false
        $BtnLolGpuCpu.Content = "✅ Prioridade & GPU Ativas"
        $BtnLolGpuCpu.Background = [Windows.Media.BrushConverter]::new().ConvertFromString("#334155")
    } else {
        Set-BadgeColor $BadgeLolGpuCpu $TxtBadgeLolGpuCpu "PRIORIDADE PADRÃO" "warning"
        $TxtDescLolGpuCpu.Text = "O executável do LoL ainda opera em prioridade comum do Windows. Vincular GPU máxima e CPU High Priority estabiliza os FPS mínimos nas lutas 5v5."
        $BtnLolGpuCpu.IsEnabled = $true
        $BtnLolGpuCpu.Content = "⚡ Vincular GPU Máxima & Prioridade Alta"
        $BtnLolGpuCpu.Background = [Windows.Media.BrushConverter]::new().ConvertFromString("#10B981")
    }

    # 2. Check Fullscreen Optimizations (FSO), High-DPI & GameDVR
    $hasFsoOff = $false
    $hasDvrOff = $false
    try {
        $lVal = [Microsoft.Win32.Registry]::GetValue("HKEY_CURRENT_USER\Software\Microsoft\Windows NT\CurrentVersion\AppCompatFlags\Layers", $gameExe, "")
        if ("$lVal" -match "DISABLEDXMAXIMIZEDWINDOWEDMODE" -and "$lVal" -match "HIGHDPIAWARE") {
            $hasFsoOff = $true
        }
    } catch {}
    try {
        $dvrVal = [Microsoft.Win32.Registry]::GetValue("HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\GameDVR", "AppCaptureEnabled", $null)
        $gcsVal = [Microsoft.Win32.Registry]::GetValue("HKEY_CURRENT_USER\System\GameConfigStore", "GameDVR_Enabled", $null)
        if (($null -ne $dvrVal -and [int]$dvrVal -eq 0) -or ($null -ne $gcsVal -and [int]$gcsVal -eq 0)) {
            $hasDvrOff = $true
        }
    } catch {}
    $inputOk = ($hasFsoOff -and $hasDvrOff)

    if ($inputOk) {
        Set-BadgeColor $BadgeLolInput $TxtBadgeLolInput "ZERO INPUT LAG" "success"
        $TxtDescLolInput.Text = "Excelente! Otimizações de Tela Cheia desativadas, DPI nativo 1:1 no cursor e gravação em segundo plano (GameDVR) desligada."
        $BtnLolInput.IsEnabled = $false
        $BtnLolInput.Content = "✅ Latência de Clique Otimizada"
        $BtnLolInput.Background = [Windows.Media.BrushConverter]::new().ConvertFromString("#334155")
    } else {
        Set-BadgeColor $BadgeLolInput $TxtBadgeLolInput "FSO / DVR ATIVOS" "warning"
        $TxtDescLolInput.Text = "O compositor de janelas (FSO) ou o GameDVR estão ativos sobre o LoL, podendo causar atraso no clique direito (kiting) e tela preta no Alt+Tab."
        $BtnLolInput.IsEnabled = $true
        $BtnLolInput.Content = "🎯 Eliminar Input Lag de Tela Cheia & DVR"
        $BtnLolInput.Background = [Windows.Media.BrushConverter]::new().ConvertFromString("#10B981")
    }

    # 3. Check game.cfg Competitive Preset
    $winMode = Get-LolIniValue $gameCfg "General" "WindowMode"
    $vsync = Get-LolIniValue $gameCfg "General" "WaitForVerticalSync"
    $eyeCandy = Get-LolIniValue $gameCfg "General" "HideEyeCandy"
    $shadows = Get-LolIniValue $gameCfg "Performance" "ShadowQuality"
    $predict = Get-LolIniValue $gameCfg "General" "PredictMovement"
    $hasCfgBackup = (Test-Path $gameCfgBak)

    $cfgOk = ($vsync -eq "0" -and $eyeCandy -eq "1" -and $shadows -eq "0" -and $winMode -eq "0")
    $winModeLabel = switch ($winMode) { "0" { "Tela Cheia" } "1" { "Janela" } "2" { "Sem Moldura" } default { "Padrão" } }

    if ($cfgOk) {
        Set-BadgeColor $BadgeLolCfg $TxtBadgeLolCfg "PRESET PRO-PLAY" "success"
        $TxtDescLolCfg.Text = "Configurado p/ Ranked: Tela Cheia Exclusiva, Sombras Desligadas, Sem Enfeites de Mapa (EyeCandy Off) e V-Sync Off. Atalhos preservados!"
        $BtnLolApplyCfg.Content = "✅ Preset Pro-Play Ativo"
        $BtnLolApplyCfg.Background = [Windows.Media.BrushConverter]::new().ConvertFromString("#334155")
    } else {
        $shadowLbl = if ($shadows -eq "0") { "Sombras Off" } else { "Sombras Ativas" }
        Set-BadgeColor $BadgeLolCfg $TxtBadgeLolCfg "$winModeLabel | $shadowLbl" "warning"
        $TxtDescLolCfg.Text = "Atual: Modo $winModeLabel, $shadowLbl, EyeCandy=$(if ($eyeCandy -eq '1'){'Off'}else{'On'}). Aplique o Preset Pro-Play para +15% a +30% de FPS e máxima clareza visual."
        $BtnLolApplyCfg.Content = "⚔️ Aplicar Preset Pro-Play"
        $BtnLolApplyCfg.Background = [Windows.Media.BrushConverter]::new().ConvertFromString("#4F46E5")
    }
    $BtnLolApplyCfg.IsEnabled = $true
    $BtnLolRestoreCfg.IsEnabled = $hasCfgBackup

    # 4. Check League Client Low-Spec & Close During Game (LCULocalPreferences.yaml)
    $closeClient = $false
    $potatoMode = $false
    if (Test-Path $lcuPrefs) {
        try {
            $rawLcu = Get-Content $lcuPrefs -Raw -Encoding UTF8
            if ($rawLcu -match "closeLeagueClientDuringGame:\s*true") { $closeClient = $true }
            if ($rawLcu -match "potatoModeEnabled:\s*true") { $potatoMode = $true }
        } catch {}
    }
    $clientOk = ($closeClient -and $potatoMode)

    if ($clientOk) {
        Set-BadgeColor $BadgeLolClient $TxtBadgeLolClient "MODO ULTRA-LEVE" "success"
        $TxtDescLolClient.Text = "Excelente! Modo Leve ativo e LeagueClient configurado para encerrar processos Chromium durante a partida, liberando até 1.5 GB de RAM."
        $BtnLolClientFast.Background = [Windows.Media.BrushConverter]::new().ConvertFromString("#334155")
        $BtnLolClientFast.Content = "✅ Cliente Leve Ativo"
    } else {
        Set-BadgeColor $BadgeLolClient $TxtBadgeLolClient "RODANDO EM FUNDO" "warning"
        $TxtDescLolClient.Text = "O League Client permanece aberto consumindo RAM e CPU (CEF/Chromium) durante suas partidas. Ative o Modo Ultra-Leve para evitar engasgos."
        $BtnLolClientFast.Background = [Windows.Media.BrushConverter]::new().ConvertFromString("#4F46E5")
        $BtnLolClientFast.Content = "🚀 Ativar Cliente Ultra-Leve"
    }
    $BtnLolClientFast.IsEnabled = $true
    $BtnLolClientNormal.IsEnabled = $true

    # 5. Check LoL WebCache & Logs Size
    $lolJunkBytes = 0
    $lolCacheTargets = @(
        (Join-Path $lolDir "Saved\webcache"),
        (Join-Path $lolDir "Logs"),
        (Join-Path $lolDir "Game\Logs"),
        (Join-Path $env:LOCALAPPDATA "Riot Games\League of Legends\Logs")
    )
    foreach ($cp in $lolCacheTargets) {
        if (Test-Path $cp) {
            $sum = (Get-ChildItem -Path $cp -Recurse -File -Force -ErrorAction SilentlyContinue | Measure-Object -Property Length -Sum).Sum
            if ($sum) { $lolJunkBytes += $sum }
        }
    }
    $dbgLog = Join-Path $lolDir "debug.log"
    if (Test-Path $dbgLog) { $lolJunkBytes += (Get-Item $dbgLog -ErrorAction SilentlyContinue).Length }

    $lolJunkMB = [math]::Round(($lolJunkBytes / 1MB), 1)
    if ($lolJunkMB -ge 250) {
        Set-BadgeColor $BadgeLolCache $TxtBadgeLolCache "$lolJunkMB MB ACUMULADOS" "warning"
        $TxtDescLolCache.Text = "Foram encontrados $lolJunkMB MB em WebCache CEF e logs antigos do LoL. Limpar resolve travamentos na Loja/Espólios e acelera o pós-jogo."
    } else {
        Set-BadgeColor $BadgeLolCache $TxtBadgeLolCache "LIMPO ($lolJunkMB MB)" "success"
        $TxtDescLolCache.Text = "Cache de navegador interno do cliente (webcache) e pasta de logs do LoL estão enxutos ($lolJunkMB MB)."
    }
    $BtnLolCleanCache.IsEnabled = $true
    $BtnLolOpenFolder.IsEnabled = $true

    # Overall Banner Score for LoL
    $checksDone = @(@($gpuCpuOk, $inputOk, $cfgOk, $clientOk) | Where-Object { $_ -eq $true })
    $doneCount = $checksDone.Count
    $BtnLolOptimizeAll.IsEnabled = $true

    if ($doneCount -eq 4) {
        Set-BadgeColor $BadgeLolOverall $TxtBadgeLolOverall "100% PRONTO P/ RANKED" "success"
        $TxtLolOverall.Text = "Instalação detectada em '$lolDir' (Região: $lolRegion). Todas as 4 camadas competitivas de CPU/GPU, Input 1:1, game.cfg e Cliente estão ativas!"
    } else {
        Set-BadgeColor $BadgeLolOverall $TxtBadgeLolOverall "$doneCount/4 OTIMIZADOS" "warning"
        $TxtLolOverall.Text = "Instalação detectada em '$lolDir' (Região: $lolRegion). Use '⚡ Otimizar Tudo p/ LoL' ou ajuste cada módulo abaixo para máxima fluidez nas lutas 5v5."
    }

    $global:DiagnosticState.LoL = @{
        Installed = $true
        Path = $lolDir
        Region = $lolRegion
        GameExe = $gameExe
        GameCfg = $gameCfg
        GameCfgBak = $gameCfgBak
        LcuPrefs = $lcuPrefs
        GpuCpuOk = $gpuCpuOk
        InputOk = $inputOk
        CfgOk = $cfgOk
        WindowModeLabel = $winModeLabel
        ClientOk = $clientOk
        CacheMB = $lolJunkMB
    }
}

# Reusable LoL Optimization Actions
function Invoke-LolGpuCpuOptimization {
    $lol = $global:DiagnosticState.LoL
    if (-not $lol -or -not $lol.Installed) { return }
    [Microsoft.Win32.Registry]::SetValue("HKEY_CURRENT_USER\Software\Microsoft\DirectX\UserGpuPreferences", $lol.GameExe, "GpuPreference=2;", [Microsoft.Win32.RegistryValueKind]::String)
    [Microsoft.Win32.Registry]::SetValue("HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\League of Legends.exe\PerfOptions", "CpuPriorityClass", 3, [Microsoft.Win32.RegistryValueKind]::DWord)
}

function Invoke-LolInputOptimization {
    $lol = $global:DiagnosticState.LoL
    if (-not $lol -or -not $lol.Installed) { return }
    [Microsoft.Win32.Registry]::SetValue("HKEY_CURRENT_USER\Software\Microsoft\Windows NT\CurrentVersion\AppCompatFlags\Layers", $lol.GameExe, "~ DISABLEDXMAXIMIZEDWINDOWEDMODE HIGHDPIAWARE", [Microsoft.Win32.RegistryValueKind]::String)
    [Microsoft.Win32.Registry]::SetValue("HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\GameDVR", "AppCaptureEnabled", 0, [Microsoft.Win32.RegistryValueKind]::DWord)
    [Microsoft.Win32.Registry]::SetValue("HKEY_CURRENT_USER\System\GameConfigStore", "GameDVR_Enabled", 0, [Microsoft.Win32.RegistryValueKind]::DWord)
    [Microsoft.Win32.Registry]::SetValue("HKEY_CURRENT_USER\System\GameConfigStore", "GameDVR_FSEBehaviorMode", 2, [Microsoft.Win32.RegistryValueKind]::DWord)
}

function Invoke-LolCfgPreset {
    $lol = $global:DiagnosticState.LoL
    if (-not $lol -or -not $lol.Installed) { return }
    if ((Test-Path $lol.GameCfg) -and (-not (Test-Path $lol.GameCfgBak))) {
        Copy-Item -Path $lol.GameCfg -Destination $lol.GameCfgBak -Force
    }
    $updates = @{
        "General" = @{
            "WindowMode" = "0"
            "WaitForVerticalSync" = "0"
            "HideEyeCandy" = "1"
            "ShowGodray" = "0"
            "PredictMovement" = "0"
            "EnableLightFx" = "0"
        }
        "Performance" = @{
            "ShadowQuality" = "0"
            "EffectsQuality" = "1"
            "EnvironmentQuality" = "1"
            "CharacterQuality" = "2"
            "EnableFXAA" = "0"
        }
    }
    Set-LolIniValues -filePath $lol.GameCfg -sectionUpdates $updates
}

function Invoke-LolClientMode([bool]$enableUltraLight) {
    $lol = $global:DiagnosticState.LoL
    if (-not $lol -or -not $lol.Installed -or -not (Test-Path $lol.LcuPrefs)) { return }
    $bakPath = "$($lol.LcuPrefs).gameready.bak"
    if (-not (Test-Path $bakPath)) {
        Copy-Item -Path $lol.LcuPrefs -Destination $bakPath -Force
    }

    $valStr = if ($enableUltraLight) { "true" } else { "false" }
    $raw = Get-Content $lol.LcuPrefs -Raw -Encoding UTF8

    if ($raw -match "closeLeagueClientDuringGame:\s*(true|false)") {
        $raw = [regex]::Replace($raw, "closeLeagueClientDuringGame:\s*(true|false)", "closeLeagueClientDuringGame: $valStr")
    } elseif ($raw -match "lol-user-experience:\r?\n\s+data:") {
        $raw = [regex]::Replace($raw, "(lol-user-experience:\r?\n\s+data:)", "`$1`r`n        closeLeagueClientDuringGame: $valStr")
    }

    if ($raw -match "potatoModeEnabled:\s*(true|false)") {
        $raw = [regex]::Replace($raw, "potatoModeEnabled:\s*(true|false)", "potatoModeEnabled: $valStr")
    } elseif ($raw -match "closeLeagueClientDuringGame:\s*(true|false)") {
        $raw = [regex]::Replace($raw, "(closeLeagueClientDuringGame:\s*(?:true|false))", "`$1`r`n        potatoModeEnabled: $valStr")
    }

    $utf8NoBom = New-Object System.Text.UTF8Encoding($false)
    [System.IO.File]::WriteAllText($lol.LcuPrefs, $raw, $utf8NoBom)
}

function Invoke-LolCacheCleanup {
    $lol = $global:DiagnosticState.LoL
    if (-not $lol -or -not $lol.Installed) { return 0 }
    $freedBytes = 0
    $targets = @(
        (Join-Path $lol.Path "Saved\webcache"),
        (Join-Path $lol.Path "Logs"),
        (Join-Path $lol.Path "Game\Logs"),
        (Join-Path $env:LOCALAPPDATA "Riot Games\League of Legends\Logs")
    )
    foreach ($t in $targets) {
        if (Test-Path $t) {
            Get-ChildItem -Path $t -Recurse -File -Force -ErrorAction SilentlyContinue | ForEach-Object {
                try {
                    $sz = $_.Length
                    Remove-Item $_.FullName -Force -ErrorAction Stop
                    $freedBytes += $sz
                } catch {}
            }
        }
    }
    $dbg = Join-Path $lol.Path "debug.log"
    if (Test-Path $dbg) {
        try {
            $sz = (Get-Item $dbg).Length
            Remove-Item $dbg -Force -ErrorAction Stop
            $freedBytes += $sz
        } catch {}
    }
    return [math]::Round(($freedBytes / 1MB), 1)
}

# ==============================================================================
# VALORANT & DEADLOCK COMPETITIVE OPTIMIZER ENGINE
# ==============================================================================

function Find-ValorantInstallation {
    $liveDir = $null

    # 1. Check RiotClientInstalls.json
    $riotJsonPath = "C:\ProgramData\Riot Games\RiotClientInstalls.json"
    if (Test-Path $riotJsonPath) {
        try {
            $rj = Get-Content $riotJsonPath -Raw -Encoding UTF8 | ConvertFrom-Json
            if ($rj.associated_client) {
                foreach ($prop in $rj.associated_client.PSObject.Properties) {
                    if ($prop.Name -match "VALORANT") {
                        $cand = $prop.Name.Replace("/", "\").TrimEnd("\")
                        $shipCand = Join-Path $cand "ShooterGame\Binaries\Win64\VALORANT-Win64-Shipping.exe"
                        if (Test-Path $shipCand) { $liveDir = $cand; break }
                    }
                }
            }
        } catch {}
    }

    # 2. Check Windows Uninstall Registry
    if (-not $liveDir) {
        foreach ($hive in @("HKCU:\Software\Microsoft\Windows\CurrentVersion\Uninstall\Riot Game valorant.live", "HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\Riot Game valorant.live")) {
            if (Test-Path $hive) {
                try {
                    $loc = (Get-ItemProperty $hive -ErrorAction SilentlyContinue).InstallLocation
                    if ($loc) {
                        $cand = $loc.Replace("/", "\").TrimEnd("\")
                        if (Test-Path (Join-Path $cand "ShooterGame\Binaries\Win64\VALORANT-Win64-Shipping.exe")) {
                            $liveDir = $cand
                            break
                        }
                    }
                } catch {}
            }
        }
    }

    # 3. Check standard drives
    if (-not $liveDir) {
        foreach ($drv in @("C:", "D:", "E:", "F:", "G:")) {
            $cand = "$drv\Riot Games\VALORANT\live"
            if (Test-Path (Join-Path $cand "ShooterGame\Binaries\Win64\VALORANT-Win64-Shipping.exe")) {
                $liveDir = $cand
                break
            }
        }
    }

    # Find GameUserSettings.ini across user profiles in %LOCALAPPDATA%\VALORANT\Saved\Config
    $savedRoot = Join-Path $env:LOCALAPPDATA "VALORANT\Saved"
    $cfgRoot = Join-Path $savedRoot "Config"
    [System.Collections.Generic.List[string]]$iniFiles = [System.Collections.Generic.List[string]]::new()
    if (Test-Path $cfgRoot) {
        $foundInis = @(Get-ChildItem -Path $cfgRoot -Recurse -Filter "GameUserSettings.ini" -File -ErrorAction SilentlyContinue | Where-Object { $_.FullName -notmatch "CrashReportClient" })
        foreach ($fi in $foundInis) {
            $null = $iniFiles.Add([string]$fi.FullName)
        }
    }

    if (-not $liveDir -and $iniFiles.Count -eq 0) {
        return @{ Installed = $false }
    }

    $shippingExe = if ($liveDir) { Join-Path $liveDir "ShooterGame\Binaries\Win64\VALORANT-Win64-Shipping.exe" } else { $null }
    return @{
        Installed = ($null -ne $liveDir)
        LiveDir = $liveDir
        ShippingExe = $shippingExe
        SavedRoot = $savedRoot
        ConfigRoot = $cfgRoot
        IniFiles = [string[]]@($iniFiles)
    }
}

function Test-ValorantProcessRunning {
    $valProc = Get-Process -Name "VALORANT","VALORANT-Win64-Shipping" -ErrorAction SilentlyContinue
    return ($null -ne $valProc)
}

function Update-ValorantOptimizerTab {
    $valInfo = Find-ValorantInstallation
    if (-not $valInfo.Installed) {
        $TxtValOverall.Text = "VALORANT não foi localizado neste PC (procurei em RiotClientInstalls.json e unidades C:–G:). Instale pelo Riot Client para liberar as otimizações automáticas do executável e do GameUserSettings.ini (o Teste 128-Tick já está disponível!)."
        Set-BadgeColor $BadgeValOverall $TxtBadgeValOverall "NÃO INSTALADO" "warning"
        $BtnValOptimizeAll.IsEnabled = $false
        $BtnValGpuCpu.IsEnabled = $false
        $BtnValInput.IsEnabled = $false
        $BtnValApplyIni.IsEnabled = $false
        $BtnValRestoreIni.IsEnabled = $false
        $BtnValFixVanguard.IsEnabled = $true
        $BtnValCleanCache.IsEnabled = $false
        $BtnValOpenConfig.IsEnabled = (Test-Path $valInfo.ConfigRoot)

        Set-BadgeColor $BadgeValGpuCpu $TxtBadgeValGpuCpu "AGUARDANDO JOGO" "default"
        Set-BadgeColor $BadgeValInput $TxtBadgeValInput "AGUARDANDO JOGO" "default"
        Set-BadgeColor $BadgeValIni $TxtBadgeValIni "AGUARDANDO JOGO" "default"
        Set-BadgeColor $BadgeValCache $TxtBadgeValCache "AGUARDANDO JOGO" "default"

        # Still check Vanguard / RiotClient background priority
        $vgcSvc = Get-Service -Name "vgc" -ErrorAction SilentlyContinue
        $rcLow = $false
        try {
            $rcVal = [Microsoft.Win32.Registry]::GetValue("HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\RiotClientUxRender.exe\PerfOptions", "CpuPriorityClass", $null)
            if ($null -ne $rcVal -and [int]$rcVal -eq 5) { $rcLow = $true }
        } catch {}
        if (($vgcSvc -and $vgcSvc.StartType -eq 'Automatic') -and $rcLow) {
            Set-BadgeColor $BadgeValVanguard $TxtBadgeValVanguard "VGC AUTO + CEF LEVE" "success"
        } else {
            Set-BadgeColor $BadgeValVanguard $TxtBadgeValVanguard "DISPONÍVEL" "warning"
        }

        $global:DiagnosticState.Valorant = @{ Installed = $false }
        return
    }

    $shipExe = $valInfo.ShippingExe

    # 1. GPU High Perf & CPU High Priority
    $hasGpuHigh = $false
    $hasCpuHigh = $false
    try {
        $gVal = [Microsoft.Win32.Registry]::GetValue("HKEY_CURRENT_USER\Software\Microsoft\DirectX\UserGpuPreferences", $shipExe, "")
        if ("$gVal" -match "GpuPreference=2") { $hasGpuHigh = $true }
    } catch {}
    try {
        $cVal = [Microsoft.Win32.Registry]::GetValue("HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\VALORANT-Win64-Shipping.exe\PerfOptions", "CpuPriorityClass", $null)
        if ($null -ne $cVal -and [int]$cVal -eq 3) { $hasCpuHigh = $true }
    } catch {}
    $gpuCpuOk = ($hasGpuHigh -and $hasCpuHigh)

    if ($gpuCpuOk) {
        Set-BadgeColor $BadgeValGpuCpu $TxtBadgeValGpuCpu "GPU MÁX + CPU ALTA" "success"
        $TxtDescValGpuCpu.Text = "Excelente! 'VALORANT-Win64-Shipping.exe' vinculado à GPU de Alto Desempenho e Prioridade Alta de CPU para sustentar FPS altos nas execs."
        $BtnValGpuCpu.IsEnabled = $false
        $BtnValGpuCpu.Content = "✅ Prioridade & GPU Ativas"
        $BtnValGpuCpu.Background = [Windows.Media.BrushConverter]::new().ConvertFromString("#334155")
    } else {
        Set-BadgeColor $BadgeValGpuCpu $TxtBadgeValGpuCpu "PRIORIDADE PADRÃO" "warning"
        $TxtDescValGpuCpu.Text = "O binário Shipping do Valorant opera em prioridade comum. Vincular GPU dedicada e CPU High Priority eleva os 1% Lows durante smokes e ultimates."
        $BtnValGpuCpu.IsEnabled = $true
        $BtnValGpuCpu.Content = "⚡ Vincular GPU Máxima & Prioridade Alta"
        $BtnValGpuCpu.Background = [Windows.Media.BrushConverter]::new().ConvertFromString("#10B981")
    }

    # 2. FSO Off, High-DPI & GameDVR Off
    $hasFsoOff = $false
    $hasDvrOff = $false
    try {
        $lVal = [Microsoft.Win32.Registry]::GetValue("HKEY_CURRENT_USER\Software\Microsoft\Windows NT\CurrentVersion\AppCompatFlags\Layers", $shipExe, "")
        if ("$lVal" -match "DISABLEDXMAXIMIZEDWINDOWEDMODE" -and "$lVal" -match "HIGHDPIAWARE") { $hasFsoOff = $true }
    } catch {}
    try {
        $dvrVal = [Microsoft.Win32.Registry]::GetValue("HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\GameDVR", "AppCaptureEnabled", $null)
        $gcsVal = [Microsoft.Win32.Registry]::GetValue("HKEY_CURRENT_USER\System\GameConfigStore", "GameDVR_Enabled", $null)
        if (($null -ne $dvrVal -and [int]$dvrVal -eq 0) -or ($null -ne $gcsVal -and [int]$gcsVal -eq 0)) { $hasDvrOff = $true }
    } catch {}
    $inputOk = ($hasFsoOff -and $hasDvrOff)

    if ($inputOk) {
        Set-BadgeColor $BadgeValInput $TxtBadgeValInput "MIRA PURA 1:1" "success"
        $TxtDescValInput.Text = "Excelente! FSO desativado no binário Shipping, High-DPI nativo ativo e Xbox GameDVR desligado para menor input lag possível nos flicks."
        $BtnValInput.IsEnabled = $false
        $BtnValInput.Content = "✅ Mira Pura & Sem FSO Ativos"
        $BtnValInput.Background = [Windows.Media.BrushConverter]::new().ConvertFromString("#334155")
    } else {
        Set-BadgeColor $BadgeValInput $TxtBadgeValInput "FSO / DVR ATIVOS" "warning"
        $TxtDescValInput.Text = "Otimizações de Tela Cheia (FSO) ou GameDVR estão interceptando quadros do Valorant. Desative para resposta imediata do mouse."
        $BtnValInput.IsEnabled = $true
        $BtnValInput.Content = "🎯 Eliminar Input Lag de Tela Cheia & DVR"
        $BtnValInput.Background = [Windows.Media.BrushConverter]::new().ConvertFromString("#10B981")
    }

    # 3. GameUserSettings.ini Radiant Preset
    $iniFiles = @($valInfo.IniFiles)
    $iniOk = $false
    $hasIniBackup = $false
    if ($iniFiles.Count -gt 0) {
        $allOptimized = $true
        foreach ($ini in $iniFiles) {
            if (Test-Path "$ini.gameready.bak") { $hasIniBackup = $true }
            $sh = Get-LolIniValue $ini "ScalabilityGroups" "sg.ShadowQuality"
            $pp = Get-LolIniValue $ini "ScalabilityGroups" "sg.PostProcessQuality"
            $vs = Get-LolIniValue $ini "/Script/ShooterGame.ShooterGameUserSettings" "bUseVSync"
            if ($sh -ne "0" -or $pp -ne "0" -or ($vs -and $vs -ine "False")) {
                $allOptimized = $false
            }
        }
        $iniOk = $allOptimized
        $BtnValApplyIni.IsEnabled = $true
        $BtnValRestoreIni.IsEnabled = $hasIniBackup
        if ($iniOk) {
            Set-BadgeColor $BadgeValIni $TxtBadgeValIni "PRESET RADIANTE ($($iniFiles.Count))" "success"
            $TxtDescValIni.Text = "Configurado em $($iniFiles.Count) perfil(is): ScalabilityGroups Competitivos (0), V-Sync Off, Resolução 100% e Tela Cheia Exclusiva!"
            $BtnValApplyIni.Content = "✅ Preset Radiante Ativo"
            $BtnValApplyIni.Background = [Windows.Media.BrushConverter]::new().ConvertFromString("#334155")
        } else {
            Set-BadgeColor $BadgeValIni $TxtBadgeValIni "$($iniFiles.Count) PERFIL(IS) PADRÃO" "warning"
            $TxtDescValIni.Text = "Detectado(s) $($iniFiles.Count) perfil(is) GameUserSettings.ini com efeitos/sombras extras. Aplique o Preset Radiante para máximo FPS (sensibilidade intocada)."
            $BtnValApplyIni.Content = "🎯 Aplicar Preset Radiante"
            $BtnValApplyIni.Background = [Windows.Media.BrushConverter]::new().ConvertFromString("#E11D48")
        }
    } else {
        Set-BadgeColor $BadgeValIni $TxtBadgeValIni "ABRIR JOGO 1x" "default"
        $TxtDescValIni.Text = "Nenhum GameUserSettings.ini gerado ainda em %LOCALAPPDATA%\VALORANT. Abra o Valorant uma vez para o jogo criar a pasta do seu perfil Riot."
        $BtnValApplyIni.IsEnabled = $false
        $BtnValRestoreIni.IsEnabled = $false
    }

    # 4. Vanguard VGC & RiotClientUxRender Background Priority
    $vgcSvc = Get-Service -Name "vgc" -ErrorAction SilentlyContinue
    $vgcAuto = ($null -ne $vgcSvc -and $vgcSvc.StartType -eq 'Automatic')
    $rcTamed = $false
    try {
        $rcVal = [Microsoft.Win32.Registry]::GetValue("HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\RiotClientUxRender.exe\PerfOptions", "CpuPriorityClass", $null)
        if ($null -ne $rcVal -and [int]$rcVal -eq 5) { $rcTamed = $true }
    } catch {}
    $vanguardOk = ($vgcAuto -and $rcTamed)

    if ($vanguardOk) {
        Set-BadgeColor $BadgeValVanguard $TxtBadgeValVanguard "VGC AUTO + CEF LEVE" "success"
        $TxtDescValVanguard.Text = "Excelente! Serviço Vanguard (vgc) em inicialização automática e renderizador CEF do Riot Client limitado à prioridade Abaixo do Normal."
        $BtnValFixVanguard.IsEnabled = $false
        $BtnValFixVanguard.Content = "✅ VGC & Riot Client Estabilizados"
        $BtnValFixVanguard.Background = [Windows.Media.BrushConverter]::new().ConvertFromString("#334155")
    } else {
        Set-BadgeColor $BadgeValVanguard $TxtBadgeValVanguard "AJUSTE RECOMENDADO" "warning"
        $TxtDescValVanguard.Text = "Garante o serviço 'vgc' em Automático (prevenindo desconexões VAN 1067) e reduz o uso de CPU do RiotClientUxRender em segundo plano."
        $BtnValFixVanguard.IsEnabled = $true
        $BtnValFixVanguard.Content = "🛡️ Estabilizar VGC & Riot Client em Fundo"
        $BtnValFixVanguard.Background = [Windows.Media.BrushConverter]::new().ConvertFromString("#4F46E5")
    }

    # 5. Logs, Crashes & WebCache size
    $valJunkBytes = 0
    foreach ($sub in @("Logs", "Crashes", "webcache")) {
        $p = Join-Path $valInfo.SavedRoot $sub
        if (Test-Path $p) {
            $sum = (Get-ChildItem -Path $p -Recurse -File -Force -ErrorAction SilentlyContinue | Measure-Object -Property Length -Sum).Sum
            if ($sum) { $valJunkBytes += $sum }
        }
    }
    $valJunkMB = [math]::Round(($valJunkBytes / 1MB), 1)
    if ($valJunkMB -ge 150) {
        Set-BadgeColor $BadgeValCache $TxtBadgeValCache "$valJunkMB MB ACUMULADOS" "warning"
        $TxtDescValCache.Text = "Encontrados $valJunkMB MB em CrashDumps, logs e webcache do Valorant. Limpar libera espaço e evita leituras desnecessárias."
    } else {
        Set-BadgeColor $BadgeValCache $TxtBadgeValCache "LIMPO ($valJunkMB MB)" "success"
        $TxtDescValCache.Text = "Pastas Saved\Logs, Crashes e webcache do Valorant estão limpas ($valJunkMB MB)."
    }
    $BtnValCleanCache.IsEnabled = $true
    $BtnValOpenConfig.IsEnabled = $true
    $BtnValOptimizeAll.IsEnabled = $true

    $checksDone = @(@($gpuCpuOk, $inputOk, ($iniOk -or $iniFiles.Count -eq 0), $vanguardOk) | Where-Object { $_ -eq $true }).Count
    if ($checksDone -eq 4) {
        Set-BadgeColor $BadgeValOverall $TxtBadgeValOverall "100% PRONTO P/ RADIANTE" "success"
        $TxtValOverall.Text = "VALORANT detectado em '$($valInfo.LiveDir)'. Todas as 4 camadas competitivas (CPU/GPU, Mira 1:1 sem FSO, GameUserSettings e VGC) estão otimizadas!"
    } else {
        Set-BadgeColor $BadgeValOverall $TxtBadgeValOverall "$checksDone/4 OTIMIZADOS" "warning"
        $TxtValOverall.Text = "VALORANT detectado em '$($valInfo.LiveDir)'. Clique em '⚡ Otimizar Tudo p/ Valorant' para aplicar todas as camadas competitivas de uma vez."
    }

    $global:DiagnosticState.Valorant = @{
        Installed = $true
        LiveDir = $valInfo.LiveDir
        ShippingExe = $shipExe
        SavedRoot = $valInfo.SavedRoot
        ConfigRoot = $valInfo.ConfigRoot
        IniFiles = $iniFiles
        GpuCpuOk = $gpuCpuOk
        InputOk = $inputOk
        IniOk = $iniOk
        VanguardOk = $vanguardOk
        CacheMB = $valJunkMB
    }
}

function Invoke-ValorantGpuCpuOptimization {
    $val = $global:DiagnosticState.Valorant
    if (-not $val -or -not $val.Installed) { return }
    [Microsoft.Win32.Registry]::SetValue("HKEY_CURRENT_USER\Software\Microsoft\DirectX\UserGpuPreferences", $val.ShippingExe, "GpuPreference=2;", [Microsoft.Win32.RegistryValueKind]::String)
    [Microsoft.Win32.Registry]::SetValue("HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\VALORANT-Win64-Shipping.exe\PerfOptions", "CpuPriorityClass", 3, [Microsoft.Win32.RegistryValueKind]::DWord)
}

function Invoke-ValorantInputOptimization {
    $val = $global:DiagnosticState.Valorant
    if (-not $val -or -not $val.Installed) { return }
    [Microsoft.Win32.Registry]::SetValue("HKEY_CURRENT_USER\Software\Microsoft\Windows NT\CurrentVersion\AppCompatFlags\Layers", $val.ShippingExe, "~ DISABLEDXMAXIMIZEDWINDOWEDMODE HIGHDPIAWARE", [Microsoft.Win32.RegistryValueKind]::String)
    [Microsoft.Win32.Registry]::SetValue("HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\GameDVR", "AppCaptureEnabled", 0, [Microsoft.Win32.RegistryValueKind]::DWord)
    [Microsoft.Win32.Registry]::SetValue("HKEY_CURRENT_USER\System\GameConfigStore", "GameDVR_Enabled", 0, [Microsoft.Win32.RegistryValueKind]::DWord)
    [Microsoft.Win32.Registry]::SetValue("HKEY_CURRENT_USER\System\GameConfigStore", "GameDVR_FSEBehaviorMode", 2, [Microsoft.Win32.RegistryValueKind]::DWord)
}

function Invoke-ValorantIniPreset {
    $val = $global:DiagnosticState.Valorant
    if (-not $val -or -not $val.Installed -or @($val.IniFiles).Count -eq 0) { return 0 }
    $updates = @{
        "ScalabilityGroups" = @{
            "sg.ResolutionQuality" = "100.000000"
            "sg.ViewDistanceQuality" = "0"
            "sg.AntiAliasingQuality" = "0"
            "sg.ShadowQuality" = "0"
            "sg.PostProcessQuality" = "0"
            "sg.TextureQuality" = "0"
            "sg.EffectsQuality" = "0"
            "sg.FoliageQuality" = "0"
            "sg.ShadingQuality" = "0"
        }
        "/Script/ShooterGame.ShooterGameUserSettings" = @{
            "bUseVSync" = "False"
            "bUseDynamicResolution" = "False"
            "FullscreenMode" = "0"
            "PreferredFullscreenMode" = "0"
        }
    }
    $count = 0
    foreach ($ini in @($val.IniFiles)) {
        if (Test-Path -LiteralPath $ini) {
            # Ensure not Read-Only
            $item = Get-Item -LiteralPath $ini -Force -ErrorAction SilentlyContinue
            if ($item -and $item.IsReadOnly) { $item.IsReadOnly = $false }
            $bak = "$ini.gameready.bak"
            if (-not (Test-Path -LiteralPath $bak)) {
                Copy-Item -LiteralPath $ini -Destination $bak -Force
            }
            Set-LolIniValues -filePath $ini -sectionUpdates $updates
            $count++
        }
    }
    return $count
}

function Invoke-ValorantVanguardAndClientOptimization {
    $vgcSvc = Get-Service -Name "vgc" -ErrorAction SilentlyContinue
    if ($vgcSvc) {
        Set-Service -Name "vgc" -StartupType Automatic -ErrorAction SilentlyContinue
    }
    # Set RiotClientUxRender.exe to Below Normal (5) so CEF browser never steals CPU slices during Valorant/LoL matches
    [Microsoft.Win32.Registry]::SetValue("HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\RiotClientUxRender.exe\PerfOptions", "CpuPriorityClass", 5, [Microsoft.Win32.RegistryValueKind]::DWord)
}

function Invoke-ValorantCacheCleanup {
    $val = $global:DiagnosticState.Valorant
    if (-not $val -or -not $val.SavedRoot) { return 0 }
    $freedBytes = 0
    foreach ($sub in @("Logs", "Crashes", "webcache")) {
        $p = Join-Path $val.SavedRoot $sub
        if (Test-Path $p) {
            Get-ChildItem -Path $p -Recurse -File -Force -ErrorAction SilentlyContinue | ForEach-Object {
                try {
                    $sz = $_.Length
                    Remove-Item $_.FullName -Force -ErrorAction Stop
                    $freedBytes += $sz
                } catch {}
            }
        }
    }
    return [math]::Round(($freedBytes / 1MB), 1)
}

# ==============================================================================
# DEADLOCK (VALVE SOURCE 2 - APPID 1422450) OPTIMIZATION FUNCTIONS
# ==============================================================================

function Find-DeadlockInstallation {
    $steamRoot = $null
    try {
        $sReg = Get-ItemProperty "HKCU:\Software\Valve\Steam" -ErrorAction SilentlyContinue
        if ($sReg -and $sReg.SteamPath) {
            $candSteam = $sReg.SteamPath.Replace("/", "\").TrimEnd("\")
            if (Test-Path $candSteam) { $steamRoot = $candSteam }
        }
    } catch {}

    if (-not $steamRoot) {
        foreach ($cand in @("C:\Program Files (x86)\Steam", "C:\Program Files\Steam", "D:\Steam")) {
            if (Test-Path $cand) { $steamRoot = $cand; break }
        }
    }

    [System.Collections.Generic.List[string]]$libPaths = [System.Collections.Generic.List[string]]::new()
    if ($steamRoot) {
        $null = $libPaths.Add([string]$steamRoot)
        $vdfPath = Join-Path $steamRoot "steamapps\libraryfolders.vdf"
        if (Test-Path $vdfPath) {
            try {
                foreach ($ln in (Get-Content $vdfPath -Encoding UTF8 -ErrorAction SilentlyContinue)) {
                    if ($ln -match '"path"\s+"([^"]+)"') {
                        $parsedLib = $matches[1].Replace("\\", "\").TrimEnd("\")
                        if ((Test-Path $parsedLib) -and (-not $libPaths.Contains($parsedLib))) {
                            $null = $libPaths.Add([string]$parsedLib)
                        }
                    }
                }
            } catch {}
        }
    }

    foreach ($drv in @("C:", "D:", "E:", "F:", "G:")) {
        foreach ($extra in @("$drv\SteamLibrary", "$drv\Program Files (x86)\Steam")) {
            if ((Test-Path $extra) -and (-not $libPaths.Contains($extra))) {
                $null = $libPaths.Add([string]$extra)
            }
        }
    }

    $dlRoot = $null
    $matchedLib = $null
    foreach ($lib in $libPaths) {
        $candDl = Join-Path $lib "steamapps\common\Deadlock"
        if (Test-Path (Join-Path $candDl "game\bin\win64")) {
            $dlRoot = $candDl
            $matchedLib = $lib
            break
        }
    }

    if (-not $dlRoot) {
        return @{ Installed = $false; SteamRoot = $steamRoot }
    }

    $binDir = Join-Path $dlRoot "game\bin\win64"
    $gameExe = Join-Path $binDir "deadlock.exe"
    if (-not (Test-Path $gameExe)) {
        $altExe = Join-Path $binDir "project8.exe"
        if (Test-Path $altExe) { $gameExe = $altExe }
    }
    $exeName = [System.IO.Path]::GetFileName($gameExe)
    $cfgDir = Join-Path $dlRoot "game\citadel\cfg"
    $autoexecPath = Join-Path $cfgDir "autoexec.cfg"
    $shaderCacheDir = if ($matchedLib) { Join-Path $matchedLib "steamapps\shadercache\1422450" } else { $null }

    # Locate Steam userdata\*\1422450\local\cfg\video.txt files
    [System.Collections.Generic.List[string]]$videoFiles = [System.Collections.Generic.List[string]]::new()
    if ($steamRoot) {
        $udRoot = Join-Path $steamRoot "userdata"
        if (Test-Path $udRoot) {
            $udFolders = @(Get-ChildItem -Path $udRoot -Directory -ErrorAction SilentlyContinue | Where-Object { $_.Name -ne "0" })
            foreach ($udf in $udFolders) {
                $vidCand = Join-Path $udf.FullName "1422450\local\cfg\video.txt"
                if (Test-Path $vidCand) {
                    $null = $videoFiles.Add([string]$vidCand)
                }
            }
        }
    }

    return @{
        Installed = $true
        SteamRoot = $steamRoot
        DeadlockRoot = $dlRoot
        BinDir = $binDir
        GameExe = $gameExe
        ExeName = $exeName
        CfgDir = $cfgDir
        AutoexecPath = $autoexecPath
        AutoexecBak = "$autoexecPath.gameready.bak"
        VideoFiles = [string[]]@($videoFiles)
        ShaderCacheDir = $shaderCacheDir
    }
}

function Test-DeadlockProcessRunning {
    $dlProc = Get-Process -Name "deadlock","project8" -ErrorAction SilentlyContinue
    return ($null -ne $dlProc)
}

function Get-Source2VideoValue($filePath, $keyName) {
    if (-not (Test-Path -LiteralPath $filePath)) { return $null }
    foreach ($ln in @([System.IO.File]::ReadAllLines($filePath))) {
        if ($ln -match "^\s*`"$([regex]::Escape($keyName))`"\s+`"([^`"]*)`"") {
            return $matches[1]
        }
    }
    return $null
}

function Set-Source2VideoValues($filePath, [hashtable]$kvUpdates) {
    if (-not (Test-Path -LiteralPath $filePath)) { return }
    [System.Collections.Generic.List[string]]$lines = [System.Collections.Generic.List[string]]::new()
    foreach ($ln in @([System.IO.File]::ReadAllLines($filePath))) {
        $null = $lines.Add([string]$ln)
    }

    $closeBraceIdx = -1
    for ($i = $lines.Count - 1; $i -ge 0; $i--) {
        if ($lines[$i].Trim() -eq "}") {
            $closeBraceIdx = $i
            break
        }
    }

    foreach ($k in $kvUpdates.Keys) {
        $val = $kvUpdates[$k]
        $found = $false
        for ($j = 0; $j -lt $lines.Count; $j++) {
            if ($lines[$j] -match "^(\s*`"$([regex]::Escape($k))`"\s+)`"[^`"]*`"") {
                $lines[$j] = "$($matches[1])`"$val`""
                $found = $true
                break
            }
        }
        if (-not $found -and $closeBraceIdx -ge 0) {
            $lines.Insert($closeBraceIdx, "`t`"$k`"`t`t`"$val`"")
            $closeBraceIdx++
        }
    }

    $utf8NoBom = New-Object System.Text.UTF8Encoding($false)
    [System.IO.File]::WriteAllLines($filePath, [string[]]@($lines), $utf8NoBom)
}

function Update-DeadlockOptimizerTab {
    $dl = Find-DeadlockInstallation
    $cpuCores = if ($global:DiagnosticState.Cpu -and $global:DiagnosticState.Cpu.Cores) { [int]$global:DiagnosticState.Cpu.Cores } else { 6 }
    $recThreads = [math]::Max(4, $cpuCores)
    $launchOpts = "-novid +exec autoexec.cfg -threads $recThreads"

    if (-not $dl.Installed) {
        $TxtDlOverall.Text = "Deadlock não foi encontrado nas bibliotecas da Steam neste PC. Instale pela Steam para liberar as otimizações automáticas do Source 2 (você já pode copiar as opções de inicialização abaixo)."
        Set-BadgeColor $BadgeDlOverall $TxtBadgeDlOverall "NÃO INSTALADO" "warning"
        $BtnDlOptimizeAll.IsEnabled = $false
        $BtnDlGpuCpu.IsEnabled = $false
        $BtnDlInput.IsEnabled = $false
        $BtnDlApplyAutoexec.IsEnabled = $false
        $BtnDlRestoreAutoexec.IsEnabled = $false
        $BtnDlApplyVideo.IsEnabled = $false
        $BtnDlRestoreVideo.IsEnabled = $false
        $BtnDlCleanCache.IsEnabled = $false
        $BtnDlOpenFolder.IsEnabled = $false

        Set-BadgeColor $BadgeDlGpuCpu $TxtBadgeDlGpuCpu "AGUARDANDO JOGO" "default"
        Set-BadgeColor $BadgeDlInput $TxtBadgeDlInput "AGUARDANDO JOGO" "default"
        Set-BadgeColor $BadgeDlAutoexec $TxtBadgeDlAutoexec "AGUARDANDO JOGO" "default"
        Set-BadgeColor $BadgeDlVideo $TxtBadgeDlVideo "AGUARDANDO JOGO" "default"
        Set-BadgeColor $BadgeDlCache $TxtBadgeDlCache "AGUARDANDO JOGO" "default"
        Set-BadgeColor $BadgeDlLaunch $TxtBadgeDlLaunch "$recThreads CORES" "success"
        $TxtDescDlLaunch.Text = "Parâmetros calibrados p/ sua CPU ($cpuCores núcleos): '$launchOpts'."

        $global:DiagnosticState.Deadlock = @{ Installed = $false; LaunchOptions = $launchOpts }
        return
    }

    # 1. GPU High Perf & CPU High Priority
    $hasGpuHigh = $false
    $hasCpuHigh = $false
    try {
        $gVal = [Microsoft.Win32.Registry]::GetValue("HKEY_CURRENT_USER\Software\Microsoft\DirectX\UserGpuPreferences", $dl.GameExe, "")
        if ("$gVal" -match "GpuPreference=2") { $hasGpuHigh = $true }
    } catch {}
    try {
        $cVal = [Microsoft.Win32.Registry]::GetValue("HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\$($dl.ExeName)\PerfOptions", "CpuPriorityClass", $null)
        if ($null -ne $cVal -and [int]$cVal -eq 3) { $hasCpuHigh = $true }
    } catch {}
    $gpuCpuOk = ($hasGpuHigh -and $hasCpuHigh)

    if ($gpuCpuOk) {
        Set-BadgeColor $BadgeDlGpuCpu $TxtBadgeDlGpuCpu "GPU MÁX + CPU ALTA" "success"
        $TxtDescDlGpuCpu.Text = "Excelente! '$($dl.ExeName)' vinculado à GPU de Alto Desempenho e Prioridade Alta de CPU para sustentar FPS nas lutas 6v6 no Patrono."
        $BtnDlGpuCpu.IsEnabled = $false
        $BtnDlGpuCpu.Content = "✅ Prioridade & GPU Ativas"
        $BtnDlGpuCpu.Background = [Windows.Media.BrushConverter]::new().ConvertFromString("#334155")
    } else {
        Set-BadgeColor $BadgeDlGpuCpu $TxtBadgeDlGpuCpu "PRIORIDADE PADRÃO" "warning"
        $TxtDescDlGpuCpu.Text = "O binário '$($dl.ExeName)' ainda opera em prioridade comum. Vincular GPU dedicada e CPU High Priority reduz quedas bruscas no late-game 6v6."
        $BtnDlGpuCpu.IsEnabled = $true
        $BtnDlGpuCpu.Content = "⚡ Vincular GPU Máxima & Prioridade Alta"
        $BtnDlGpuCpu.Background = [Windows.Media.BrushConverter]::new().ConvertFromString("#10B981")
    }

    # 2. FSO Off, High-DPI 1:1 & GameDVR Off
    $hasFsoOff = $false
    $hasDvrOff = $false
    try {
        $lVal = [Microsoft.Win32.Registry]::GetValue("HKEY_CURRENT_USER\Software\Microsoft\Windows NT\CurrentVersion\AppCompatFlags\Layers", $dl.GameExe, "")
        if ("$lVal" -match "DISABLEDXMAXIMIZEDWINDOWEDMODE" -and "$lVal" -match "HIGHDPIAWARE") { $hasFsoOff = $true }
    } catch {}
    try {
        $dvrVal = [Microsoft.Win32.Registry]::GetValue("HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\GameDVR", "AppCaptureEnabled", $null)
        $gcsVal = [Microsoft.Win32.Registry]::GetValue("HKEY_CURRENT_USER\System\GameConfigStore", "GameDVR_Enabled", $null)
        if (($null -ne $dvrVal -and [int]$dvrVal -eq 0) -or ($null -ne $gcsVal -and [int]$gcsVal -eq 0)) { $hasDvrOff = $true }
    } catch {}
    $inputOk = ($hasFsoOff -and $hasDvrOff)

    if ($inputOk) {
        Set-BadgeColor $BadgeDlInput $TxtBadgeDlInput "ZERO INPUT LAG" "success"
        $TxtDescDlInput.Text = "Excelente! FSO desativado em '$($dl.ExeName)', escala High-DPI 1:1 ativa e GameDVR desligado para tracking fluido de almas e dash-jumps."
        $BtnDlInput.IsEnabled = $false
        $BtnDlInput.Content = "✅ Latência Source 2 Otimizada"
        $BtnDlInput.Background = [Windows.Media.BrushConverter]::new().ConvertFromString("#334155")
    } else {
        Set-BadgeColor $BadgeDlInput $TxtBadgeDlInput "FSO / DVR ATIVOS" "warning"
        $TxtDescDlInput.Text = "Otimizações de Tela Cheia (FSO) ou GameDVR estão ativos sobre o Deadlock. Desative para resposta imediata de mira no tracking aéreo."
        $BtnDlInput.IsEnabled = $true
        $BtnDlInput.Content = "🎯 Eliminar Input Lag no Deadlock"
        $BtnDlInput.Background = [Windows.Media.BrushConverter]::new().ConvertFromString("#10B981")
    }

    # 3. Competitive autoexec.cfg check
    $autoexecOk = $false
    $hasAutoBak = (Test-Path -LiteralPath $dl.AutoexecBak)
    if (Test-Path -LiteralPath $dl.AutoexecPath) {
        $aeRaw = Get-Content -LiteralPath $dl.AutoexecPath -Raw -Encoding UTF8 -ErrorAction SilentlyContinue
        if ($aeRaw -and ($aeRaw -match "GameReady PC Doctor" -or ($aeRaw -match "fps_max" -and $aeRaw -match "engine_low_latency_sleep_after_client_tick"))) {
            $autoexecOk = $true
        }
    }
    $BtnDlApplyAutoexec.IsEnabled = $true
    $BtnDlRestoreAutoexec.IsEnabled = $hasAutoBak

    if ($autoexecOk) {
        Set-BadgeColor $BadgeDlAutoexec $TxtBadgeDlAutoexec "AUTOEXEC ATIVO" "success"
        $TxtDescDlAutoexec.Text = "Arquivo 'citadel\cfg\autoexec.cfg' ativo com fps_max 0, low_latency_sleep, rate 786432 e cl_interp_ratio 1 (100% compatível com VAC)."
        $BtnDlApplyAutoexec.Content = "✅ autoexec.cfg Ativo"
        $BtnDlApplyAutoexec.Background = [Windows.Media.BrushConverter]::new().ConvertFromString("#334155")
    } else {
        $szInfo = if (Test-Path -LiteralPath $dl.AutoexecPath) { "vazio/padrão" } else { "ausente" }
        Set-BadgeColor $BadgeDlAutoexec $TxtBadgeDlAutoexec "AUTOEXEC $($szInfo.ToUpper())" "warning"
        $TxtDescDlAutoexec.Text = "Seu 'autoexec.cfg' está $szInfo. Gere o perfil competitivo Source 2 para destravar quadros, estabilizar frametime e otimizar pacotes de rede."
        $BtnDlApplyAutoexec.Content = "🔮 Gerar autoexec.cfg Pro"
        $BtnDlApplyAutoexec.Background = [Windows.Media.BrushConverter]::new().ConvertFromString("#D97706")
    }

    # 4. Source 2 video.txt check
    $vidFiles = @($dl.VideoFiles)
    $videoOk = $false
    $hasVidBak = $false
    if ($vidFiles.Count -gt 0) {
        $allVidOk = $true
        foreach ($vf in $vidFiles) {
            if (Test-Path -LiteralPath "$vf.gameready.bak") { $hasVidBak = $true }
            $mb = Get-Source2VideoValue $vf "setting.r_citadel_motion_blur"
            $vs = Get-Source2VideoValue $vf "setting.mat_vsync"
            $sh = Get-Source2VideoValue $vf "setting.r_citadel_shadow_quality"
            $ll = Get-Source2VideoValue $vf "setting.r_low_latency"
            if ($mb -ne "0" -or $vs -ne "0" -or $sh -ne "0" -or $ll -ne "1") {
                $allVidOk = $false
            }
        }
        $videoOk = $allVidOk
        $BtnDlApplyVideo.IsEnabled = $true
        $BtnDlRestoreVideo.IsEnabled = $hasVidBak

        if ($videoOk) {
            Set-BadgeColor $BadgeDlVideo $TxtBadgeDlVideo "PRESET COMPETITIVO" "success"
            $TxtDescDlVideo.Text = "Excelente! Motion Blur desligado, V-Sync Off, Sombras/Fog/Bloom/SSAO otimizados e Low Latency (Reflex) ativo em $($vidFiles.Count) conta(s) Steam."
            $BtnDlApplyVideo.Content = "✅ video.txt Otimizado"
            $BtnDlApplyVideo.Background = [Windows.Media.BrushConverter]::new().ConvertFromString("#334155")
        } else {
            Set-BadgeColor $BadgeDlVideo $TxtBadgeDlVideo "MOTION BLUR / EFEITOS" "warning"
            $TxtDescDlVideo.Text = "Seu 'video.txt' ainda possui Motion Blur ou efeitos pesados ativos. Otimize para ganhar nitidez imediata nos duelos e +15% a +25% de FPS."
            $BtnDlApplyVideo.Content = "🎬 Otimizar video.txt"
            $BtnDlApplyVideo.Background = [Windows.Media.BrushConverter]::new().ConvertFromString("#4F46E5")
        }
    } else {
        Set-BadgeColor $BadgeDlVideo $TxtBadgeDlVideo "ABRIR JOGO 1x" "default"
        $TxtDescDlVideo.Text = "Nenhum 'video.txt' localizado em Steam\userdata\*\1422450. Inicie o Deadlock uma vez para gerar o arquivo da sua conta."
        $BtnDlApplyVideo.IsEnabled = $false
        $BtnDlRestoreVideo.IsEnabled = $false
    }

    # 5. ShaderCache 1422450 & .mdmp crash dumps
    $dlJunkBytes = 0
    if ($dl.ShaderCacheDir -and (Test-Path $dl.ShaderCacheDir)) {
        $sumSc = (Get-ChildItem -Path $dl.ShaderCacheDir -Recurse -File -Force -ErrorAction SilentlyContinue | Measure-Object -Property Length -Sum).Sum
        if ($sumSc) { $dlJunkBytes += $sumSc }
    }
    if (Test-Path $dl.BinDir) {
        $sumMdmp = (Get-ChildItem -Path $dl.BinDir -Filter "*.mdmp" -File -Force -ErrorAction SilentlyContinue | Measure-Object -Property Length -Sum).Sum
        if ($sumMdmp) { $dlJunkBytes += $sumMdmp }
    }
    $dlJunkMB = [math]::Round(($dlJunkBytes / 1MB), 1)
    if ($dlJunkMB -ge 200) {
        Set-BadgeColor $BadgeDlCache $TxtBadgeDlCache "$dlJunkMB MB ACUMULADOS" "warning"
        $TxtDescDlCache.Text = "Encontrados $dlJunkMB MB em ShaderCache 1422450 e dumps (.mdmp). Limpar elimina engasgos de shaders antigos após atualizações."
    } else {
        Set-BadgeColor $BadgeDlCache $TxtBadgeDlCache "ENXUTO ($dlJunkMB MB)" "success"
        $TxtDescDlCache.Text = "ShaderCache do AppID 1422450 e pasta bin\win64 sem acúmulo excessivo ($dlJunkMB MB)."
    }
    $BtnDlCleanCache.IsEnabled = $true
    $BtnDlOpenFolder.IsEnabled = $true

    # 6. Tailored Steam Launch Options
    Set-BadgeColor $BadgeDlLaunch $TxtBadgeDlLaunch "$recThreads THREADS" "success"
    $TxtDescDlLaunch.Text = "Calibrado para sua CPU ($cpuCores núcleos): '$launchOpts'. Clique para copiar e colar nas Propriedades do Deadlock na Steam."
    $BtnDlCopyLaunch.IsEnabled = $true
    $BtnDlOptimizeAll.IsEnabled = $true

    # Overall Banner
    $doneDl = @(@($gpuCpuOk, $inputOk, $autoexecOk, ($videoOk -or $vidFiles.Count -eq 0)) | Where-Object { $_ -eq $true }).Count
    if ($doneDl -eq 4) {
        Set-BadgeColor $BadgeDlOverall $TxtBadgeDlOverall "100% OTIMIZADO SOURCE 2" "success"
        $TxtDlOverall.Text = "Deadlock detectado em '$($dl.DeadlockRoot)'. Todas as 4 camadas competitivas (CPU/GPU, Sem FSO, autoexec.cfg e video.txt) estão ativas!"
    } else {
        Set-BadgeColor $BadgeDlOverall $TxtBadgeDlOverall "$doneDl/4 OTIMIZADOS" "warning"
        $TxtDlOverall.Text = "Deadlock detectado em '$($dl.DeadlockRoot)'. Use '⚡ Otimizar Tudo p/ Deadlock' para aplicar todas as camadas competitivas Source 2."
    }

    $global:DiagnosticState.Deadlock = @{
        Installed = $true
        DeadlockRoot = $dl.DeadlockRoot
        BinDir = $dl.BinDir
        GameExe = $dl.GameExe
        ExeName = $dl.ExeName
        CfgDir = $dl.CfgDir
        AutoexecPath = $dl.AutoexecPath
        AutoexecBak = $dl.AutoexecBak
        VideoFiles = $vidFiles
        ShaderCacheDir = $dl.ShaderCacheDir
        GpuCpuOk = $gpuCpuOk
        InputOk = $inputOk
        AutoexecOk = $autoexecOk
        VideoOk = $videoOk
        CacheMB = $dlJunkMB
        LaunchOptions = $launchOpts
    }
}

function Invoke-DeadlockGpuCpuOptimization {
    $dl = $global:DiagnosticState.Deadlock
    if (-not $dl -or -not $dl.Installed) { return }
    [Microsoft.Win32.Registry]::SetValue("HKEY_CURRENT_USER\Software\Microsoft\DirectX\UserGpuPreferences", $dl.GameExe, "GpuPreference=2;", [Microsoft.Win32.RegistryValueKind]::String)
    [Microsoft.Win32.Registry]::SetValue("HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\$($dl.ExeName)\PerfOptions", "CpuPriorityClass", 3, [Microsoft.Win32.RegistryValueKind]::DWord)
}

function Invoke-DeadlockInputOptimization {
    $dl = $global:DiagnosticState.Deadlock
    if (-not $dl -or -not $dl.Installed) { return }
    [Microsoft.Win32.Registry]::SetValue("HKEY_CURRENT_USER\Software\Microsoft\Windows NT\CurrentVersion\AppCompatFlags\Layers", $dl.GameExe, "~ DISABLEDXMAXIMIZEDWINDOWEDMODE HIGHDPIAWARE", [Microsoft.Win32.RegistryValueKind]::String)
    [Microsoft.Win32.Registry]::SetValue("HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\GameDVR", "AppCaptureEnabled", 0, [Microsoft.Win32.RegistryValueKind]::DWord)
    [Microsoft.Win32.Registry]::SetValue("HKEY_CURRENT_USER\System\GameConfigStore", "GameDVR_Enabled", 0, [Microsoft.Win32.RegistryValueKind]::DWord)
    [Microsoft.Win32.Registry]::SetValue("HKEY_CURRENT_USER\System\GameConfigStore", "GameDVR_FSEBehaviorMode", 2, [Microsoft.Win32.RegistryValueKind]::DWord)
}

function Invoke-DeadlockAutoexecPreset {
    $dl = $global:DiagnosticState.Deadlock
    if (-not $dl -or -not $dl.Installed) { return }
    if (-not (Test-Path -LiteralPath $dl.CfgDir)) {
        New-Item -Path $dl.CfgDir -ItemType Directory -Force | Out-Null
    }
    if ((Test-Path -LiteralPath $dl.AutoexecPath) -and (-not (Test-Path -LiteralPath $dl.AutoexecBak))) {
        Copy-Item -LiteralPath $dl.AutoexecPath -Destination $dl.AutoexecBak -Force
    }

    $aeContent = @"
// =====================================================================
// GameReady PC Doctor - Competitive Source 2 Profile for Deadlock
// 100% Safe Official Engine Convars (VAC Compliant)
// =====================================================================
fps_max "0"
fps_max_ui "120"
engine_low_latency_sleep_after_client_tick "true"
r_fullscreen_gamma "2.2"
rate "786432"
cl_updaterate "128"
cl_interp_ratio "1"
mm_dedicated_search_maxping "65"
r_drawtracers_firstperson "1"
echo "[GameReady PC Doctor] Competitive Deadlock autoexec.cfg loaded!"
"@
    $utf8NoBom = New-Object System.Text.UTF8Encoding($false)
    [System.IO.File]::WriteAllText($dl.AutoexecPath, $aeContent, $utf8NoBom)
}

function Invoke-DeadlockVideoPreset {
    $dl = $global:DiagnosticState.Deadlock
    if (-not $dl -or -not $dl.Installed -or @($dl.VideoFiles).Count -eq 0) { return 0 }
    $updates = @{
        "setting.mat_vsync" = "0"
        "setting.r_citadel_motion_blur" = "0"
        "setting.r_citadel_shadow_quality" = "0"
        "setting.r_citadel_ssao_quality" = "0"
        "setting.r_citadel_fog_quality" = "0"
        "setting.r_effects_bloom" = "false"
        "setting.r_post_bloom" = "false"
        "setting.r_depth_of_field" = "false"
        "setting.r_arealights" = "false"
        "setting.r_dashboard_render_quality" = "0"
        "setting.shaderquality" = "0"
        "setting.r_low_latency" = "1"
        "setting.useadvanced" = "1"
    }
    $count = 0
    foreach ($vf in @($dl.VideoFiles)) {
        if (Test-Path -LiteralPath $vf) {
            $item = Get-Item -LiteralPath $vf -Force -ErrorAction SilentlyContinue
            if ($item -and $item.IsReadOnly) { $item.IsReadOnly = $false }
            $bak = "$vf.gameready.bak"
            if (-not (Test-Path -LiteralPath $bak)) {
                Copy-Item -LiteralPath $vf -Destination $bak -Force
            }
            Set-Source2VideoValues -filePath $vf -kvUpdates $updates
            $count++
        }
    }
    return $count
}

function Invoke-DeadlockCacheCleanup {
    $dl = $global:DiagnosticState.Deadlock
    if (-not $dl -or -not $dl.Installed) { return 0 }
    $freedBytes = 0
    if ($dl.ShaderCacheDir -and (Test-Path $dl.ShaderCacheDir)) {
        Get-ChildItem -Path $dl.ShaderCacheDir -Recurse -File -Force -ErrorAction SilentlyContinue | ForEach-Object {
            try {
                $sz = $_.Length
                Remove-Item $_.FullName -Force -ErrorAction Stop
                $freedBytes += $sz
            } catch {}
        }
    }
    if (Test-Path $dl.BinDir) {
        Get-ChildItem -Path $dl.BinDir -Filter "*.mdmp" -File -Force -ErrorAction SilentlyContinue | ForEach-Object {
            try {
                $sz = $_.Length
                Remove-Item $_.FullName -Force -ErrorAction Stop
                $freedBytes += $sz
            } catch {}
        }
    }
    return [math]::Round(($freedBytes / 1MB), 1)
}

# EVENT HANDLERS

# Button: Reexaminar PC
$BtnReescanear.Add_Click({
    Run-AuditScan
})

# Button: Guia Resizable BAR
$BtnGuiaRebar.Add_Click({
    [System.Windows.MessageBox]::Show(
@"
=== GUIA PARA ATIVAR O RESIZABLE BAR / AMD SAM NA BIOS ===

• NVIDIA: Resizable BAR (ReBAR)
• AMD Radeon: Smart Access Memory (SAM)
• Intel: Intel Arc Resizable BAR

PASSO A PASSO NA BIOS:
1. Reinicie o computador e fique pressionando 'Del' ou 'F2' para entrar na BIOS.
2. Certifique-se de que o CSM está DESATIVADO (Boot -> CSM -> Disabled).
3. Localize as opções da GPU:
   • ASUS: Advanced -> PCI Subsystem Settings
     - Above 4G Decoding: Enabled
     - Re-Size BAR Support: Auto ou Enabled
   • GIGABYTE: Settings -> IO Ports
     - Above 4G Decoding: Enabled
     - Re-Size BAR: Auto
   • MSI: Settings -> Advanced -> PCIe Subsystem Settings
     - Above 4G Decoding: Enabled
     - Re-Size BAR: Enabled
   • ASROCK: Advanced -> Chipset Configuration
     - Above 4G Decoding: Enabled
     - Re-Size BAR: Enabled
4. Pressione F10 para salvar e reiniciar.

Ao voltar para o Windows, abra este programa e clique em 'Reexaminar PC'!
"@, "Como Ativar Resizable BAR / AMD SAM", [System.Windows.MessageBoxButton]::OK, [System.Windows.MessageBoxImage]::Information)
})

# Button: Otimizar Tudo Sob Medida para Este PC (CPU, GPU, RAM, Disco, OS, Energia)
$BtnOptimizeAllSpecs.Add_Click({
    $diag = $global:DiagnosticState
    $confirm = [System.Windows.MessageBox]::Show(
        "Deseja aplicar TODAS as otimizações recomendadas sob medida para o hardware deste PC agora?`n`n• CPU ($($diag.Cpu.Name)): Quantum 0x26 + Core Unparking 100%`n• GPU ($($diag.Gpu.Vendor)): MMCSS Games High Priority + Ajuste de Fabricante`n• RAM ($($diag.RAM.Cap) GB): SvcHostSplitThresholdInKB calibrado + Segundo Plano`n• Disco C: ($($diag.Storage.DriveType)): NTFS LastAccess/TRIM (ou SysMain em HDD)`n• Windows ($($diag.OS.Caption)): Modo de Jogo, GameDVR Off, Mira 1:1 e DeliveryOpt Off`n• Energia ($($diag.Chassis.Label)): Desempenho Máximo + PCIe ASPM Off",
        "Otimizar Tudo p/ Meu Hardware",
        [System.Windows.MessageBoxButton]::YesNo,
        [System.Windows.MessageBoxImage]::Question
    )
    if ($confirm -ne [System.Windows.MessageBoxResult]::Yes) { return }

    try {
        foreach ($k in @("CPU", "GPU", "RAM", "Storage", "OS", "Power")) {
            Invoke-SpecOptimizationByKey -key $k
        }
        Run-AuditScan
        Ask-RestartPrompt "Todas as 6 camadas de otimização sob medida para suas peças e Sistema Operacional foram aplicadas com sucesso!"
    } catch {
        [System.Windows.MessageBox]::Show("Erro ao aplicar otimizações sob medida: $_", "Erro", [System.Windows.MessageBoxButton]::OK, [System.Windows.MessageBoxImage]::Error)
    }
})

# Button: Abrir VBS / Isolamento do Núcleo
$BtnAbrirVbs.Add_Click({
    Start-Process "windowsdefender://coreisolation"
})

# Button: Informações da RAM
$BtnInfoRam.Add_Click({
    $ramInfo = Get-CimInstance Win32_PhysicalMemory | Select-Object DeviceLocator, Manufacturer, PartNumber, Speed, ConfiguredClockSpeed | Out-String
    [System.Windows.MessageBox]::Show("=== DETALHES DOS MÓDULOS DE MEMÓRIA RAM ===`n`n$ramInfo", "Memória RAM", [System.Windows.MessageBoxButton]::OK, [System.Windows.MessageBoxImage]::Information)
})

# Button: Ativar Desempenho Máximo
$BtnAtivarPower.Add_Click({
    try {
        # Duplicates ultimate performance scheme if not present
        powercfg -duplicatescheme e9a42b02-d5df-448d-aa00-03f14749eb61 2>$null
        $schemes = powercfg /list
        $guid = $null
        foreach ($line in $schemes) {
            if ($line -match "([a-f0-9\-]{36})\s+\((?:Desempenho M|Ultimate)") {
                $guid = $matches[1]
                break
            }
        }
        if ($guid) {
            powercfg /setactive $guid
            Run-AuditScan
            Ask-RestartPrompt "Plano de Desempenho Máximo ativado com sucesso!"
        } else {
            powercfg /setactive 8c5e7fda-e8bf-4a96-9a85-a6e23a8c635c
            Run-AuditScan
            Ask-RestartPrompt "Plano de Alto Desempenho ativado com sucesso!"
        }
    } catch {
        [System.Windows.MessageBox]::Show("Erro ao alterar plano de energia: $_", "Erro", [System.Windows.MessageBoxButton]::OK, [System.Windows.MessageBoxImage]::Error)
    }
})

# Button: Limpar Caches com Segurança
$BtnLimparTudo.Add_Click({
    $confirm = [System.Windows.MessageBox]::Show(
        "Deseja limpar os arquivos temporários e caches de shaders acumulados (NVIDIA, AMD Radeon e Intel Arc)?`n`nIsso liberará espaço no SSD e garantirá que apenas shaders limpos sejam compilados pelos jogos.",
        "Confirmar Limpeza Universal de Caches",
        [System.Windows.MessageBoxButton]::YesNo,
        [System.Windows.MessageBoxImage]::Question
    )
    if ($confirm -eq [System.Windows.MessageBoxResult]::Yes) {
        $freed = 0
        $pathsToClean = @(
            # NVIDIA
            (Join-Path $env:LOCALAPPDATA "NVIDIA\DXCache"),
            (Join-Path $env:LOCALAPPDATA "NVIDIA\GLCache"),
            (Join-Path $env:LOCALAPPDATA "D3DSCache"),
            # AMD Radeon
            (Join-Path $env:LOCALAPPDATA "AMD\DxCache"),
            (Join-Path $env:LOCALAPPDATA "AMD\GLCache"),
            (Join-Path $env:LOCALAPPDATA "AMD\D3DCache"),
            (Join-Path $env:LOCALAPPDATA "AMD\OglCache"),
            # Intel Arc
            (Join-Path $env:LOCALAPPDATA "Intel\ShaderCache"),
            (Join-Path $env:LOCALAPPDATA "Intel\DXCache"),
            # Windows & CrashDumps
            $env:TEMP,
            (Join-Path $env:LOCALAPPDATA "CrashDumps")
        )
        foreach ($p in $pathsToClean) {
            if (Test-Path $p) {
                Get-ChildItem -Path $p -Recurse -File -ErrorAction SilentlyContinue | ForEach-Object {
                    try {
                        $len = $_.Length
                        Remove-Item $_.FullName -Force -ErrorAction Stop
                        $freed += $len
                    } catch {}
                }
            }
        }
        $freedGB = [math]::Round(($freed / 1GB), 2)
        Run-AuditScan
        Ask-RestartPrompt "Limpeza concluída! Foram liberados $freedGB GB de espaço no SSD (caches de shaders e arquivos temporários eliminados)."
    }
})

# Button: Abrir Inicialização do Windows & Listar Programas
$BtnGerenciadorTarefas.Add_Click({
    $st = $global:DiagnosticState.Startup
    $enabledItems = $st.Items | Where-Object { $_.Status -eq "Enabled" }
    $disabledItems = $st.Items | Where-Object { $_.Status -eq "Disabled" }

    $enabledList = if ($enabledItems) { ($enabledItems | ForEach-Object { "  • $($_.Name)" }) -join "`n" } else { "  (Nenhum aplicativo habilitado)" }
    $disabledList = if ($disabledItems) { ($disabledItems | ForEach-Object { "  • $($_.Name)" }) -join "`n" } else { "  (Nenhum aplicativo desabilitado)" }

    [System.Windows.MessageBox]::Show(
@"
=== APLICATIVOS NA INICIALIZAÇÃO DO WINDOWS ===
Total Detectado: $($st.Total) programas

🟢 HABILITADOS NO BOOT ($($st.Enabled)):
$enabledList

🔴 DESABILITADOS ($($st.Disabled)):
$disabledList

Clique em OK para abrir a aba de Inicialização do Gerenciador de Tarefas do Windows e ajustar o que desejar.
"@, "Resumo de Inicialização do Sistema", [System.Windows.MessageBoxButton]::OK, [System.Windows.MessageBoxImage]::Information)

    Start-Process "taskmgr.exe"
})

# Button: Abrir Configurações de Tela (Taxa de Hz)
$BtnAjustarMonitor.Add_Click({
    Start-Process "ms-settings:display-advanced"
})

# Button: Abrir Configurações de Modo de Jogo
$BtnConfigGameMode.Add_Click({
    Start-Process "ms-settings:gaming-gamemode"
})

# Button: Desativar Aceleração do Mouse (Mira 1:1)
$BtnMouseFix.Add_Click({
    try {
        Set-ItemProperty -Path 'HKCU:\Control Panel\Mouse' -Name 'MouseSpeed' -Value "0"
        Set-ItemProperty -Path 'HKCU:\Control Panel\Mouse' -Name 'MouseThreshold1' -Value "0"
        Set-ItemProperty -Path 'HKCU:\Control Panel\Mouse' -Name 'MouseThreshold2' -Value "0"
        Run-AuditScan
        Ask-RestartPrompt "Aceleração do mouse ('Aprimorar precisão do ponteiro') desativada com sucesso!`n`nSua mira agora está em escala 1:1 nativa (raw input)."
    } catch {
        [System.Windows.MessageBox]::Show("Erro ao alterar configurações do mouse: $_", "Erro", [System.Windows.MessageBoxButton]::OK, [System.Windows.MessageBoxImage]::Error)
    }
})

# Button: Reparar Inicialização do VGC (Riot Vanguard)
$BtnFixVgc.Add_Click({
    try {
        & sc.exe config vgc start= auto | Out-Null
        Start-Service -Name "vgc" -ErrorAction SilentlyContinue
        Run-AuditScan
        Ask-RestartPrompt "O serviço Riot Vanguard (vgc) foi configurado para Inicialização Automática com sucesso!`n`nIsso previne desconexões e os erros VAN 1067 e VAN 84 no Valorant e LoL."
    } catch {
        [System.Windows.MessageBox]::Show("Erro ao configurar serviço vgc: $_", "Erro", [System.Windows.MessageBoxButton]::OK, [System.Windows.MessageBoxImage]::Error)
    }
})

# Button: Reparar Integridade de Drivers e Testsigning
$BtnFixIntegrity.Add_Click({
    try {
        & bcdedit /set testsigning off | Out-Null
        & bcdedit /set nointegritychecks off | Out-Null
        Run-AuditScan
        Ask-RestartPrompt "O modo de testes de drivers não assinados (Testsigning) e as verificações de integridade foram corrigidos com sucesso!`n`n(Nota: As configurações do BCD entram em vigor após o reinício)."
    } catch {
        [System.Windows.MessageBox]::Show("Erro ao alterar configurações do BCD: $_", "Erro", [System.Windows.MessageBoxButton]::OK, [System.Windows.MessageBoxImage]::Error)
    }
})

# Button: Guia BIOS TPM 2.0
$BtnGuiaTpm.Add_Click({
    [System.Windows.MessageBox]::Show(
@"
=== GUIA DEFINITIVO: COMO ATIVAR O TPM 2.0 NA BIOS (ERRO VAN 9001) ===

O Riot Vanguard exige o TPM 2.0 ativo no Windows 11 para impedir a injeção de trapaças a nível de hardware.

COMO ATIVAR:
1. Reinicie o computador e fique pressionando 'Del' ou 'F2' para entrar na BIOS.
2. Dependendo do seu processador e placa-mãe, ative a opção correspondente:

• PROCESSADOR AMD RYZEN (Todas as marcas):
  - ASUS: Advanced -> AMD fTPM configuration -> Firmware TPM: [Enable / Firmware TPM]
  - GIGABYTE: Settings -> Miscellaneous -> AMD CPU fTPM: [Enabled]
  - MSI: Security -> Trusted Computing -> AMD fTPM switch: [AMD CPU fTPM]
  - ASROCK: Advanced -> CPU Configuration -> AMD fTPM Switch: [AMD CPU fTPM]

• PROCESSADOR INTEL CORE (Todas as marcas):
  - ASUS: Advanced -> PCH-FW Configuration -> Intel Platform Trust Technology (PTT): [Enabled]
  - GIGABYTE: Settings -> Miscellaneous -> Intel Platform Trust Technology (PTT): [Enabled]
  - MSI: Security -> Trusted Computing -> Security Device Support: [Enabled] -> TPM Device: [PTT]
  - ASROCK: Security -> Intel PTT: [Enabled]

3. Pressione F10 para salvar e reiniciar.
Ao voltar para o Windows, o erro VAN 9001 estará resolvido!
"@, "Guia de Ativação do TPM 2.0", [System.Windows.MessageBoxButton]::OK, [System.Windows.MessageBoxImage]::Information)
})

# Button: Guia BIOS Secure Boot
$BtnGuiaSecureBoot.Add_Click({
    [System.Windows.MessageBox]::Show(
@"
=== GUIA DEFINITIVO: COMO ATIVAR O SECURE BOOT NA BIOS (ERRO VAN 9003) ===

O erro VAN 9003 acontece quando o Windows 11 está instalado mas a Inicialização Segura (Secure Boot) está desativada na BIOS.

PASSO A PASSO NA BIOS:
1. Reinicie o PC e pressione 'Del' ou 'F2' repetidamente até abrir a BIOS.
2. PASSO OBRIGATÓRIO: Desative o CSM (Modo de Compatibilidade Legado):
   - Procure a aba 'Boot' -> 'CSM Support' (ou Launch CSM) -> Mude para [Disabled].
   - (Nota: O Secure Boot só pode ser ativado com o CSM desligado).
3. ATIVAR O SECURE BOOT:
   - Vá na aba 'Boot' ou 'Security' -> 'Secure Boot'.
   - Mude 'Secure Boot' para [Enabled].
   - 'Secure Boot Mode' deve estar como [Standard].
   - Se o status disser 'Not Active' mesmo com Enabled: clique na opção 'Restore Factory Keys' ou 'Install Default Secure Boot Keys' na mesma tela.
4. Pressione F10 para salvar e reiniciar.

Ao reiniciar no Windows, o Secure Boot estará ativo e o Valorant abrirá normalmente!
"@, "Guia de Ativação do Secure Boot", [System.Windows.MessageBoxButton]::OK, [System.Windows.MessageBoxImage]::Information)
})

# TAB 5 EVENT HANDLERS: REDE & PING GAMER

# Button: Desativar Algoritmo de Nagle
$BtnFixNagle.Add_Click({
    try {
        $adapter = Get-CimInstance Win32_NetworkAdapterConfiguration -ErrorAction SilentlyContinue | Where-Object { $_.IPEnabled -eq $true } | Select-Object -First 1
        if (-not $adapter -or -not $adapter.SettingID) {
            [System.Windows.MessageBox]::Show("Nenhum adaptador de rede ativo encontrado.", "Aviso", [System.Windows.MessageBoxButton]::OK, [System.Windows.MessageBoxImage]::Warning)
            return
        }
        $tcpPath = "HKLM:\SYSTEM\CurrentControlSet\Services\Tcpip\Parameters\Interfaces\$($adapter.SettingID)"
        Set-ItemProperty -Path $tcpPath -Name "TcpAckFrequency" -Value 1 -Type DWord
        Set-ItemProperty -Path $tcpPath -Name "TCPNoDelay" -Value 1 -Type DWord
        Run-AuditScan
        Ask-RestartPrompt "Algoritmo de Nagle desativado com sucesso para '$($adapter.Description)'!`n`n• TcpAckFrequency = 1 (Confirmação imediata sem espera)`n• TCPNoDelay = 1 (Envio imediato sem agrupamento de pacotes)`n`nSeus disparos e ações em jogos agora são transmitidos sem latência de buffer."
    } catch {
        [System.Windows.MessageBox]::Show("Erro ao configurar parâmetros TCP: $_", "Erro", [System.Windows.MessageBoxButton]::OK, [System.Windows.MessageBoxImage]::Error)
    }
})

# Button: Liberar Throttling de Rede do Windows
$BtnFixThrottling.Add_Click({
    try {
        $profilePath = "HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile"
        Set-ItemProperty -Path $profilePath -Name "NetworkThrottlingIndex" -Value 0xFFFFFFFF -Type DWord
        Set-ItemProperty -Path $profilePath -Name "SystemResponsiveness" -Value 0 -Type DWord
        Run-AuditScan
        Ask-RestartPrompt "Throttling de rede do Windows desativado com sucesso!`n`n• NetworkThrottlingIndex = Desativado (Fluxo de rede 100% livre)`n• SystemResponsiveness = 0 (Prioridade total para jogos em primeiro plano)`n`nIsso previne gargalos de pacotes e melhora a consistência da taxa de dados."
    } catch {
        [System.Windows.MessageBox]::Show("Erro ao configurar parâmetros do SystemProfile: $_", "Erro", [System.Windows.MessageBoxButton]::OK, [System.Windows.MessageBoxImage]::Error)
    }
})

# Button: Aplicar DNS Cloudflare (1.1.1.1)
$BtnApplyCloudflareDns.Add_Click({
    try {
        $adapter = Get-CimInstance Win32_NetworkAdapterConfiguration -ErrorAction SilentlyContinue | Where-Object { $_.IPEnabled -eq $true } | Select-Object -First 1
        if ($adapter) {
            Invoke-CimMethod -InputObject $adapter -MethodName SetDNSServerSearchOrder -Arguments @{ DNSServerSearchOrder = @('1.1.1.1', '1.0.0.1') } | Out-Null
        }
        $netConn = Get-CimInstance Win32_NetworkAdapter -ErrorAction SilentlyContinue | Where-Object { $_.NetConnectionStatus -eq 2 } | Select-Object -First 1
        if ($netConn -and $netConn.NetConnectionID) {
            netsh interface ipv4 set dnsservers name="$($netConn.NetConnectionID)" static 1.1.1.1 primary | Out-Null
            netsh interface ipv4 add dnsservers name="$($netConn.NetConnectionID)" 1.0.0.1 index=2 | Out-Null
        }
        ipconfig /flushdns | Out-Null
        Run-AuditScan
        Ask-RestartPrompt "DNS Cloudflare Gamer aplicado com sucesso!`n`n• DNS Primário: 1.1.1.1`n• DNS Secundário: 1.0.0.1`n• Cache DNS limpo (Flush DNS realizado).`n`nRotas mais rápidas e menor ping em servidores de jogos."
    } catch {
        [System.Windows.MessageBox]::Show("Erro ao aplicar DNS Cloudflare: $_", "Erro", [System.Windows.MessageBoxButton]::OK, [System.Windows.MessageBoxImage]::Error)
    }
})

# Button: Aplicar DNS Google (8.8.8.8)
$BtnApplyGoogleDns.Add_Click({
    try {
        $adapter = Get-CimInstance Win32_NetworkAdapterConfiguration -ErrorAction SilentlyContinue | Where-Object { $_.IPEnabled -eq $true } | Select-Object -First 1
        if ($adapter) {
            Invoke-CimMethod -InputObject $adapter -MethodName SetDNSServerSearchOrder -Arguments @{ DNSServerSearchOrder = @('8.8.8.8', '8.8.4.4') } | Out-Null
        }
        $netConn = Get-CimInstance Win32_NetworkAdapter -ErrorAction SilentlyContinue | Where-Object { $_.NetConnectionStatus -eq 2 } | Select-Object -First 1
        if ($netConn -and $netConn.NetConnectionID) {
            netsh interface ipv4 set dnsservers name="$($netConn.NetConnectionID)" static 8.8.8.8 primary | Out-Null
            netsh interface ipv4 add dnsservers name="$($netConn.NetConnectionID)" 8.8.4.4 index=2 | Out-Null
        }
        ipconfig /flushdns | Out-Null
        Run-AuditScan
        Ask-RestartPrompt "DNS Google Gamer aplicado com sucesso!`n`n• DNS Primário: 8.8.8.8`n• DNS Secundário: 8.8.4.4`n• Cache DNS limpo (Flush DNS realizado).`n`nExcelente estabilidade e tempo de resolução global."
    } catch {
        [System.Windows.MessageBox]::Show("Erro ao aplicar DNS Google: $_", "Erro", [System.Windows.MessageBoxButton]::OK, [System.Windows.MessageBoxImage]::Error)
    }
})

# Button: Restaurar DNS Automático (DHCP)
$BtnApplyDhcpDns.Add_Click({
    try {
        $adapter = Get-CimInstance Win32_NetworkAdapterConfiguration -ErrorAction SilentlyContinue | Where-Object { $_.IPEnabled -eq $true } | Select-Object -First 1
        if ($adapter) {
            Invoke-CimMethod -InputObject $adapter -MethodName SetDNSServerSearchOrder -Arguments @{ DNSServerSearchOrder = $null } | Out-Null
        }
        $netConn = Get-CimInstance Win32_NetworkAdapter -ErrorAction SilentlyContinue | Where-Object { $_.NetConnectionStatus -eq 2 } | Select-Object -First 1
        if ($netConn -and $netConn.NetConnectionID) {
            netsh interface ipv4 set dnsservers name="$($netConn.NetConnectionID)" source=dhcp | Out-Null
        }
        ipconfig /flushdns | Out-Null
        Run-AuditScan
        Ask-RestartPrompt "Configuração de DNS restaurada para Automático (DHCP da operadora / roteador)!`n`nCache DNS renovado com sucesso."
    } catch {
        [System.Windows.MessageBox]::Show("Erro ao restaurar DNS DHCP: $_", "Erro", [System.Windows.MessageBoxButton]::OK, [System.Windows.MessageBoxImage]::Error)
    }
})

# Button: Testar Ping em Tempo Real
$BtnTestPing.Add_Click({
    $TxtBadgePing.Text = "Testando..."
    $BadgePing.Background = [Windows.Media.BrushConverter]::new().ConvertFromString("#78350F")
    $window.Dispatcher.Invoke([Action]{}, [System.Windows.Threading.DispatcherPriority]::Render)

    try {
        $p1 = Test-Connection -ComputerName 1.1.1.1 -Count 2 -ErrorAction SilentlyContinue
        $p2 = Test-Connection -ComputerName 8.8.8.8 -Count 2 -ErrorAction SilentlyContinue
        $allPings = @($p1; $p2) | Where-Object { $_.ResponseTime -ge 0 }
        if ($allPings.Count -gt 0) {
            $avg = [math]::Round(($allPings | Measure-Object -Property ResponseTime -Average).Average, 1)
            $min = ($allPings | Measure-Object -Property ResponseTime -Minimum).Minimum
            $max = ($allPings | Measure-Object -Property ResponseTime -Maximum).Maximum
            
            $TxtBadgePing.Text = "$avg ms"
            if ($avg -le 25) {
                Set-BadgeColor $BadgePing $TxtBadgePing "$avg ms (EXCELENTE)" "success"
            } elseif ($avg -le 60) {
                Set-BadgeColor $BadgePing $TxtBadgePing "$avg ms (BOM)" "warning"
            } else {
                Set-BadgeColor $BadgePing $TxtBadgePing "$avg ms (ELEVADO)" "danger"
            }

            [System.Windows.MessageBox]::Show(
                "=== RESULTADO DO TESTE DE LATÊNCIA DE REDE ===`n`n• Ping Médio: $avg ms`n• Ping Mínimo: $min ms`n• Ping Máximo: $max ms`n• Pacotes Testados: $($allPings.Count)/4 recebidos`n`nSua conexão foi testada diretamente com os backbones Cloudflare e Google.",
                "Diagnóstico de Ping",
                [System.Windows.MessageBoxButton]::OK,
                [System.Windows.MessageBoxImage]::Information
            )
        } else {
            Set-BadgeColor $BadgePing $TxtBadgePing "SEM RESPOSTA" "danger"
            [System.Windows.MessageBox]::Show("Não foi possível obter resposta de ping. Verifique se o cabo de rede ou Wi-Fi está conectado.", "Falha de Conexão", [System.Windows.MessageBoxButton]::OK, [System.Windows.MessageBoxImage]::Warning)
        }
    } catch {
        [System.Windows.MessageBox]::Show("Erro ao executar teste de ping: $_", "Erro", [System.Windows.MessageBoxButton]::OK, [System.Windows.MessageBoxImage]::Error)
    }
})

# Button: Flush DNS & Reset Winsock
$BtnFlushDns.Add_Click({
    try {
        ipconfig /flushdns | Out-Null
        ipconfig /registerdns | Out-Null
        netsh winsock reset | Out-Null
        Ask-RestartPrompt "Limpeza de Rede Concluída com Sucesso!`n`n• Cache de resolução DNS foi esvaziado (Flush DNS)`n• Tabela de registro DNS renovada`n• Pilha Winsock resetada para o padrão limpo`n`n(Nota: A redefinição de catálogo Winsock entra em vigor após reiniciar)."
    } catch {
        [System.Windows.MessageBox]::Show("Erro ao limpar cache de rede: $_", "Erro", [System.Windows.MessageBoxButton]::OK, [System.Windows.MessageBoxImage]::Error)
    }
})

# TAB 7 EVENT HANDLERS: PÓS-FORMATAÇÃO, DRIVERS & APPS GAMER

# Button: Instalar Driver / App Oficial da GPU
$BtnInstallGpuOfficial.Add_Click({
    $gpuVen = $global:DiagnosticState.Gpu.Vendor
    if ($gpuVen -eq "NVIDIA") {
        $ans = [System.Windows.MessageBox]::Show(
            "Placa NVIDIA detectada ($($global:DiagnosticState.Gpu.Name)).`n`n• Clique em SIM para instalar o NVIDIA GeForce Experience automaticamente via WinGet e abrir a página do novo NVIDIA App.`n• Clique em NÃO para abrir diretamente o buscador de drivers Game Ready da NVIDIA no navegador.",
            "Drivers Oficiais NVIDIA",
            [System.Windows.MessageBoxButton]::YesNoCancel,
            [System.Windows.MessageBoxImage]::Question
        )
        if ($ans -eq [System.Windows.MessageBoxResult]::Yes) {
            Start-Process "https://www.nvidia.com/pt-br/software/nvidia-app/"
            if ($global:DiagnosticState.Setup.HasWinget) {
                Start-Process powershell.exe -ArgumentList "-NoExit", "-ExecutionPolicy", "Bypass", "-Command", "Write-Host 'Instalando NVIDIA GeForce Experience via WinGet...' -ForegroundColor Cyan; winget install --id Nvidia.GeForceExperience -e --accept-package-agreements --accept-source-agreements"
            }
        } elseif ($ans -eq [System.Windows.MessageBoxResult]::No) {
            Start-Process "https://www.nvidia.com/Download/index.aspx?lang=br"
        }
    } elseif ($gpuVen -eq "AMD") {
        Start-Process "https://www.amd.com/pt/support"
        [System.Windows.MessageBox]::Show(
            "Abrimos o portal oficial de suporte da AMD no seu navegador!`n`nBaixe o instalador 'Auto-Detect and Install' do AMD Software: Adrenalin Edition para obter o driver gráfico e de chipset mais atualizado.",
            "Drivers AMD Radeon",
            [System.Windows.MessageBoxButton]::OK,
            [System.Windows.MessageBoxImage]::Information
        )
    } else {
        if ($global:DiagnosticState.Setup.HasWinget) {
            Start-Process powershell.exe -ArgumentList "-NoExit", "-ExecutionPolicy", "Bypass", "-Command", "Write-Host 'Instalando Intel Driver & Support Assistant via WinGet...' -ForegroundColor Cyan; winget install --id Intel.IntelDriverAndSupportAssistant -e --accept-package-agreements --accept-source-agreements"
        } else {
            Start-Process "https://www.intel.com.br/content/www/br/pt/support/detect.html"
        }
    }
})

# Button: Buscar Drivers de Chipset, Rede e Áudio no Windows Update
$BtnTriggerWinUpdate.Add_Click({
    try {
        Start-Process -FilePath "UsoClient.exe" -ArgumentList "StartScan" -WindowStyle Hidden -ErrorAction SilentlyContinue
    } catch {}
    Start-Process "ms-settings:windowsupdate"
    [System.Windows.MessageBox]::Show(
        "Varredura de drivers iniciada em segundo plano (UsoClient StartScan) e painel do Windows Update aberto!`n`nDica Pós-Formatação: Verifique também 'Opções avançadas -> Atualizações opcionais' no Windows Update para baixar drivers de chipset, áudio e rede da placa-mãe.",
        "Windows Update Acionado",
        [System.Windows.MessageBoxButton]::OK,
        [System.Windows.MessageBoxImage]::Information
    )
})

# Button: Marcar Essenciais
$BtnSelectEssentials.Add_Click({
    foreach ($item in (Get-PostFormatPackagesCatalog)) {
        $item.CheckBox.IsChecked = [bool]$item.Essential
    }
})

# Button: Marcar Todos
$BtnSelectAllPkgs.Add_Click({
    foreach ($item in (Get-PostFormatPackagesCatalog)) {
        $item.CheckBox.IsChecked = $true
    }
})

# Button: Limpar Seleção
$BtnClearAllPkgs.Add_Click({
    foreach ($item in (Get-PostFormatPackagesCatalog)) {
        $item.CheckBox.IsChecked = $false
    }
})

# Button: Simular Comandos (Dry-Run)
$BtnDryRunSetup.Add_Click({
    $selected = Get-PostFormatPackagesCatalog | Where-Object { $_.CheckBox.IsChecked -eq $true }
    if (-not $selected -or $selected.Count -eq 0) {
        [System.Windows.MessageBox]::Show("Marque pelo menos um aplicativo ou runtime antes de simular.", "Nenhum Item Selecionado", [System.Windows.MessageBoxButton]::OK, [System.Windows.MessageBoxImage]::Warning)
        return
    }
    $cmds = ($selected | ForEach-Object { "• $($_.BaseName)`n  winget install --id $($_.Id) -e --accept-package-agreements --accept-source-agreements --silent" }) -join "`n`n"
    [System.Windows.MessageBox]::Show(
        "=== MODO SIMULAÇÃO (DRY-RUN) — $($selected.Count) PACOTES ===`n`nOs seguintes comandos oficiais do WinGet serão executados:`n`n$cmds",
        "Pré-Visualização de Comandos WinGet",
        [System.Windows.MessageBoxButton]::OK,
        [System.Windows.MessageBoxImage]::Information
    )
})

# Button: Instalar Pacotes Selecionados via WinGet
$BtnRunWingetInstall.Add_Click({
    $selected = @(Get-PostFormatPackagesCatalog | Where-Object { $_.CheckBox.IsChecked -eq $true })
    if ($selected.Count -eq 0) {
        [System.Windows.MessageBox]::Show("Marque pelo menos um pacote na lista para iniciar a instalação.", "Seleção Vazia", [System.Windows.MessageBoxButton]::OK, [System.Windows.MessageBoxImage]::Warning)
        return
    }

    $pkgNames = ($selected | ForEach-Object { "  • $($_.BaseName) ($($_.Id))" }) -join "`n"
    $confirm = [System.Windows.MessageBox]::Show(
        "Deseja instalar automaticamente os $($selected.Count) pacotes selecionados via WinGet?`n`n$pkgNames`n`nUma janela dedicada acompanhará o download e a instalação silenciosa de cada item em tempo real.",
        "Confirmar Instalação Pós-Formatação",
        [System.Windows.MessageBoxButton]::YesNo,
        [System.Windows.MessageBoxImage]::Question
    )
    if ($confirm -ne [System.Windows.MessageBoxResult]::Yes) { return }

    $pkgLines = ($selected | ForEach-Object {
        "    @{ Id = '$($_.Id)'; Name = '$($_.BaseName.Replace("'", "''"))' }"
    }) -join "`n"

    $runnerScript = @"
`$OutputEncoding = [Console]::OutputEncoding = [System.Text.Encoding]::UTF8
`$Host.UI.RawUI.WindowTitle = 'GameReady PC Doctor - Instalador Pos-Formatacao (WinGet)'
Write-Host '====================================================================' -ForegroundColor DarkCyan
Write-Host '  GAMEREADY PC DOCTOR - INSTALACAO AUTOMATICA POS-FORMATACAO' -ForegroundColor Cyan
Write-Host '====================================================================' -ForegroundColor DarkCyan
Write-Host 'Atualizando catalogo de fontes do WinGet...' -ForegroundColor Gray
winget source update | Out-Null

`$packages = @(
$pkgLines
)

`$results = @()
`$idx = 0
foreach (`$p in `$packages) {
    `$idx++
    Write-Host ""
    Write-Host "[`$idx/`$(`$packages.Count)] Instalando `$(`$p.Name) (`$(`$p.Id))..." -ForegroundColor White
    winget install --id `$p.Id -e --accept-package-agreements --accept-source-agreements --silent
    `$code = `$LASTEXITCODE
    if (`$code -eq 0) {
        Write-Host "  [OK] Instalado com sucesso!" -ForegroundColor Green
        `$results += [PSCustomObject]@{ Pacote = `$p.Name; WinGetId = `$p.Id; Status = 'Instalado com Sucesso' }
    } elseif (`$code -eq -1978335189) {
        Write-Host "  [INFO] Ja estava instalado e na versao mais recente." -ForegroundColor DarkGreen
        `$results += [PSCustomObject]@{ Pacote = `$p.Name; WinGetId = `$p.Id; Status = 'Ja Instalado / Atualizado' }
    } else {
        Write-Host "  [AVISO] Finalizado com codigo `$code (pode exigir reinicio ou interacao)." -ForegroundColor Yellow
        `$results += [PSCustomObject]@{ Pacote = `$p.Name; WinGetId = `$p.Id; Status = "Aviso (Codigo `$code)" }
    }
}

Write-Host ""
Write-Host '====================================================================' -ForegroundColor DarkCyan
Write-Host '  RESUMO FINAL DA INSTALACAO POS-FORMATACAO' -ForegroundColor Cyan
Write-Host '====================================================================' -ForegroundColor DarkCyan
`$results | Format-Table -AutoSize
Write-Host 'Concluido! Recomendamos clicar em Reexaminar PC no GameReady PC Doctor e reiniciar o Windows.' -ForegroundColor Green
Read-Host 'Pressione ENTER para fechar esta janela'
"@

    $tempRunnerPath = Join-Path $env:TEMP "GameReady_PostFormat_Installer.ps1"
    $runnerScript | Out-File -FilePath $tempRunnerPath -Encoding utf8
    Start-Process powershell.exe -ArgumentList "-ExecutionPolicy", "Bypass", "-NoProfile", "-File", "`"$tempRunnerPath`""
})

# LEAGUE OF LEGENDS EVENT HANDLERS

# Button: Vincular GPU Máxima & Prioridade Alta de CPU no League of Legends.exe
$BtnLolGpuCpu.Add_Click({
    try {
        Invoke-LolGpuCpuOptimization
        Update-LolOptimizerTab
        [System.Windows.MessageBox]::Show(
            "Otimização de Hardware aplicada para 'League of Legends.exe'!`n`n• GPU dedicada de Alto Desempenho forçada no DirectX Scheduler`n• Prioridade de CPU configurada como ALTA (CpuPriorityClass = 3) automaticamente ao entrar na partida.",
            "GPU & CPU Priorizadas para LoL",
            [System.Windows.MessageBoxButton]::OK,
            [System.Windows.MessageBoxImage]::Information
        )
    } catch {
        [System.Windows.MessageBox]::Show("Erro ao aplicar prioridade de GPU/CPU: $_", "Erro", [System.Windows.MessageBoxButton]::OK, [System.Windows.MessageBoxImage]::Error)
    }
})

# Button: Eliminar Input Lag de Tela Cheia (FSO), High-DPI & GameDVR
$BtnLolInput.Add_Click({
    try {
        Invoke-LolInputOptimization
        Update-LolOptimizerTab
        [System.Windows.MessageBox]::Show(
            "Latência de Entrada otimizada com sucesso!`n`n• Otimizações de Tela Cheia (FSO) desativadas no executável da partida`n• Escala nativa High-DPI 1:1 aplicada ao cursor`n• Gravação em segundo plano Xbox GameDVR desativada.",
            "Clique Instantâneo & Anti-DVR Ativo",
            [System.Windows.MessageBoxButton]::OK,
            [System.Windows.MessageBoxImage]::Information
        )
    } catch {
        [System.Windows.MessageBox]::Show("Erro ao ajustar parâmetros de tela cheia e DVR: $_", "Erro", [System.Windows.MessageBoxButton]::OK, [System.Windows.MessageBoxImage]::Error)
    }
})

# Button: Aplicar Preset Competitivo Pro-Play no game.cfg
$BtnLolApplyCfg.Add_Click({
    $procState = Test-LolProcessRunning
    if ($procState.InMatch) {
        [System.Windows.MessageBox]::Show("Você está com uma partida do League of Legends aberta neste momento! Feche a partida antes de aplicar o preset no game.cfg.", "Partida em Andamento", [System.Windows.MessageBoxButton]::OK, [System.Windows.MessageBoxImage]::Warning)
        return
    }
    try {
        Invoke-LolCfgPreset
        Update-LolOptimizerTab
        [System.Windows.MessageBox]::Show(
            "Preset Gráfico Competitivo (Pro-Play) aplicado no 'game.cfg'!`n`n• Tela Cheia Exclusiva (WindowMode = 0)`n• Sombras Desligadas (ShadowQuality = 0 — grande ganho de FPS e nitidez)`n• Enfeites do Mapa e Raios Solares desligados (HideEyeCandy = 1)`n• V-Sync e Previsão de Movimento desligados`n`nSeus atalhos, sensibilidade do mouse, volumes e câmera foram 100% preservados, e um backup automático foi criado.",
            "Preset Pro-Play Aplicado",
            [System.Windows.MessageBoxButton]::OK,
            [System.Windows.MessageBoxImage]::Information
        )
    } catch {
        [System.Windows.MessageBox]::Show("Erro ao atualizar o arquivo game.cfg: $_", "Erro", [System.Windows.MessageBoxButton]::OK, [System.Windows.MessageBoxImage]::Error)
    }
})

# Button: Restaurar game.cfg original do backup
$BtnLolRestoreCfg.Add_Click({
    $lol = $global:DiagnosticState.LoL
    if ($lol -and (Test-Path $lol.GameCfgBak)) {
        try {
            Copy-Item -Path $lol.GameCfgBak -Destination $lol.GameCfg -Force
            Update-LolOptimizerTab
            [System.Windows.MessageBox]::Show("Seu arquivo 'game.cfg' original foi restaurado com sucesso!", "Backup Restaurado", [System.Windows.MessageBoxButton]::OK, [System.Windows.MessageBoxImage]::Information)
        } catch {
            [System.Windows.MessageBox]::Show("Erro ao restaurar backup do game.cfg: $_", "Erro", [System.Windows.MessageBoxButton]::OK, [System.Windows.MessageBoxImage]::Error)
        }
    }
})

# Button: Ativar Cliente Riot Ultra-Leve
$BtnLolClientFast.Add_Click({
    $procState = Test-LolProcessRunning
    if ($procState.AnyRunning) {
        [System.Windows.MessageBox]::Show("Feche o League Client primeiro para salvar as preferências do Modo Ultra-Leve sem que o cliente sobrescreva o arquivo ao sair.", "Feche o League Client", [System.Windows.MessageBoxButton]::OK, [System.Windows.MessageBoxImage]::Warning)
        return
    }
    try {
        Invoke-LolClientMode -enableUltraLight $true
        Update-LolOptimizerTab
        [System.Windows.MessageBox]::Show(
            "League Client configurado no Modo Ultra-Leve!`n`n• Modo de Baixa Especificação ativado (desliga animações pesadas no lobby)`n• Fechar Cliente Durante a Partida ativado (libera até 1.5 GB de RAM e zera o uso de CPU do LeagueClientUxRender nas teamfights).",
            "Cliente Ultra-Leve Ativado",
            [System.Windows.MessageBoxButton]::OK,
            [System.Windows.MessageBoxImage]::Information
        )
    } catch {
        [System.Windows.MessageBox]::Show("Erro ao otimizar LCULocalPreferences.yaml: $_", "Erro", [System.Windows.MessageBoxButton]::OK, [System.Windows.MessageBoxImage]::Error)
    }
})

# Button: Restaurar Cliente Padrão (Manter aberto na partida)
$BtnLolClientNormal.Add_Click({
    $procState = Test-LolProcessRunning
    if ($procState.AnyRunning) {
        [System.Windows.MessageBox]::Show("Feche o League Client antes de alterar esta configuração.", "Feche o League Client", [System.Windows.MessageBoxButton]::OK, [System.Windows.MessageBoxImage]::Warning)
        return
    }
    try {
        Invoke-LolClientMode -enableUltraLight $false
        Update-LolOptimizerTab
        [System.Windows.MessageBox]::Show("O League Client voltou ao modo padrão (permanece aberto em segundo plano para ir direto à tela de Honra pós-jogo).", "Modo Padrão Restaurado", [System.Windows.MessageBoxButton]::OK, [System.Windows.MessageBoxImage]::Information)
    } catch {
        [System.Windows.MessageBox]::Show("Erro ao restaurar modo padrão do cliente: $_", "Erro", [System.Windows.MessageBoxButton]::OK, [System.Windows.MessageBoxImage]::Error)
    }
})

# Button: Limpar WebCache CEF & Logs do LoL
$BtnLolCleanCache.Add_Click({
    $procState = Test-LolProcessRunning
    if ($procState.AnyRunning) {
        [System.Windows.MessageBox]::Show("Feche o League Client e o jogo antes de limpar o WebCache e os Logs para que nenhum arquivo esteja em uso.", "League of Legends em Execução", [System.Windows.MessageBoxButton]::OK, [System.Windows.MessageBoxImage]::Warning)
        return
    }
    $freedMB = Invoke-LolCacheCleanup
    Update-LolOptimizerTab
    [System.Windows.MessageBox]::Show(
        "Limpeza profunda do League of Legends concluída!`n`n• Espaço liberado: $freedMB MB`n• Cache CEF da Loja/Espólios (Saved\webcache) renovado`n• Logs antigos de partidas e relatórios de falha removidos.",
        "WebCache & Logs Limpos",
        [System.Windows.MessageBoxButton]::OK,
        [System.Windows.MessageBoxImage]::Information
    )
})

# Button: Abrir Pasta de Instalação do LoL
$BtnLolOpenFolder.Add_Click({
    $lol = $global:DiagnosticState.LoL
    if ($lol -and $lol.Installed -and (Test-Path $lol.Path)) {
        Start-Process "explorer.exe" -ArgumentList "`"$($lol.Path)`""
    }
})

# Button: Testar Jitter & Estabilidade de Rota para Kiting/Ranked
$BtnLolTestJitter.Add_Click({
    $TxtBadgeLolJitter.Text = "Medindo..."
    $BadgeLolJitter.Background = [Windows.Media.BrushConverter]::new().ConvertFromString("#78350F")
    $window.Dispatcher.Invoke([Action]{}, [System.Windows.Threading.DispatcherPriority]::Render)

    try {
        $samples = @(Test-Connection -ComputerName 1.1.1.1 -Count 8 -ErrorAction SilentlyContinue)
        $valid = @($samples | Where-Object { $null -ne $_.ResponseTime -and $_.ResponseTime -ge 0 })
        if ($valid.Count -ge 2) {
            $times = @($valid | ForEach-Object { [double]$_.ResponseTime })
            $avgPing = [math]::Round((($times | Measure-Object -Average).Average), 1)
            $maxPing = ($times | Measure-Object -Maximum).Maximum
            $minPing = ($times | Measure-Object -Minimum).Minimum
            $lossPct = [math]::Round(((8 - $valid.Count) / 8.0) * 100, 0)

            $diffs = @()
            for ($i = 1; $i -lt $times.Count; $i++) {
                $diffs += [math]::Abs($times[$i] - $times[$i - 1])
            }
            $jitter = [math]::Round((($diffs | Measure-Object -Average).Average), 1)

            if ($jitter -le 5 -and $lossPct -eq 0) {
                Set-BadgeColor $BadgeLolJitter $TxtBadgeLolJitter "JITTER ${jitter}ms (ESTÁVEL)" "success"
                $verdict = "🟢 CONEXÃO NÍVEL CAMPEONATO: Oscilação mínima (${jitter}ms) e 0% de perda. Perfeita para kiting/orbwalking rápido e desvios precisos!"
            } elseif ($jitter -le 15 -and $lossPct -eq 0) {
                Set-BadgeColor $BadgeLolJitter $TxtBadgeLolJitter "JITTER ${jitter}ms (MODERADO)" "warning"
                $verdict = "🟡 CONEXÃO JOGÁVEL COM LEVE OSCILAÇÃO: Caso use Wi-Fi, prefira cabo de rede Ethernet e ative 'Desativar Algoritmo de Nagle' na aba Rede & Ping."
            } else {
                Set-BadgeColor $BadgeLolJitter $TxtBadgeLolJitter "JITTER ${jitter}ms (INSTÁVEL)" "danger"
                $verdict = "🔴 ALERTA DE RUBBERBANDING / LAG SPIKE: Alta variação entre pacotes (${jitter}ms) ou perda ($lossPct%). Evite fila Ranqueada em Wi-Fi congestionado."
            }

            [System.Windows.MessageBox]::Show(
                "=== DIAGNÓSTICO DE ESTABILIDADE PARA LEAGUE OF LEGENDS ===`n`n• Jitter Médio (Oscilação): $jitter ms`n• Ping Médio: $avgPing ms (Mín: $minPing ms | Pico: $maxPing ms)`n• Perda de Pacotes: $lossPct% ($($valid.Count)/8 pacotes entregues)`n`n$verdict",
                "Estabilidade de Kiting & Skillshots",
                [System.Windows.MessageBoxButton]::OK,
                [System.Windows.MessageBoxImage]::Information
            )
        } else {
            Set-BadgeColor $BadgeLolJitter $TxtBadgeLolJitter "FALHA DE REDE" "danger"
            [System.Windows.MessageBox]::Show("Não foi possível medir a sequência de pacotes. Verifique sua conexão com a internet.", "Sem Resposta", [System.Windows.MessageBoxButton]::OK, [System.Windows.MessageBoxImage]::Warning)
        }
    } catch {
        [System.Windows.MessageBox]::Show("Erro ao medir Jitter: $_", "Erro", [System.Windows.MessageBoxButton]::OK, [System.Windows.MessageBoxImage]::Error)
    }
})

# Button: Otimizar TUDO para League of Legends em 1 Clique
$BtnLolOptimizeAll.Add_Click({
    $procState = Test-LolProcessRunning
    if ($procState.AnyRunning) {
        [System.Windows.MessageBox]::Show(
            "Para aplicar TODAS as 5 otimizações (incluindo o Preset Pro-Play no game.cfg, o Modo Ultra-Leve do League Client e a limpeza do WebCache), feche o League Client primeiro e clique novamente!",
            "Feche o League Client Primeiro",
            [System.Windows.MessageBoxButton]::OK,
            [System.Windows.MessageBoxImage]::Warning
        )
        return
    }

    $confirm = [System.Windows.MessageBox]::Show(
        "Deseja aplicar o Pacote Completo de Otimização Competitiva para League of Legends agora?`n`n1. Prioridade Alta de CPU + GPU Dedicada p/ 'League of Legends.exe'`n2. Desativar Otimizações de Tela Cheia (FSO), High-DPI 1:1 e Xbox GameDVR`n3. Aplicar Preset Gráfico Pro-Play no 'game.cfg' (com backup reversível)`n4. Ativar Modo Ultra-Leve no League Client (fechar CEF na partida)`n5. Limpar WebCache da Loja/Espólios e Logs antigos",
        "Confirmar Otimização Completa — League of Legends",
        [System.Windows.MessageBoxButton]::YesNo,
        [System.Windows.MessageBoxImage]::Question
    )
    if ($confirm -ne [System.Windows.MessageBoxResult]::Yes) { return }

    try {
        Invoke-LolGpuCpuOptimization
        Invoke-LolInputOptimization
        Invoke-LolCfgPreset
        Invoke-LolClientMode -enableUltraLight $true
        $freedMB = Invoke-LolCacheCleanup
        Update-LolOptimizerTab

        [System.Windows.MessageBox]::Show(
            "Seu League of Legends está 100% OTIMIZADO PARA RANKED!`n`n✅ GPU de Alto Desempenho & CPU High Priority vinculadas`n✅ Input Lag de Tela Cheia (FSO) e GameDVR eliminados`n✅ Preset Pro-Play aplicado no game.cfg (backup salvo)`n✅ League Client configurado em Modo Ultra-Leve`n✅ $freedMB MB limpos do WebCache e Logs!",
            "Otimização Completa Aplicada",
            [System.Windows.MessageBoxButton]::OK,
            [System.Windows.MessageBoxImage]::Information
        )
    } catch {
        [System.Windows.MessageBox]::Show("Ocorreu um erro durante a otimização completa: $_", "Erro", [System.Windows.MessageBoxButton]::OK, [System.Windows.MessageBoxImage]::Error)
    }
})

# ==============================================================================
# EVENT HANDLERS: VALORANT & DEADLOCK TAB
# ==============================================================================

$BtnSwitchValorant.Add_Click({
    $PanelValorant.Visibility = "Visible"
    $PanelDeadlock.Visibility = "Collapsed"
    $BtnSwitchValorant.Background = [Windows.Media.BrushConverter]::new().ConvertFromString("#E11D48")
    $BtnSwitchDeadlock.Background = [Windows.Media.BrushConverter]::new().ConvertFromString("#2A3048")
})

$BtnSwitchDeadlock.Add_Click({
    $PanelValorant.Visibility = "Collapsed"
    $PanelDeadlock.Visibility = "Visible"
    $BtnSwitchValorant.Background = [Windows.Media.BrushConverter]::new().ConvertFromString("#2A3048")
    $BtnSwitchDeadlock.Background = [Windows.Media.BrushConverter]::new().ConvertFromString("#D97706")
})

# --- VALORANT HANDLERS ---
$BtnValGpuCpu.Add_Click({
    try {
        Invoke-ValorantGpuCpuOptimization
        Update-ValorantOptimizerTab
        [System.Windows.MessageBox]::Show("GPU de Alto Desempenho e Prioridade Alta de CPU configuradas para 'VALORANT-Win64-Shipping.exe'!", "Valorant Otimizado", [System.Windows.MessageBoxButton]::OK, [System.Windows.MessageBoxImage]::Information)
    } catch {
        [System.Windows.MessageBox]::Show("Erro ao configurar prioridade do Valorant: $_", "Erro", [System.Windows.MessageBoxButton]::OK, [System.Windows.MessageBoxImage]::Error)
    }
})

$BtnValInput.Add_Click({
    try {
        Invoke-ValorantInputOptimization
        Update-ValorantOptimizerTab
        [System.Windows.MessageBox]::Show("Otimizações de Tela Cheia (FSO) desativadas no binário Shipping, High-DPI 1:1 ativado e Xbox GameDVR desligado!", "Mira Pura 1:1 Ativada", [System.Windows.MessageBoxButton]::OK, [System.Windows.MessageBoxImage]::Information)
    } catch {
        [System.Windows.MessageBox]::Show("Erro ao ajustar latência do Valorant: $_", "Erro", [System.Windows.MessageBoxButton]::OK, [System.Windows.MessageBoxImage]::Error)
    }
})

$BtnValApplyIni.Add_Click({
    if (Test-ValorantProcessRunning) {
        [System.Windows.MessageBox]::Show("Feche o VALORANT primeiro para que o GameUserSettings.ini possa ser atualizado sem ser sobrescrito pelo jogo!", "Feche o Valorant Primeiro", [System.Windows.MessageBoxButton]::OK, [System.Windows.MessageBoxImage]::Warning)
        return
    }
    try {
        $n = Invoke-ValorantIniPreset
        Update-ValorantOptimizerTab
        [System.Windows.MessageBox]::Show("Preset Radiante aplicado em $n perfil(is) GameUserSettings.ini (com backup .gameready.bak criado e sem Read-Only)!`n`nSensibilidade, mira e atalhos foram 100% preservados.", "Preset Radiante Aplicado", [System.Windows.MessageBoxButton]::OK, [System.Windows.MessageBoxImage]::Information)
    } catch {
        [System.Windows.MessageBox]::Show("Erro ao aplicar Preset Radiante: $_", "Erro", [System.Windows.MessageBoxButton]::OK, [System.Windows.MessageBoxImage]::Error)
    }
})

$BtnValRestoreIni.Add_Click({
    if (Test-ValorantProcessRunning) {
        [System.Windows.MessageBox]::Show("Feche o VALORANT antes de restaurar o backup!", "Feche o Valorant Primeiro", [System.Windows.MessageBoxButton]::OK, [System.Windows.MessageBoxImage]::Warning)
        return
    }
    try {
        $restored = 0
        foreach ($ini in @($global:DiagnosticState.Valorant.IniFiles)) {
            $bak = "$ini.gameready.bak"
            if (Test-Path -LiteralPath $bak) {
                Copy-Item -LiteralPath $bak -Destination $ini -Force
                $restored++
            }
        }
        Update-ValorantOptimizerTab
        [System.Windows.MessageBox]::Show("Configuração original restaurada em $restored perfil(is) do Valorant!", "Backup Restaurado", [System.Windows.MessageBoxButton]::OK, [System.Windows.MessageBoxImage]::Information)
    } catch {
        [System.Windows.MessageBox]::Show("Erro ao restaurar backup do Valorant: $_", "Erro", [System.Windows.MessageBoxButton]::OK, [System.Windows.MessageBoxImage]::Error)
    }
})

$BtnValFixVanguard.Add_Click({
    try {
        Invoke-ValorantVanguardAndClientOptimization
        Update-ValorantOptimizerTab
        Update-VanguardTab
        [System.Windows.MessageBox]::Show("Serviço Riot Vanguard (vgc) definido para Inicialização Automática e RiotClientUxRender configurado em prioridade reduzida em segundo plano!", "Vanguard & Riot Client Estabilizados", [System.Windows.MessageBoxButton]::OK, [System.Windows.MessageBoxImage]::Information)
    } catch {
        [System.Windows.MessageBox]::Show("Erro ao estabilizar Vanguard/Riot Client: $_", "Erro", [System.Windows.MessageBoxButton]::OK, [System.Windows.MessageBoxImage]::Error)
    }
})

$BtnValCleanCache.Add_Click({
    if (Test-ValorantProcessRunning) {
        [System.Windows.MessageBox]::Show("Feche o VALORANT antes de limpar os logs e caches!", "Feche o Valorant Primeiro", [System.Windows.MessageBoxButton]::OK, [System.Windows.MessageBoxImage]::Warning)
        return
    }
    try {
        $freed = Invoke-ValorantCacheCleanup
        Update-ValorantOptimizerTab
        [System.Windows.MessageBox]::Show("Limpeza concluída! $freed MB removidos de Logs, Crashes e WebCache do Valorant.", "Cache do Valorant Limpo", [System.Windows.MessageBoxButton]::OK, [System.Windows.MessageBoxImage]::Information)
    } catch {
        [System.Windows.MessageBox]::Show("Erro ao limpar caches do Valorant: $_", "Erro", [System.Windows.MessageBoxButton]::OK, [System.Windows.MessageBoxImage]::Error)
    }
})

$BtnValOpenConfig.Add_Click({
    $cfgPath = Join-Path $env:LOCALAPPDATA "VALORANT\Saved\Config"
    if (Test-Path $cfgPath) {
        Start-Process explorer.exe -ArgumentList "`"$cfgPath`""
    } elseif ($global:DiagnosticState.Valorant -and $global:DiagnosticState.Valorant.LiveDir) {
        Start-Process explorer.exe -ArgumentList "`"$($global:DiagnosticState.Valorant.LiveDir)`""
    }
})

$BtnValTestJitter.Add_Click({
    $TxtBadgeValJitter.Text = "Testando..."
    $BadgeValJitter.Background = [Windows.Media.BrushConverter]::new().ConvertFromString("#78350F")
    $window.Dispatcher.Invoke([Action]{}, [System.Windows.Threading.DispatcherPriority]::Render)

    try {
        $samples = @(Test-Connection -ComputerName 1.1.1.1 -Count 10 -ErrorAction SilentlyContinue)
        $valid = @($samples | Where-Object { $null -ne $_.ResponseTime -and $_.ResponseTime -ge 0 })
        if ($valid.Count -ge 2) {
            $times = @($valid | ForEach-Object { [double]$_.ResponseTime })
            $avgPing = [math]::Round((($times | Measure-Object -Average).Average), 1)
            $maxPing = ($times | Measure-Object -Maximum).Maximum
            $minPing = ($times | Measure-Object -Minimum).Minimum
            $lossPct = [math]::Round(((10 - $valid.Count) / 10.0) * 100, 0)

            $diffs = @()
            for ($i = 1; $i -lt $times.Count; $i++) {
                $diffs += [math]::Abs($times[$i] - $times[$i - 1])
            }
            $jitter = [math]::Round((($diffs | Measure-Object -Average).Average), 1)

            if ($jitter -le 4.0 -and $lossPct -eq 0) {
                Set-BadgeColor $BadgeValJitter $TxtBadgeValJitter "128-TICK OK (${jitter}ms)" "success"
                $verdict = "🟢 SUB-TICK PERFEITO (< 7.8ms): Sua oscilação (${jitter}ms) cabe com folga dentro da janela de 7.8ms dos servidores 128-tick do Valorant. Registro de headshots e counter-strafe 100% precisos!"
            } elseif ($jitter -le 7.8 -and $lossPct -eq 0) {
                Set-BadgeColor $BadgeValJitter $TxtBadgeValJitter "LIMITE (${jitter}ms)" "warning"
                $verdict = "🟡 DENTRO DO LIMITE DE 7.8ms: Conexão jogável, mas próxima do intervalo de 1 tick do servidor. Prefira cabo Ethernet e desative o Algoritmo de Nagle na aba Rede & Ping."
            } else {
                Set-BadgeColor $BadgeValJitter $TxtBadgeValJitter "OSCILANDO (${jitter}ms)" "danger"
                $verdict = "🔴 ACIMA DA JANELA DE 7.8ms (128-TICK): Oscilação de ${jitter}ms ou perda ($lossPct%) causará alertas de 'Problema de Rede' e atraso no registro de tiros."
            }

            [System.Windows.MessageBox]::Show(
                "=== AUDITORIA 128-TICK PARA VALORANT (JANELA DE 7.8ms) ===`n`n• Jitter Médio: $jitter ms`n• Ping Médio: $avgPing ms (Mín: $minPing ms | Pico: $maxPing ms)`n• Perda de Pacotes: $lossPct% ($($valid.Count)/10 pacotes)`n`n$verdict",
                "Diagnóstico 128-Tick — VALORANT",
                [System.Windows.MessageBoxButton]::OK,
                [System.Windows.MessageBoxImage]::Information
            )
        } else {
            Set-BadgeColor $BadgeValJitter $TxtBadgeValJitter "SEM RESPOSTA" "danger"
            [System.Windows.MessageBox]::Show("Não foi possível concluir o teste de pacotes. Verifique sua conexão.", "Aviso", [System.Windows.MessageBoxButton]::OK, [System.Windows.MessageBoxImage]::Warning)
        }
    } catch {
        [System.Windows.MessageBox]::Show("Erro ao medir estabilidade 128-tick: $_", "Erro", [System.Windows.MessageBoxButton]::OK, [System.Windows.MessageBoxImage]::Error)
    }
})

$BtnValOptimizeAll.Add_Click({
    if (Test-ValorantProcessRunning) {
        [System.Windows.MessageBox]::Show("Feche o VALORANT primeiro para aplicar todas as 5 otimizações com segurança!", "Feche o Valorant Primeiro", [System.Windows.MessageBoxButton]::OK, [System.Windows.MessageBoxImage]::Warning)
        return
    }
    $confirm = [System.Windows.MessageBox]::Show(
        "Deseja aplicar o Pacote Competitivo Completo para VALORANT agora?`n`n1. GPU Máxima & Prioridade Alta p/ 'VALORANT-Win64-Shipping.exe'`n2. Desativar FSO, High-DPI 1:1 e Xbox GameDVR`n3. Aplicar Preset Radiante no GameUserSettings.ini (com backup)`n4. Serviço Vanguard (vgc) Automático & RiotClient CEF reduzido`n5. Limpeza de Logs, Crashes e WebCache",
        "Confirmar Otimização Completa — VALORANT",
        [System.Windows.MessageBoxButton]::YesNo,
        [System.Windows.MessageBoxImage]::Question
    )
    if ($confirm -ne [System.Windows.MessageBoxResult]::Yes) { return }

    try {
        Invoke-ValorantGpuCpuOptimization
        Invoke-ValorantInputOptimization
        $nIni = Invoke-ValorantIniPreset
        Invoke-ValorantVanguardAndClientOptimization
        $freed = Invoke-ValorantCacheCleanup
        Update-ValorantOptimizerTab
        Update-VanguardTab
        [System.Windows.MessageBox]::Show(
            "VALORANT 100% OTIMIZADO PARA COMPETITIVO!`n`n✅ GPU Dedicada & CPU High Priority ativas`n✅ Mira 1:1 sem FSO e sem GameDVR`n✅ Preset Radiante aplicado ($nIni perfil/perfis)`n✅ Vanguard (vgc) e Riot Client estabilizados`n✅ $freed MB limpos de Logs e Crashes!",
            "Otimização Completa — VALORANT",
            [System.Windows.MessageBoxButton]::OK,
            [System.Windows.MessageBoxImage]::Information
        )
    } catch {
        [System.Windows.MessageBox]::Show("Erro durante a otimização do Valorant: $_", "Erro", [System.Windows.MessageBoxButton]::OK, [System.Windows.MessageBoxImage]::Error)
    }
})

# --- DEADLOCK HANDLERS ---
$BtnDlGpuCpu.Add_Click({
    try {
        Invoke-DeadlockGpuCpuOptimization
        Update-DeadlockOptimizerTab
        [System.Windows.MessageBox]::Show("GPU de Alto Desempenho e Prioridade Alta de CPU vinculadas ao executável do Deadlock!", "Deadlock Otimizado", [System.Windows.MessageBoxButton]::OK, [System.Windows.MessageBoxImage]::Information)
    } catch {
        [System.Windows.MessageBox]::Show("Erro ao configurar prioridade do Deadlock: $_", "Erro", [System.Windows.MessageBoxButton]::OK, [System.Windows.MessageBoxImage]::Error)
    }
})

$BtnDlInput.Add_Click({
    try {
        Invoke-DeadlockInputOptimization
        Update-DeadlockOptimizerTab
        [System.Windows.MessageBox]::Show("Otimizações de Tela Cheia (FSO) desativadas, escala High-DPI 1:1 ativada e Xbox GameDVR desligado para o Deadlock!", "Zero Input Lag — Deadlock", [System.Windows.MessageBoxButton]::OK, [System.Windows.MessageBoxImage]::Information)
    } catch {
        [System.Windows.MessageBox]::Show("Erro ao ajustar latência do Deadlock: $_", "Erro", [System.Windows.MessageBoxButton]::OK, [System.Windows.MessageBoxImage]::Error)
    }
})

$BtnDlApplyAutoexec.Add_Click({
    if (Test-DeadlockProcessRunning) {
        [System.Windows.MessageBox]::Show("Feche o Deadlock primeiro antes de atualizar o autoexec.cfg!", "Feche o Deadlock Primeiro", [System.Windows.MessageBoxButton]::OK, [System.Windows.MessageBoxImage]::Warning)
        return
    }
    try {
        Invoke-DeadlockAutoexecPreset
        Update-DeadlockOptimizerTab
        [System.Windows.MessageBox]::Show("Arquivo 'game\citadel\cfg\autoexec.cfg' gerado com sucesso (com backup .gameready.bak)!`n`nConvars oficiais aplicadas: fps_max 0, low_latency_sleep, rate 786432 e cl_interp_ratio 1.", "autoexec.cfg Criado", [System.Windows.MessageBoxButton]::OK, [System.Windows.MessageBoxImage]::Information)
    } catch {
        [System.Windows.MessageBox]::Show("Erro ao gerar autoexec.cfg: $_", "Erro", [System.Windows.MessageBoxButton]::OK, [System.Windows.MessageBoxImage]::Error)
    }
})

$BtnDlRestoreAutoexec.Add_Click({
    if (Test-DeadlockProcessRunning) {
        [System.Windows.MessageBox]::Show("Feche o Deadlock antes de restaurar o backup!", "Feche o Deadlock Primeiro", [System.Windows.MessageBoxButton]::OK, [System.Windows.MessageBoxImage]::Warning)
        return
    }
    try {
        $dl = $global:DiagnosticState.Deadlock
        if ($dl -and (Test-Path -LiteralPath $dl.AutoexecBak)) {
            Copy-Item -LiteralPath $dl.AutoexecBak -Destination $dl.AutoexecPath -Force
            Update-DeadlockOptimizerTab
            [System.Windows.MessageBox]::Show("Arquivo autoexec.cfg original restaurado com sucesso!", "Backup Restaurado", [System.Windows.MessageBoxButton]::OK, [System.Windows.MessageBoxImage]::Information)
        }
    } catch {
        [System.Windows.MessageBox]::Show("Erro ao restaurar autoexec.cfg: $_", "Erro", [System.Windows.MessageBoxButton]::OK, [System.Windows.MessageBoxImage]::Error)
    }
})

$BtnDlApplyVideo.Add_Click({
    if (Test-DeadlockProcessRunning) {
        [System.Windows.MessageBox]::Show("Feche o Deadlock primeiro para que o Source 2 não sobrescreva o seu video.txt ao sair!", "Feche o Deadlock Primeiro", [System.Windows.MessageBoxButton]::OK, [System.Windows.MessageBoxImage]::Warning)
        return
    }
    try {
        $nVid = Invoke-DeadlockVideoPreset
        Update-DeadlockOptimizerTab
        [System.Windows.MessageBox]::Show("Preset Competitivo aplicado em $nVid arquivo(s) 'video.txt' da Steam (com backup .gameready.bak criado e sem Read-Only)!`n`nMotion Blur, V-Sync, Sombras pesadas, Bloom, Fog e SSAO desligados + Low Latency ativado.", "video.txt Otimizado", [System.Windows.MessageBoxButton]::OK, [System.Windows.MessageBoxImage]::Information)
    } catch {
        [System.Windows.MessageBox]::Show("Erro ao otimizar video.txt: $_", "Erro", [System.Windows.MessageBoxButton]::OK, [System.Windows.MessageBoxImage]::Error)
    }
})

$BtnDlRestoreVideo.Add_Click({
    if (Test-DeadlockProcessRunning) {
        [System.Windows.MessageBox]::Show("Feche o Deadlock antes de restaurar o backup do video.txt!", "Feche o Deadlock Primeiro", [System.Windows.MessageBoxButton]::OK, [System.Windows.MessageBoxImage]::Warning)
        return
    }
    try {
        $restored = 0
        foreach ($vf in @($global:DiagnosticState.Deadlock.VideoFiles)) {
            $bak = "$vf.gameready.bak"
            if (Test-Path -LiteralPath $bak) {
                Copy-Item -LiteralPath $bak -Destination $vf -Force
                $restored++
            }
        }
        Update-DeadlockOptimizerTab
        [System.Windows.MessageBox]::Show("Configuração de vídeo original restaurada em $restored conta(s) Steam!", "Backup Restaurado", [System.Windows.MessageBoxButton]::OK, [System.Windows.MessageBoxImage]::Information)
    } catch {
        [System.Windows.MessageBox]::Show("Erro ao restaurar video.txt: $_", "Erro", [System.Windows.MessageBoxButton]::OK, [System.Windows.MessageBoxImage]::Error)
    }
})

$BtnDlCleanCache.Add_Click({
    if (Test-DeadlockProcessRunning) {
        [System.Windows.MessageBox]::Show("Feche o Deadlock antes de limpar o ShaderCache e os arquivos .mdmp!", "Feche o Deadlock Primeiro", [System.Windows.MessageBoxButton]::OK, [System.Windows.MessageBoxImage]::Warning)
        return
    }
    try {
        $freed = Invoke-DeadlockCacheCleanup
        Update-DeadlockOptimizerTab
        [System.Windows.MessageBox]::Show("Limpeza concluída! $freed MB liberados em ShaderCache Source 2 (1422450) e Crash Dumps (.mdmp).", "Cache do Deadlock Limpo", [System.Windows.MessageBoxButton]::OK, [System.Windows.MessageBoxImage]::Information)
    } catch {
        [System.Windows.MessageBox]::Show("Erro ao limpar caches do Deadlock: $_", "Erro", [System.Windows.MessageBoxButton]::OK, [System.Windows.MessageBoxImage]::Error)
    }
})

$BtnDlOpenFolder.Add_Click({
    $dl = $global:DiagnosticState.Deadlock
    if ($dl -and $dl.CfgDir -and (Test-Path $dl.CfgDir)) {
        Start-Process explorer.exe -ArgumentList "`"$($dl.CfgDir)`""
    }
})

$BtnDlCopyLaunch.Add_Click({
    try {
        $opts = $global:DiagnosticState.Deadlock.LaunchOptions
        Set-Clipboard -Value $opts
        [System.Windows.MessageBox]::Show(
            "Copiado para a área de transferência:`n`n$opts`n`nComo colar na Steam:`n1. Clique com o botão direito em 'Deadlock' na Biblioteca Steam -> Propriedades`n2. Em 'Geral -> Opções de Inicialização', cole (Ctrl+V) o comando acima!",
            "Opções de Inicialização Copiadas",
            [System.Windows.MessageBoxButton]::OK,
            [System.Windows.MessageBoxImage]::Information
        )
    } catch {
        [System.Windows.MessageBox]::Show("Erro ao copiar opções de inicialização: $_", "Erro", [System.Windows.MessageBoxButton]::OK, [System.Windows.MessageBoxImage]::Error)
    }
})

$BtnDlOptimizeAll.Add_Click({
    if (Test-DeadlockProcessRunning) {
        [System.Windows.MessageBox]::Show("Feche o Deadlock primeiro para aplicar todas as 5 otimizações Source 2 com segurança!", "Feche o Deadlock Primeiro", [System.Windows.MessageBoxButton]::OK, [System.Windows.MessageBoxImage]::Warning)
        return
    }
    $opts = $global:DiagnosticState.Deadlock.LaunchOptions
    $confirm = [System.Windows.MessageBox]::Show(
        "Deseja aplicar o Pacote Competitivo Completo para DEADLOCK (Source 2) agora?`n`n1. GPU de Alto Desempenho & Prioridade Alta p/ '$($global:DiagnosticState.Deadlock.ExeName)'`n2. Desativar FSO, High-DPI 1:1 e Xbox GameDVR`n3. Gerar 'citadel\cfg\autoexec.cfg' competitivo (com backup)`n4. Otimizar 'video.txt' tirando Motion Blur/Sombras/Bloom + Low Latency`n5. Limpar ShaderCache 1422450 antigo e dumps (.mdmp) + copiar Launch Options",
        "Confirmar Otimização Completa — DEADLOCK",
        [System.Windows.MessageBoxButton]::YesNo,
        [System.Windows.MessageBoxImage]::Question
    )
    if ($confirm -ne [System.Windows.MessageBoxResult]::Yes) { return }

    try {
        Invoke-DeadlockGpuCpuOptimization
        Invoke-DeadlockInputOptimization
        Invoke-DeadlockAutoexecPreset
        $nVid = Invoke-DeadlockVideoPreset
        $freed = Invoke-DeadlockCacheCleanup
        Set-Clipboard -Value $opts -ErrorAction SilentlyContinue
        Update-DeadlockOptimizerTab
        [System.Windows.MessageBox]::Show(
            "DEADLOCK 100% OTIMIZADO PARA COMPETITIVO!`n`n✅ GPU Dedicada & CPU High Priority vinculadas`n✅ Tracking 1:1 sem FSO e sem GameDVR`n✅ autoexec.cfg Source 2 gerado com backup`n✅ video.txt otimizado em $nVid conta(s) Steam`n✅ $freed MB limpos de ShaderCache e dumps`n📋 Opções Steam copiadas no Ctrl+V: $opts",
            "Otimização Completa — DEADLOCK",
            [System.Windows.MessageBoxButton]::OK,
            [System.Windows.MessageBoxImage]::Information
        )
    } catch {
        [System.Windows.MessageBox]::Show("Erro durante a otimização completa do Deadlock: $_", "Erro", [System.Windows.MessageBoxButton]::OK, [System.Windows.MessageBoxImage]::Error)
    }
})

# Button: Criar Ponto de Restauração do Windows
$BtnRestauracao.Add_Click({
    try {
        $confirm = [System.Windows.MessageBox]::Show(
            "Deseja criar um Ponto de Restauração do Windows agora?`n`nIsso cria uma imagem segura do sistema para você poder reverter qualquer alteração com total segurança.",
            "Ponto de Restauração",
            [System.Windows.MessageBoxButton]::YesNo,
            [System.Windows.MessageBoxImage]::Question
        )
        if ($confirm -eq [System.Windows.MessageBoxResult]::Yes) {
            Enable-ComputerRestore -Drive "C:\" -ErrorAction SilentlyContinue
            Checkpoint-Computer -Description "GameReady Doctor Backup" -RestorePointType "MODIFY_SETTINGS" -ErrorAction Stop
            [System.Windows.MessageBox]::Show("Ponto de Restauração criado com sucesso no Windows!", "Backup Seguro", [System.Windows.MessageBoxButton]::OK, [System.Windows.MessageBoxImage]::Information)
        }
    } catch {
        [System.Windows.MessageBox]::Show("Não foi possível criar o Ponto de Restauração: $_`n`nVerifique se a 'Proteção do Sistema' está ativada nas propriedades do Windows.", "Aviso", [System.Windows.MessageBoxButton]::OK, [System.Windows.MessageBoxImage]::Warning)
    }
})

# Button: Gerar Laudo Técnico do PC (HTML / PDF)
$BtnLaudo.Add_Click({
    try {
        $diag = $global:DiagnosticState
        $dateStr = Get-Date -Format 'dd/MM/yyyy HH:mm:ss'
        $compName = $env:COMPUTERNAME
        $userName = $env:USERNAME
        $osCaption = (Get-CimInstance Win32_OperatingSystem -ErrorAction SilentlyContinue).Caption

        $rebarStatus = if ($diag.Rebar) { "ATIVADO ($($diag.BarTotal) MiB)" } else { "DESATIVADO" }
        $vbsStatus = if (-not $diag.VBS) { "DESATIVADO (Otimizado)" } else { "ATIVADO (Penalidade CPU)" }
        $ramStatus = "$($diag.RAM.Cap) GB @ $($diag.RAM.Speed) MHz " + (if ($diag.RAM.Dual) { "(Dual Channel)" } else { "(Single Channel)" })
        $powerStatus = if ($diag.Power) { "Desempenho Máximo" } else { "Equilibrado / Padrão" }
        $storageStatus = "$($diag.Storage.Model) ($($diag.Storage.DriveType)) - $($diag.Storage.FreeGB) GB livres ($($diag.Storage.PercentFree)%)"
        $monitorStatus = "$($diag.Monitor.CurrentHz) Hz ($($diag.Monitor.ResX)x$($diag.Monitor.ResY))" + (if ($diag.Monitor.IsThrottled) { " [Gargalo: suporta $($diag.Monitor.MaxHz) Hz]" } else { " [Taxa Máxima]" })
        $gameModeStatus = if ($diag.GameMode) { "Ativado" } else { "Desativado" }
        $mouseStatus = if ($diag.MouseAccelOff) { "Desativada (Mira 1:1)" } else { "Ativada (Ponteiro Acelerado)" }
        $tempStatus = if ($diag.Gpu.Temp) { "$($diag.Gpu.Temp) °C" } else { "N/A" }
        $tpmStatus = if ($diag.Vanguard.Tpm) { "Ativo (TPM 2.0)" } else { "Desativado / Não Detectado" }
        $secBootStatus = if ($diag.Vanguard.SecureBoot) { "Ativado (UEFI)" } else { "Desativado" }
        $vgcStatus = if (-not $diag.Vanguard.VgcInstalled) { "Não Instalado" } elseif ($diag.Vanguard.VgcAuto) { "Automático (Correto)" } else { "Manual / Parado (Incorreto)" }
        $integStatus = if (-not $diag.Vanguard.TestSigning -and -not $diag.Vanguard.NoIntegrity) { "100% Conforme" } else { "Testsigning Ativo (Risco de VAN 128)" }
        $nagleStatus = if ($diag.Network.NagleDisabled) { "Desativado (Zero Delay)" } else { "Padrão (Buffer Ativo)" }
        $throttleStatus = if ($diag.Network.ThrottlingDisabled) { "Liberado (Máximo)" } else { "Limitado (10 pct/ms)" }
        $netDnsStatus = $diag.Network.DnsType
        $netAdapterName = $diag.Network.AdapterName
        $gpuDrvVer = if ($diag.Gpu.DriverVersion) { $diag.Gpu.DriverVersion } else { "N/A" }
        $runtimesStatus = if ($diag.Setup -and $diag.Setup.RuntimesComplete) { "Instalados (VC++ x64/x86 OK)" } else { "Pendente (Instalar na aba Pós-Formatação)" }

        $lolSectionHtml = ""
        if ($diag.LoL -and $diag.LoL.Installed) {
            $lolGpuBadge = if ($diag.LoL.GpuCpuOk) { "<span class='badge badge-success'>GPU Máx + CPU Alta</span>" } else { "<span class='badge badge-warning'>Prioridade Padrão</span>" }
            $lolInpBadge = if ($diag.LoL.InputOk) { "<span class='badge badge-success'>Zero Input Lag</span>" } else { "<span class='badge badge-warning'>FSO / DVR Ativos</span>" }
            $lolCfgBadge = if ($diag.LoL.CfgOk) { "<span class='badge badge-success'>Preset Pro-Play</span>" } else { "<span class='badge badge-warning'>$($diag.LoL.WindowModeLabel)</span>" }
            $lolCliBadge = if ($diag.LoL.ClientOk) { "<span class='badge badge-success'>Modo Ultra-Leve</span>" } else { "<span class='badge badge-warning'>CEF em Fundo</span>" }
            $lolSectionHtml = @"
        <div class="section-title">⚔️ Auditoria Competitiva — League of Legends ($($diag.LoL.Region))</div>
        <table>
            <tr><th width="35%">Camada Auditada</th><th width="25%">Status</th><th>Detalhamento Técnico</th></tr>
            <tr><td><b>Diretório Detectado</b></td><td><span class="badge badge-success">Instalado</span></td><td>$($diag.LoL.Path)</td></tr>
            <tr><td><b>Prioridade de CPU &amp; GPU Dedicada</b></td><td>$lolGpuBadge</td><td>Agendamento DirectX High Performance e CpuPriorityClass=3 nas lutas 5v5.</td></tr>
            <tr><td><b>Latência de Clique (FSO / DPI / DVR)</b></td><td>$lolInpBadge</td><td>Desativação de Fullscreen Optimizations, High-DPI nativo e GameDVR Off.</td></tr>
            <tr><td><b>Configuração Gráfica (game.cfg)</b></td><td>$lolCfgBadge</td><td>Tela Cheia Exclusiva, Sombras Desligadas, EyeCandy Off e V-Sync Off.</td></tr>
            <tr><td><b>Consumo do League Client (CEF)</b></td><td>$lolCliBadge</td><td>Modo de Baixa Especificação e fechamento automático do cliente durante a partida.</td></tr>
        </table>
"@
        }

        $valSectionHtml = ""
        if ($diag.Valorant -and $diag.Valorant.Installed) {
            $valGpuBadge = if ($diag.Valorant.GpuCpuOk) { "<span class='badge badge-success'>GPU Máx + CPU Alta</span>" } else { "<span class='badge badge-warning'>Prioridade Padrão</span>" }
            $valInpBadge = if ($diag.Valorant.InputOk) { "<span class='badge badge-success'>Mira Pura 1:1</span>" } else { "<span class='badge badge-warning'>FSO / DVR Ativos</span>" }
            $valIniBadge = if ($diag.Valorant.IniOk) { "<span class='badge badge-success'>Preset Radiante</span>" } else { "<span class='badge badge-warning'>Padrão</span>" }
            $valVgcBadge = if ($diag.Valorant.VanguardOk) { "<span class='badge badge-success'>VGC Auto + CEF Leve</span>" } else { "<span class='badge badge-warning'>Ajuste Disponível</span>" }
            $valSectionHtml = @"
        <div class="section-title">🎯 Auditoria Competitiva — VALORANT (128-Tick)</div>
        <table>
            <tr><th width="35%">Camada Auditada</th><th width="25%">Status</th><th>Detalhamento Técnico</th></tr>
            <tr><td><b>Diretório Detectado</b></td><td><span class="badge badge-success">Instalado</span></td><td>$($diag.Valorant.LiveDir)</td></tr>
            <tr><td><b>Prioridade CPU &amp; GPU (Shipping.exe)</b></td><td>$valGpuBadge</td><td>DirectX High Performance e CpuPriorityClass=3 no binário Unreal Engine.</td></tr>
            <tr><td><b>Mira 1:1 (Sem FSO / High-DPI / DVR)</b></td><td>$valInpBadge</td><td>Bypass de Fullscreen Optimizations, High-DPI nativo e GameDVR Off.</td></tr>
            <tr><td><b>ScalabilityGroups (GameUserSettings.ini)</b></td><td>$valIniBadge</td><td>Sombras/Pós-Proc/Efeitos em 0, Escala 100%, V-Sync Off e Tela Cheia Exclusiva.</td></tr>
            <tr><td><b>Riot Vanguard &amp; RiotClient CEF</b></td><td>$valVgcBadge</td><td>Serviço vgc Automático e RiotClientUxRender em prioridade reduzida.</td></tr>
        </table>
"@
        }

        $dlSectionHtml = ""
        if ($diag.Deadlock -and $diag.Deadlock.Installed) {
            $dlGpuBadge = if ($diag.Deadlock.GpuCpuOk) { "<span class='badge badge-success'>GPU Máx + CPU Alta</span>" } else { "<span class='badge badge-warning'>Prioridade Padrão</span>" }
            $dlInpBadge = if ($diag.Deadlock.InputOk) { "<span class='badge badge-success'>Zero Input Lag</span>" } else { "<span class='badge badge-warning'>FSO / DVR Ativos</span>" }
            $dlAeBadge = if ($diag.Deadlock.AutoexecOk) { "<span class='badge badge-success'>autoexec.cfg Ativo</span>" } else { "<span class='badge badge-warning'>Ausente / Padrão</span>" }
            $dlVidBadge = if ($diag.Deadlock.VideoOk) { "<span class='badge badge-success'>Preset Competitivo</span>" } else { "<span class='badge badge-warning'>Motion Blur / Efeitos</span>" }
            $dlSectionHtml = @"
        <div class="section-title">🔮 Auditoria Competitiva — DEADLOCK (Valve Source 2)</div>
        <table>
            <tr><th width="35%">Camada Auditada</th><th width="25%">Status</th><th>Detalhamento Técnico</th></tr>
            <tr><td><b>Diretório Steam Detectado</b></td><td><span class="badge badge-success">Instalado</span></td><td>$($diag.Deadlock.DeadlockRoot)</td></tr>
            <tr><td><b>Prioridade Source 2 &amp; GPU Dedicada</b></td><td>$dlGpuBadge</td><td>DirectX High Performance e CpuPriorityClass=3 em $($diag.Deadlock.ExeName).</td></tr>
            <tr><td><b>Tracking 1:1 (Sem FSO / High-DPI / DVR)</b></td><td>$dlInpBadge</td><td>Bypass de Fullscreen Optimizations, escala High-DPI e GameDVR Off.</td></tr>
            <tr><td><b>Perfil Source 2 (autoexec.cfg)</b></td><td>$dlAeBadge</td><td>fps_max 0, low_latency_sleep, rate 786432 e cl_interp_ratio 1.</td></tr>
            <tr><td><b>Vídeo Competitivo (video.txt)</b></td><td>$dlVidBadge</td><td>Motion Blur Off, V-Sync Off, Sombras/Fog/Bloom Off e Low Latency (Reflex) ativo.</td></tr>
        </table>
"@
        }

        $specRowsHtml = ""
        if ($diag.SpecDiagnostics) {
            foreach ($sd in $diag.SpecDiagnostics) {
                $sClass = if ($sd.IsOk) { "badge-success" } else { "badge-warning" }
                $specRowsHtml += "<tr><td><b>$($sd.Title)</b><br/><span style='color:#94A3B8;font-size:11px;'>$($sd.Subtitle)</span></td><td><span class='badge $sClass'>$($sd.BadgeText)</span></td><td>$($sd.Desc)</td></tr>`n"
            }
        }

        $fpsRowsHtml = ""
        if ($diag.FpsEstimates) {
            foreach ($fe in $diag.FpsEstimates) {
                $bClass = if ($fe.Fps1080 -ge 60) { "badge-success" } elseif ($fe.Fps1080 -ge 30) { "badge-warning" } else { "badge-danger" }
                $fpsRowsHtml += "<tr><td><b>$($fe.Name)</b><br/><span style='color:#94A3B8;font-size:11px;'>$($fe.Preset)</span></td><td><b>~$($fe.Fps1080) FPS</b> (1% Low: ~$($fe.Fps1Low))</td><td>~$($fe.Fps1440) FPS</td><td><span class='badge $bClass'>$($fe.TierText)</span></td></tr>`n"
            }
        }

        $html = @"
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <title>Laudo Técnico de Hardware &amp; Auditoria Gamer - $compName</title>
    <style>
        body { font-family: 'Segoe UI', Arial, sans-serif; background-color: #0F111A; color: #ECEFF4; margin: 0; padding: 30px; }
        .container { max-width: 900px; margin: 0 auto; background: #1E2235; padding: 35px; border-radius: 14px; box-shadow: 0 8px 24px rgba(0,0,0,0.5); }
        .header { display: flex; justify-content: space-between; align-items: center; border-bottom: 2px solid #334155; padding-bottom: 20px; margin-bottom: 25px; }
        h1 { margin: 0; font-size: 24px; color: #38BDF8; }
        .sub { color: #94A3B8; font-size: 13px; margin-top: 5px; }
        .print-btn { background: #10B981; color: #042F2E; border: none; padding: 10px 20px; font-weight: bold; font-size: 14px; border-radius: 8px; cursor: pointer; }
        .section-title { font-size: 17px; font-weight: bold; color: #38BDF8; margin-top: 25px; margin-bottom: 12px; border-left: 4px solid #38BDF8; padding-left: 10px; }
        table { width: 100%; border-collapse: collapse; margin-bottom: 20px; }
        th, td { padding: 12px 14px; text-align: left; border-bottom: 1px solid #334155; font-size: 13px; }
        th { background: #2A3048; color: #F8FAFC; }
        .badge { display: inline-block; padding: 4px 10px; border-radius: 6px; font-weight: bold; font-size: 11px; }
        .badge-success { background: #065F46; color: #34D399; }
        .badge-warning { background: #78350F; color: #FCD34D; }
        .badge-danger { background: #7F1D1D; color: #FCA5A5; }
        .footer { margin-top: 35px; padding-top: 20px; border-top: 1px solid #334155; text-align: center; color: #64748B; font-size: 12px; }
        @media print {
            body { background: white; color: #1E293B; padding: 0; }
            .container { background: white; box-shadow: none; padding: 15px; max-width: 100%; }
            .print-btn { display: none; }
            h1 { color: #0284C7; }
            th { background: #F1F5F9; color: #0F172A; }
            th, td { border-bottom: 1px solid #E2E8F0; }
            .badge-success { background: #DCFCE7; color: #166534; }
            .badge-warning { background: #FEF3C7; color: #92400E; }
            .badge-danger { background: #FEE2E2; color: #991B1B; }
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="header">
            <div>
                <h1>⚡ Laudo Técnico de Otimização e Hardware</h1>
                <div class="sub">Auditoria Profissional GameReady PC Doctor | Técnico: Gabriel Lopes</div>
            </div>
            <button class="print-btn" onclick="window.print()">🖨️ Imprimir / Salvar em PDF</button>
        </div>

        <div class="section-title">💻 Identificação do Equipamento</div>
        <table>
            <tr><th width="30%">Computador / Host</th><td>$compName</td></tr>
            <tr><th>Usuário</th><td>$userName</td></tr>
            <tr><th>Sistema Operacional</th><td>$osCaption</td></tr>
            <tr><th>Data da Auditoria</th><td>$dateStr</td></tr>
        </table>

        <div class="section-title">⚙️ Inventário de Hardware</div>
        <table>
            <tr><th width="30%">Processador (CPU)</th><td>$($diag.Cpu.Name) ($($diag.Cpu.Cores) Núcleos / $($diag.Cpu.Threads) Threads)</td></tr>
            <tr><th>Placa de Vídeo (GPU)</th><td>$($diag.Gpu.Name) (Driver: $gpuDrvVer | Temp em Repouso: $tempStatus)</td></tr>
            <tr><th>Placa-Mãe</th><td>$($diag.Motherboard)</td></tr>
            <tr><th>Memória RAM</th><td>$ramStatus</td></tr>
            <tr><th>Disco do Sistema (C:)</th><td>$storageStatus</td></tr>
            <tr><th>Monitor &amp; Resolução</th><td>$monitorStatus</td></tr>
            <tr><th>Runtimes de Jogos (VC++)</th><td>$runtimesStatus</td></tr>
        </table>

        <div class="section-title">📊 Auditoria dos 7 Pilares de Performance</div>
        <table>
            <tr>
                <th width="35%">Item Auditado</th>
                <th width="25%">Status</th>
                <th>Diagnóstico Técnico</th>
            </tr>
            <tr>
                <td><b>Resizable BAR / AMD SAM</b></td>
                <td><span class="badge $(if ($diag.Rebar) { 'badge-success' } else { 'badge-danger' })">$rebarStatus</span></td>
                <td>$(if ($diag.Rebar) { 'Acesso direto à VRAM liberado sem gargalo.' } else { 'VRAM limitada a blocos de 256MB. Ativar na BIOS.' })</td>
            </tr>
            <tr>
                <td><b>Isolamento de Núcleo (VBS)</b></td>
                <td><span class="badge $(if (-not $diag.VBS) { 'badge-success' } else { 'badge-warning' })">$vbsStatus</span></td>
                <td>$(if (-not $diag.VBS) { 'Sem sobrecarga de virtualização na CPU.' } else { 'Camada de virtualização consumindo de 3% a 8% da CPU.' })</td>
            </tr>
            <tr>
                <td><b>Memória RAM (Canais &amp; Velocidade)</b></td>
                <td><span class="badge $(if ($diag.RAM.Dual -and $diag.RAM.Speed -ge 3000) { 'badge-success' } else { 'badge-warning' })">$(if ($diag.RAM.Dual) { 'Dual Channel' } else { 'Single Channel' })</span></td>
                <td>$ramStatus</td>
            </tr>
            <tr>
                <td><b>Plano de Energia</b></td>
                <td><span class="badge $(if ($diag.Power) { 'badge-success' } else { 'badge-warning' })">$powerStatus</span></td>
                <td>$(if ($diag.Power) { 'Clocks sem atraso de transição.' } else { 'Plano com economia de energia ativa.' })</td>
            </tr>
            <tr>
                <td><b>Caches de Shaders do SSD</b></td>
                <td><span class="badge $(if ($diag.JunkMB -lt 5000) { 'badge-success' } else { 'badge-danger' })">$($diag.JunkMB) MB</span></td>
                <td>$(if ($diag.JunkMB -lt 5000) { 'SSD limpo sem acúmulo excessivo.' } else { 'Recomendada limpeza de shaders obsoletos.' })</td>
            </tr>
            <tr>
                <td><b>Taxa de Atualização do Monitor</b></td>
                <td><span class="badge $(if (-not $diag.Monitor.IsThrottled) { 'badge-success' } else { 'badge-danger' })">$($diag.Monitor.CurrentHz) Hz</span></td>
                <td>$(if (-not $diag.Monitor.IsThrottled) { 'Taxa máxima configurada.' } else { 'Monitor de ' + $diag.Monitor.MaxHz + ' Hz travado em 60 Hz.' })</td>
            </tr>
            <tr>
                <td><b>Modo de Jogo &amp; Precisão do Mouse</b></td>
                <td><span class="badge $(if ($diag.GameMode -and $diag.MouseAccelOff) { 'badge-success' } else { 'badge-warning' })">$(if ($diag.GameMode -and $diag.MouseAccelOff) { 'Otimizado' } else { 'Pendente' })</span></td>
                <td>Modo de Jogo: $gameModeStatus | Aceleração: $mouseStatus</td>
            </tr>
            <tr>
                <td><b>Aplicativos na Inicialização</b></td>
                <td><span class="badge $(if ($diag.Startup.Enabled -le 7) { 'badge-success' } else { 'badge-warning' })">$($diag.Startup.Enabled) Habilitados</span></td>
                <td>$($diag.Startup.Enabled) programas ativos no boot e $($diag.Startup.Disabled) desabilitados (Total: $($diag.Startup.Total)).</td>
            </tr>
        </table>

        <div class="section-title">🛡️ Auditoria Riot Vanguard &amp; Anti-Cheat (Valorant / LoL)</div>
        <table>
            <tr>
                <th width="35%">Requisito Vanguard</th>
                <th width="25%">Status</th>
                <th>Diagnóstico Técnico</th>
            </tr>
            <tr>
                <td><b>Módulo TPM 2.0 (Erro VAN 9001)</b></td>
                <td><span class="badge $(if ($diag.Vanguard.Tpm) { 'badge-success' } else { 'badge-danger' })">$tpmStatus</span></td>
                <td>$(if ($diag.Vanguard.Tpm) { 'Módulo de segurança fTPM/PTT ativo na BIOS.' } else { 'Requer ativação do fTPM (AMD) ou PTT (Intel) na BIOS.' })</td>
            </tr>
            <tr>
                <td><b>Secure Boot UEFI (Erro VAN 9003)</b></td>
                <td><span class="badge $(if ($diag.Vanguard.SecureBoot) { 'badge-success' } else { 'badge-danger' })">$secBootStatus</span></td>
                <td>$(if ($diag.Vanguard.SecureBoot) { 'Inicialização Segura ativa em modo UEFI.' } else { 'Requer desativar CSM e ativar Secure Boot na BIOS.' })</td>
            </tr>
            <tr>
                <td><b>Serviço VGC (Erro VAN 1067 / 84)</b></td>
                <td><span class="badge $(if ($diag.Vanguard.VgcAuto) { 'badge-success' } elseif (-not $diag.Vanguard.VgcInstalled) { 'badge-warning' } else { 'badge-danger' })">$vgcStatus</span></td>
                <td>$(if ($diag.Vanguard.VgcAuto) { 'Serviço configurado para iniciar automaticamente.' } elseif (-not $diag.Vanguard.VgcInstalled) { 'Riot Vanguard não instalado no sistema.' } else { 'Serviço em modo Manual causa desconexões VAN 1067.' })</td>
            </tr>
            <tr>
                <td><b>Integridade de Drivers (Erro VAN 128)</b></td>
                <td><span class="badge $(if (-not $diag.Vanguard.TestSigning -and -not $diag.Vanguard.NoIntegrity) { 'badge-success' } else { 'badge-danger' })">$integStatus</span></td>
                <td>$(if (-not $diag.Vanguard.TestSigning -and -not $diag.Vanguard.NoIntegrity) { 'Modo de testes desligado e assinatura de drivers ativa.' } else { 'Modo Testsigning ativo impede a inicialização do anti-cheat.' })</td>
            </tr>
        </table>

        $lolSectionHtml
        $valSectionHtml
        $dlSectionHtml

        <div class="section-title">🧬 Diagnóstico Sob Medida por Peça &amp; Sistema Operacional</div>
        <table>
            <tr>
                <th width="35%">Componente / Subsistema</th>
                <th width="25%">Status</th>
                <th>Análise &amp; Recomendação</th>
            </tr>
            $specRowsHtml
        </table>

        <div class="section-title">🌐 Auditoria de Rede, Ping &amp; Conexão Gamer</div>
        <table>
            <tr>
                <th width="35%">Parâmetro de Rede</th>
                <th width="25%">Status</th>
                <th>Diagnóstico Técnico</th>
            </tr>
            <tr>
                <td><b>Algoritmo de Nagle (TcpAckFrequency)</b></td>
                <td><span class="badge $(if ($diag.Network.NagleDisabled) { 'badge-success' } else { 'badge-warning' })">$nagleStatus</span></td>
                <td>$(if ($diag.Network.NagleDisabled) { 'Pacotes TCP transmitidos instantaneamente sem retenção.' } else { 'O Windows agrupa pequenos pacotes, gerando latência adicional.' })</td>
            </tr>
            <tr>
                <td><b>Network Throttling Index</b></td>
                <td><span class="badge $(if ($diag.Network.ThrottlingDisabled) { 'badge-success' } else { 'badge-warning' })">$throttleStatus</span></td>
                <td>$(if ($diag.Network.ThrottlingDisabled) { 'Tráfego de rede irrestrito sem economia de CPU.' } else { 'Windows limitando fluxo de pacotes não-multimídia.' })</td>
            </tr>
            <tr>
                <td><b>Servidores DNS em Uso</b></td>
                <td><span class="badge $(if ($diag.Network.IsDnsOptimized) { 'badge-success' } else { 'badge-warning' })">$netDnsStatus</span></td>
                <td>$($diag.Network.DnsServers)</td>
            </tr>
            <tr>
                <td><b>Adaptador de Rede Ativo</b></td>
                <td><span class="badge badge-success">Conectado</span></td>
                <td>$netAdapterName</td>
            </tr>
        </table>

        <div class="section-title">🎯 Estimativa de Desempenho em Jogos (1080p Full HD &amp; 1440p Quad HD)</div>
        <table>
            <tr>
                <th width="35%">Jogo &amp; Preset Gráfico</th>
                <th width="25%">Média 1080p (Full HD)</th>
                <th width="18%">Média 1440p</th>
                <th>Classificação</th>
            </tr>
            $fpsRowsHtml
        </table>

        <div class="footer">
            Laudo gerado automaticamente pelo GameReady PC Doctor. Desenvolvido por Gabriel Lopes.
        </div>
    </div>
</body>
</html>
"@

        $reportPath = Join-Path $env:TEMP "Laudo_Tecnico_PC_$($compName)_$((Get-Date).ToString('yyyyMMdd_HHmmss')).html"
        $html | Out-File -FilePath $reportPath -Encoding utf8
        Start-Process $reportPath
        [System.Windows.MessageBox]::Show(
            "Laudo Técnico gerado com sucesso e aberto no seu navegador!`n`nArquivo salvo em:`n$reportPath`n`nVocê pode imprimi-lo ou salvá-lo em PDF diretamente pelo navegador.",
            "Laudo Técnico Gerado",
            [System.Windows.MessageBoxButton]::OK,
            [System.Windows.MessageBoxImage]::Information
        )
    } catch {
        [System.Windows.MessageBox]::Show("Erro ao gerar o laudo técnico: $_", "Erro", [System.Windows.MessageBoxButton]::OK, [System.Windows.MessageBoxImage]::Error)
    }
})

# Initial Scan on launch
$window.Add_Loaded({
    Run-AuditScan
})

# Prompt to restart only when closing the program if any optimization requested a reboot
$window.Add_Closing({
    param($sender, $e)
    if (-not $global:PendingRestart) { return }

    $maxItems = 8
    $shownActions = $global:PendingRestartActions | Select-Object -First $maxItems
    $bulletList = ($shownActions | ForEach-Object { "• $_" }) -join "`n"
    if ($global:PendingRestartActions.Count -gt $maxItems) {
        $remaining = $global:PendingRestartActions.Count - $maxItems
        $bulletList += "`n• + $remaining alteração(ões)"
    }

    $msg = "Você aplicou otimizações que requerem reinicialização para entrar em vigor com efeito total:`n`n$bulletList`n`nDeseja REINICIAR o computador agora ao fechar o GameReady PC Doctor?"
    $choice = [System.Windows.MessageBox]::Show(
        $msg,
        "Reiniciar ao Fechar?",
        [System.Windows.MessageBoxButton]::YesNoCancel,
        [System.Windows.MessageBoxImage]::Question
    )

    if ($choice -eq [System.Windows.MessageBoxResult]::Yes) {
        $global:RestartOnExitConfirmed = $true
    } elseif ($choice -eq [System.Windows.MessageBoxResult]::No) {
        $global:RestartOnExitConfirmed = $false
    } else {
        $e.Cancel = $true
    }
})

# Display Window
$window.ShowDialog() | Out-Null

if ($global:RestartOnExitConfirmed) {
    Restart-Computer -Force
}
