# Pixels Creatives

Site institucional em React, TypeScript, Tailwind CSS e Vite.

## Executar

```bash
npm install
npm run dev
```

Abra o endereço exibido pelo Vite. Para gerar a versão de publicação, execute `npm run build`. Os arquivos estáticos são gerados em `dist/`. Use `npm run preview` para conferir essa versão localmente.

## Personalização

- `src/data/content.ts` contém os contatos, indicadores, serviços e nichos. O WhatsApp informado já está configurado. Use código do país e DDD, apenas dígitos, para atualizar `contact.whatsapp`.
- Substitua os valores nulos de `metrics` por números oficiais. Os contadores são animados quando entram na tela.
- Os nichos de atuação substituem os perfis demonstrativos de criadores.
- `src/data/cases.ts` contém os projetos demonstrativos. Atualize os dados com informações autorizadas antes de publicar.
- `public/logo.png` é a logo enviada com o fundo removido. `logo-original.png` preserva o arquivo recebido.
- `src/styles.css` reúne a identidade visual e os estilos responsivos.

## Contato

O formulário valida os campos e abre o WhatsApp com a mensagem preenchida. O visitante confirma o envio no aplicativo. Não há servidor de envio ou armazenamento de mensagens.

Revise os textos de privacidade e termos com a agência antes da publicação.
