# Calouros — Escape UTFPR 🧟

Jogo de **escape room** com temática de **análise combinatória** ambientado na UTFPR.  
Sobreviva ao surto zumbi respondendo questões de matemática!

## 🎮 Jogar Online

> **[▶ Clique aqui para jogar](https://SEU_USUARIO.github.io/ESCAPE_ROOM_WEB/)**  
> _(substitua `SEU_USUARIO` pelo seu usuário do GitHub)_

Funciona em **desktop**, **Android** e **iOS** diretamente no navegador — sem instalar nada.

---

## 🕹️ Como Jogar

| Ação | Teclado | Mobile |
|------|---------|--------|
| Avançar / Continuar | `Enter` / `Espaço` | Botão na tela |
| Responder (1–4) | Teclas `1` `2` `3` `4` | Tocar na alternativa |
| Ligar/desligar som | `M` | Botão `🔊` |
| Voltar ao menu | `ESC` | Botão Menu |

### Fases
| Fase | Cenário | Tema | Acertos para avançar |
|------|---------|------|----------------------|
| 1 | Sala de Aula | Princípio Fundamental da Contagem | 1 |
| 2 | Corredores do Campus | Permutação | 2 |
| 3 | Saída de Emergência | Arranjo | 2 |
| 4 | Laboratório de Informática | Combinação | 3 |
| 5 | Estacionamento — Fuga | Integração de conceitos | 4 |

Você tem **3 erros** por tentativa. Acumule derrotas e tente superar seu recorde!

---

## 📁 Estrutura do Projeto

```
ESCAPE_ROOM_WEB/
├── index.html              ← Jogo completo (HTML5 + Canvas + JS)
├── assets/
│   ├── imagens/            ← Fotos reais da UTFPR (.jpeg/.jpg)
│   ├── fontes/             ← Fontes customizadas (.ttf/.otf)
│   └── sons/               ← Áudios em .ogg e .wav
├── .github/workflows/
│   └── deploy.yml          ← Deploy automático no GitHub Pages
└── README.md
```

---

## 🚀 Publicar no GitHub Pages

### 1. Crie o repositório no GitHub
```bash
cd ESCAPE_ROOM_WEB
git init
git add .
git commit -m "feat: versão web do Escape UTFPR"
git branch -M main
git remote add origin https://github.com/SEU_USUARIO/ESCAPE_ROOM_WEB.git
git push -u origin main
```

### 2. Ative o GitHub Pages
1. Acesse **Settings → Pages** no seu repositório
2. Em **Source**, selecione **GitHub Actions**
3. O workflow `deploy.yml` vai publicar automaticamente a cada `git push`

Após alguns minutos, seu jogo estará disponível em:  
`https://SEU_USUARIO.github.io/ESCAPE_ROOM_WEB/`

---

## 🔊 Conversão de Áudio (MP3 → OGG)

Os arquivos `.mp3` precisam ser convertidos para `.ogg` para máxima compatibilidade com navegadores móveis.  
Use o script [`converter_audio.bat`](converter_audio.bat) ou converta manualmente com **ffmpeg**:

```bash
# Instale ffmpeg: https://ffmpeg.org/download.html
ffmpeg -i hbs.mp3       hbs.ogg
ffmpeg -i mystery.mp3   mystery.ogg
ffmpeg -i intensedoor.mp3 intensedoor.ogg
ffmpeg -i policesound.mp3 policesound.ogg
```

Ou use o site online gratuito: [cloudconvert.com/mp3-to-ogg](https://cloudconvert.com/mp3-to-ogg)

---

## 🛠️ Tecnologias

| Componente | Tecnologia |
|-----------|------------|
| Renderização | HTML5 Canvas 2D |
| Sprites | Desenhados em código (Canvas, port fiel do Python original) |
| Áudio | Web Audio API |
| Fontes | FontFace API |
| Save/Load | localStorage |
| Deploy | GitHub Actions + GitHub Pages |

---

## 📱 Compatibilidade

| Plataforma | Suporte |
|-----------|---------|
| Chrome / Edge (desktop) | ✅ Completo |
| Firefox (desktop) | ✅ Completo |
| Safari (desktop) | ✅ Completo |
| Android (Chrome) | ✅ Controles touch na tela |
| iOS Safari | ✅ Controles touch na tela |

---

## 👩‍💻 Desenvolvimento Original

Desenvolvido em **Python + Pygame** para a disciplina de Matemática Discreta da UTFPR.  
Esta versão web é uma portagem fiel para HTML5/JavaScript.

---

## 📄 Licença

Este projeto é de uso acadêmico. As fotos utilizadas são da UTFPR.
