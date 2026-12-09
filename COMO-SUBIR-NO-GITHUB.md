# Como subir este projeto no GitHub (passo a passo)

> Guia para iniciante. Faça uma vez com calma; na próxima já sai de cor.

## 1. Ter conta e Git

- Conta no GitHub: https://github.com/signup (use um nome profissional, ex.: `rafaelrdmiranda`).
- Git instalado no Mac: abra o Terminal e digite `git --version`. Se não tiver, ele oferece instalar.

Configure seu nome/e-mail uma vez só:

```bash
git config --global user.name "Rafael Miranda"
git config --global user.email "SEU-EMAIL-DO-GITHUB"
```

## 2. Criar o repositório no site

1. Clique no `+` no topo do GitHub → **New repository**.
2. **Repository name:** `medusa-brute-force-lab`
3. Descrição: `Laboratório de força bruta com Medusa e Kali Linux — bootcamp Cybersecurity (DIO)`
4. Deixe **público**.
5. **NÃO** marque "Add a README" (já temos um).
6. **Create repository**. Deixe a página aberta — ela mostra a URL.

## 3. Enviar os arquivos (no Terminal do Mac)

```bash
cd "/Users/rafaelrd/Documents/Rafael Miranda (tech)/Carreira Dev/Projetos/medusa-brute-force-lab"

git init
git add .
git commit -m "Laboratório de força bruta com Medusa e Kali Linux"
git branch -M main
git remote add origin https://github.com/SEU-USUARIO/medusa-brute-force-lab.git
git push -u origin main
```

Troque `SEU-USUARIO` pelo seu nome de usuário do GitHub. Na primeira vez ele pede login (use o navegador que abrir, ou um token).

## 4. Conferir

Atualize a página do repositório: o `README.md` aparece formatado e bonito na home. Pronto para colar o link no botão **"Entregar Projeto"** da DIO.

---

### Dica de portfólio
Depois de entregar, esse repositório vira seu **projeto #9 da trilha** (laboratório de pentest). Me chama que eu escrevo o **post do LinkedIn** contando o que você fez e aprendeu — com o tom "aprendendo em público".
