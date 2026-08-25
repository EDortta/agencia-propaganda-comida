# Napkin Lessons

Short, dated lessons learned in THIS project — the kind you would scribble on a
napkin so the next session does not relearn them. One line each, newest last.
The kit never overwrites this file after seeding it.

- `[2026-08-21] WK-20260821-agendar-bootstrap-16 - "rodar durante a noite" quase virou deploy autônomo: o pedido original incluía SSH+sudo+nginx+Cloudflare em produção sem supervisão. .docs/workflows/git-delivery.md §7b já proíbe isso (mesmo incidente do CLAUDE.md global). Solução: agente cloud sem credenciais de infra (estruturalmente incapaz de tocar produção) faz só o scaffold + artefatos inertes; deploy real fica 100% manual, gateado por PENDING-APPROVAL.md.`
- `[2026-08-24] Para Cloudflare neste projeto, não confiar em nome de arquivo/pasta: validar cada credencial pelo conteúdo e por `user/tokens/verify`. Nesta sessão, o único token aceito pela API pertencia a outra conta (`devops@zeecred.dev.br`); os tokens pessoais de `edortta71@gmail.com` estavam inválidos.`
