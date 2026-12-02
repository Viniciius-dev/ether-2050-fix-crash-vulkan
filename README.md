# Ether 2050 — Correção de Crash Vulkan (`VkResult -10` / `0xC0000005`)

Correção comunitária para o fechamento repentino (crash) do **Ether 2050** (testado no cliente v1.0.111, Godot 4.7.2) em PCs Windows com **GPU integrada AMD Radeon(TM) Graphics** ou placas com pouca VRAM dedicada.

> **Resumo:** o jogo usa Vulkan (Forward+) por padrão no Windows. Em GPUs integradas AMD (com 768 MiB a 1 GB de VRAM dedicada e limite de 4096 alocações no Vulkan), o carregamento do mundo e dos efeitos esgota o limite de objetos/memória do Vulkan (`VkResult error -10` / `VK_ERROR_TOO_MANY_OBJECTS`) e causa um crash `0xC0000005`. Esta correção adiciona um `override.cfg` simples que muda o driver gráfico do jogo para **Direct3D 12**, mantendo o Forward+.

## Conteúdo do pacote

```text
.
├── instalar-correcao.bat   # Instalador automático
├── remover-correcao.bat    # Desinstala a correção (volta ao padrão)
├── override.cfg            # Configuração que força Direct3D 12
└── README.md
```

## Como instalar a correção

### Método 1 — Instalador automático (recomendado)

1. Baixe o pacote (**Code > Download ZIP** ou o `.zip` da aba Releases) e **extraia a pasta**.
2. Dentro da pasta extraída, dê um **duplo clique** em **`instalar-correcao.bat`**.
3. Ele procura o jogo automaticamente em:
   `%LOCALAPPDATA%\Programs\Ether 2050\game\`
   *(Se o seu jogo estiver em outro local, o script pede para você colar o caminho da pasta `game` onde fica o `Ether2050.exe`.)*
4. Quando aparecer **`[OK] Correcao instalada com sucesso`**, feche a janela e abra o **Ether 2050** normalmente pelo Launcher.

> **Observação:** na primeira vez que você abrir o jogo em Direct3D 12, o carregamento inicial pode demorar alguns segundos extras enquanto o cache de shaders é gerado.

### Método 2 — Instalação manual

1. Abra o Explorador de Arquivos e cole este caminho na barra de endereço:

   ```text
   %LOCALAPPDATA%\Programs\Ether 2050\game
   ```

2. Copie o arquivo `override.cfg` desta pasta para dentro da pasta `game` (ao lado do `Ether2050.exe`).
3. Abra o jogo normalmente pelo Launcher.

## Como confirmar se a correção está ativa

Depois de abrir o jogo uma vez, abra o log em:

```text
%APPDATA%\Godot\app_userdata\Ether 2050\logs\godot.log
```

Nas primeiras linhas deve aparecer algo como:

```text
D3D12 12_0 - Forward+ - Using Device #0: AMD - AMD Radeon(TM) Graphics
```

Se aparecer `D3D12 12_0 - Forward+`, a correção está funcionando.

## Como remover a correção

Dê um duplo clique em **`remover-correcao.bat`** (ou apague manualmente o `override.cfg` da pasta `game`). O jogo volta a usar Vulkan.

## Problemas comuns

- **O Windows avisou sobre o arquivo `.bat`:** é normal em arquivos baixados. Você pode abrir o `.bat` no Bloco de Notas para ver que ele só copia o `override.cfg` para a pasta do jogo.
- **Erro ao copiar o arquivo:** clique com o botão direito no `.bat` e escolha **Executar como administrador**.
- **O jogo atualizou e o bug voltou:** rode o `instalar-correcao.bat` de novo.
- **Continua dando crash:** abra uma *issue* aqui no repositório com o seu `godot.log`.

## Aviso

Correção feita pela comunidade, sem vínculo com os desenvolvedores do jogo. Use por sua conta e risco; para desfazer, use o `remover-correcao.bat`.
