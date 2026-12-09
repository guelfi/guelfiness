# Handoff — Guelfiness (site pessoal)

Atualizado em: 09/12/2026 ~18:37 (São Paulo) · Agente: Antigravity · HEAD `851d262` · Escopo ai-memory: `workspace="default"`, `project="guelfi-guelfiness"`

## Estado atual — Sincronismo 100% concluído e publicado em TODAS as plataformas

### Concluído e verificado (09/12/2026)

1. **CV ATS v10 (DOCX + PDF `?v=10`, `54.534` bytes, 2 páginas exatas — aprovado):**
   - Cabeçalho em 4 linhas: Nome → Cargo/Função → Endereço completo (`Rua Adriano Racine, 20 AP 101 BL 02 — Jardim Celeste, São Paulo / SP (CEP 04195-010)`) → `(11) 97574-7470 | guelfi@msn.com` (`mailto:` clicável).
   - Redação 100% em **1ª pessoa do singular**, estratégia híbrida ATS sem lacunas (`1990–2026`).
   - Seção final `DISPONIBILIDADE, PRETENSÃO & LINKS` com *Disponibilidade*, *Pretensão Salarial* e cada um dos 4 *Links* clicáveis em linhas próprias na ordem oficial (`mobicard`, `linkedin`, `github`, `guelfi.com.br`).
   - Gerador: `/home/guelfi/.gemini/antigravity-cli/brain/87ee8e00-c836-45bb-b50b-01f102e02def/scratch/build_ats_cv.py`.
   - Backups locais fora do git: `Marco Guelfi - CV2026.pre-ats.docx.bak`, `Marco Guelfi - CV2026.pre-ats.pdf.bak`, `Marco Guelfi - CV2026.docx.bak`, `Marco Guelfi - CV2026.docx.pre-sync.bak`.
2. **Site pessoal `https://www.guelfi.com.br/` (HEAD `851d262`, deploy `deploy-oci-v2.yml` run `48408236493` verde):**
   - Correção mobile do badge de disponibilidade (`assets/css/style.css?v=25`, `assets/js/main.js?v=25`, commit `dc659c0`): zero deslocamento lateral e zero pulo vertical em iPhone 12 (`390×844`).
   - CV v10 publicado (`5e20e29`, `Marco-Guelfi-CV2026.pdf?v=10` verificado `HTTP/2 200`, `54.534` bytes).
   - Descrição do **Batuara.net** ajustada para *CMS exclusivo da Casa de Caridade Caboclo Batuara (PublicWebsite + AdminDashboard)* (`851d262`, run `48408236493`, `HTTP 200`).
   - Seção **Contribuição Open Source (Carcará Code)** já presente e ativa no site.
3. **GitHub Profile README (`https://github.com/guelfi`, repo `guelfi/guelfi`, commit `be4aad7`):**
   - CV `?v=10`, Quatervois + destaques `2006–2013`, links na ordem oficial, disponibilidade, **Unisystem substituído por Pet360 e Bela360**, **Batuara.net** corrigido para *CMS exclusivo (PublicWebsite + AdminDashboard)* e seção dedicada **`## Contribuição Open Source`** com **Carcará Code** (PR aceita + link do commit).
4. **LinkedIn (`https://www.linkedin.com/in/mguelfi/`):**
   - Título (Headline): `Analista de Sistemas | Tech Lead | Desenvolvedor Full Stack Sênior | C# · .NET Core · Java · Python · Azure · SQL`.
   - Seção *Sobre* em 1ª pessoa com **Contribuição Open Source: Carcará Code**, competências, disponibilidade e 4 links oficiais.
   - Todas as 10 experiências (`2006–2026`) em 1ª pessoa (auditado: 0 verbos em 3ª pessoa).
5. **Gupy (`gruposc.gupy.io/candidates/curriculum` — aprovado):**
   - 13 experiências (`1990–2026`, 1ª pessoa em 2006–2026), 27/30 habilidades exatas, endereço atualizado e **4 links oficiais + link do CV PDF v10 + disponibilidade** em *Conquistas ou certificados* (*Reconhecimento*).
6. **Sólides Vagas (`perfil.vagas.solides.com.br/curriculo` — aprovado):**
   - Resumo em 1ª pessoa + competências + 4 links + disponibilidade + 10 experiências (`2006–2026`) em 1ª pessoa + Unicid 2010 + Inglês Intermediário.
7. **ProgramaThor (`programathor.com.br/users/181596` — aprovado):**
   - Resumo + 10 experiências (`2006–2026`) em 1ª pessoa (0 verbos em 3ª pessoa), **CV PDF v10** enviado e **foto de perfil** carregada.
8. **APInfo (código `575079` — aprovado):**
   - Conferido na visualização pública (`CEP 04195-010`, Jardim Celeste, Unicid, Inglês Intermediário, trajetória `1990–2026` sem URLs no `detcv`).

## Dados canônicos (referência rápida)

- **Nome / Contato:** Marco Antonio Guelfi · `(11) 97574-7470` · `guelfi@msn.com`
- **Endereço:** `Rua Adriano Racine, 20 AP 101 BL 02 — Jardim Celeste — São Paulo / SP` (CEP `04195-010`)
- **Disponibilidade:** `Imediata para novos projetos e desafios`
- **Pretensão:** PJ `R$ 95,00/h` (`R$ 15.000,00/mês`) · CLT `R$ 13.000,00/mês`
- **Links (ordem oficial):**
  1. `https://www.mobicard.com.br/@guelfi`
  2. `https://www.linkedin.com/in/mguelfi/`
  3. `https://github.com/guelfi`
  4. `https://guelfi.com.br`

## Fluxo de trabalho & Regras do dono

1. **Antes de commitar:** sempre executar `git pull --ff-only`.
2. **Validar localmente:** `docker compose -f docker-compose.local.yml up -d --force-recreate` (bind mount de arquivo único).
3. **Publicar na OCI:** `push` na `main` NÃO faz deploy desde `0f4fc25`. Rodar manualmente:
   `gh workflow run deploy-oci-v2.yml --ref main -f confirmation_value=YES -f dry_run=false`
   e confirmar com `gh run watch` + `bash deploy/verify-public.sh`.
4. **Regenerar PDF do CV:** usar `flock /home/guelfi/.cache/cf-docker-heavy.lock` com `linuxserver/libreoffice:latest` (`--entrypoint /bin/sh --user $(id -u):$(id -g) -e HOME=/tmp`).
5. **Isolamento estrito entre projetos:** em TODA chamada do `ai-memory`, passar explicitamente `workspace="default"` e `project="guelfi-guelfiness"`. Nunca alterar/apagar arquivos, worktrees, branches ou containers de outro projeto sem autorização item a item.
6. **Aprovação obrigatória:** sempre apresentar propostas antes de alterar CV, site ou portais externos. Não commitar arquivos locais (`.ai-memory.toml`, `HANDOFF.md`, `*.bak`) neste repositório público.
