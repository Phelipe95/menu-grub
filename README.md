<div align="center">

# ❄️ Menu GRUB

### Edição Iglu

**Um pinguim sério, uma maçã e um dragão lá fora. Segunda-feira normal.**

![Prévia do Menu GRUB](preview/preview.jpg)

![GRUB 2](https://img.shields.io/badge/GRUB-2-1e5a82?style=for-the-badge)
![Ubuntu e Debian](https://img.shields.io/badge/Ubuntu_e_Debian-16324a?style=for-the-badge&logo=ubuntu&logoColor=white)
![Resolução](https://img.shields.io/badge/1920x1080-00b87a?style=for-the-badge)

`1 Preparar` → `2 Ajustar` → `3 Instalar` → `4 Reiniciar`

</div>

---

> [!WARNING]
> **No GRUB 2.14 (Ubuntu 26.04), o tema só abre depois do [ajuste do passo 2](#passo-2-ajustar-o-tema).** Sem ele, aparece `error: unrecognized number` e o menu fica sem o tema.

## 🎨 O tema

| O dono do iglu | O dragão | O android |
|:---:|:---:|:---:|
| <img src="preview/pinguim.jpg" width="250" alt="Pinguim sério segurando uma maçã"> | <img src="preview/dragao.jpg" width="250" alt="Dragão azul voando na aurora boreal"> | <img src="preview/android.jpg" width="250" alt="Robô verde andando no lago congelado"> |
| Sério, com uma maçã vermelha | Voando na aurora boreal | Passeando no lago congelado |

- **Menu à esquerda**, em branco, sobre a parede de gelo
- **Faixa azul** no item escolhido
- **Contador** com os segundos até iniciar sozinho
- **Teclas de atalho** no rodapé

> A prévia é uma simulação. No GRUB, alguns detalhes mudam: veja [Limitações](#limitações).

---

# 🚀 Instalação

## Passo 1: preparar

Baixe o tema:

```bash
git clone https://github.com/Phelipe95/menu-grub.git
cd menu-grub
```

Você precisa de Ubuntu ou Debian com GRUB 2, senha de administrador e as fontes DejaVu:

```bash
sudo apt install grub-common fonts-dejavu-core
```

**Tem o PinGRUB instalado?** Remova antes, porque a configuração dele tem prioridade e este tema não apareceria:

```bash
sudo ./desinstalar.sh   # na pasta do PinGRUB
```

**Para o menu aparecer ao ligar,** abra o arquivo de configuração:

```bash
sudo nano /etc/default/grub
```

Deixe estas linhas assim (o Ubuntu costuma esconder o menu):

```ini
GRUB_TIMEOUT_STYLE=menu
GRUB_TIMEOUT=10
GRUB_DISABLE_OS_PROBER=false
```

A última faz o GRUB procurar o Windows. Salve com <kbd>Ctrl</kbd>+<kbd>O</kbd>, <kbd>Enter</kbd> e saia com <kbd>Ctrl</kbd>+<kbd>X</kbd>.

## Passo 2: ajustar o tema

Na pasta do tema, rode uma única vez:

```bash
sed -i -E 's/([0-9])\.[0-9]+%/\1%/' theme/theme.txt
```

Isso troca posições como `4.7%` por `4%`, porque o GRUB 2.14 não aceita casas decimais.

## Passo 3: instalar

```bash
chmod +x install.sh uninstall.sh
sudo ./install.sh
```

No fim, deve aparecer:

```text
Tema instalado. Reinicie para ver. Para remover: sudo ./uninstall.sh
```

<details>
<summary>O que o instalador faz?</summary>

<br>

1. Copia o tema para `/boot/grub/themes/menu-grub/`
2. Gera as fontes no formato do GRUB
3. Guarda uma cópia de `/etc/default/grub`, com data e hora no nome
4. Define o tema e a resolução nesse arquivo
5. Roda o `update-grub`

</details>

## Passo 4: reiniciar

```bash
reboot
```

| Tecla | Ação |
|:---:|---|
| <kbd>↑</kbd> <kbd>↓</kbd> | Escolher o sistema |
| <kbd>Enter</kbd> | Iniciar |
| <kbd>E</kbd> | Editar o item, só para esta vez |
| <kbd>C</kbd> | Abrir o console do GRUB |

> [!IMPORTANT]
> **Usa Windows com BitLocker?** Tenha a chave de recuperação no celular antes de abrir o Windows pelo GRUB, porque ele pode pedi-la. Nada é apagado.

---

## Limitações

| Situação | O que acontece |
|---|---|
| **Secure Boot ligado** | O GRUB recusa as fontes do tema e usa a dele, de 16 pixels. O menu funciona, mas com letras pequenas |
| **Secure Boot desligado** | Título e menu aparecem no tamanho 20, menores que na prévia |
| **Barra do contador** | Fica sempre cheia. Quem mostra o tempo é o texto "Iniciando em X segundos" |
| **Faixa do item escolhido** | Aparece reta e sem o floco de neve da prévia |
| **Nomes compridos** | Podem ser cortados no fim, como em "Windows Boot Manager (em /dev/...)" |

> [!CAUTION]
> Não desligue o Secure Boot só por causa do tema. Com BitLocker, isso pode fazer o Windows pedir a chave de recuperação.

## 🩹 Se algo der errado

| O que aconteceu | Como resolver |
|---|---|
| `unrecognized number` ao ligar | Faça o passo 2 e rode `sudo ./install.sh` de novo |
| O menu não aparece | Confira o `GRUB_TIMEOUT_STYLE` do passo 1 e rode `sudo update-grub` |
| Outro tema continua aparecendo | Veja se há um `GRUB_THEME` em `/etc/default/grub.d/`, que tem prioridade |
| O Windows não está na lista | Confira o `GRUB_DISABLE_OS_PROBER` do passo 1 e rode `sudo update-grub` |
| `Fontes DejaVu nao encontradas` | Rode `sudo apt install fonts-dejavu-core` |

## 🗑️ Remover

```bash
sudo ./uninstall.sh
```

Volta ao menu sem tema. As cópias `/etc/default/grub.bak-menu-grub-*` são mantidas.

## 📁 Estrutura

```text
menu-grub/
├── README.md        você está aqui
├── install.sh       instala o tema
├── uninstall.sh     remove o tema
├── preview/         imagens desta página
└── theme/
    ├── background.jpg   imagem de fundo
    ├── select_*.png     faixa do item escolhido
    ├── bar_*.png        barra do contador
    └── theme.txt        posições, cores e textos
```

---

<div align="center">

**Escolha logo. Ele não vai dividir a maçã. 🍎**

</div>
