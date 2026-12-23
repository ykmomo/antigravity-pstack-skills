# Antigravity pstack Curated Skills (6 Skills)

A minimal, low-token set of 6 global Antigravity skills adapted from Lauren Tan's (`@poteto`) [cursor/plugins/pstack](https://github.com/cursor/plugins/tree/main/pstack) (MIT License), packaged for Windows with idempotent install, verify, and uninstall scripts.

## Included skills

Total size on disk: **9,680 bytes** (~2,550 tokens if all 6 were ever read at once; in normal turns Antigravity loads only names and descriptions).

| Skill | Size | Trigger policy | Purpose |
| :--- | ---: | :--- | :--- |
| `in-your-own-words` | 504 B | Explicit (`/in-your-own-words`) | Restate your goal and problem before editing code. |
| `sharpen` | 1,013 B | Explicit (`/sharpen`) | Deepen a task across 4 expert checks, then rewrite the prompt without executing it yet. |
| `how` | 1,183 B | `/` or natural language | Spawn a read-only `research` subagent to explain subsystem architecture and flow. |
| `why` | 614 B | `/` or natural language | Answer design rationale from git commits and PR history, separating citations from inference. |
| `blast-radius` | 3,778 B | `/` or natural language | Find hidden breakage outside grep results and prove the core safety assumption by running code. |
| `unslop` | 2,588 B | `/` or natural language | Strip AI writing tells and filler from docs, PR descriptions, and reports. |

## Adaptations from upstream `cursor/plugins/pstack`

1. **Antigravity YAML frontmatter**: Removed Cursor-only `disable-model-invocation: true` and wrote explicit trigger scopes in `description` (`in-your-own-words` and `sharpen` stay opt-in so they do not interrupt normal tasks).
2. **`how` subagent mapping**: Replaced Cursor's `subagent_type: generalPurpose` + `readonly: true` with Antigravity's native read-only `research` subagent (`invoke_subagent` with `TypeName: "research"`).
3. **`blast-radius` standalone cleanup**: Removed Cursor-specific `arena` dependency and `Solid versus React` example in favor of Antigravity parallel subagents and general framework lifecycle checks.
4. **Explicit stop-before-executing guardrails**: Added clear "do not execute yet" final sentences to `in-your-own-words` and `sharpen`.

## Windows quick start

```powershell
# 1. Clone this repository (if your git has a broken local proxy, see fallback below)
git clone https://github.com/ykmomo/antigravity-pstack-skills.git "$env:USERPROFILE\.gemini\antigravity\scratch\antigravity-pstack-skills"

# 2. Install into %USERPROFILE%\.gemini\config\skills\ and run automated verification
Set-Location "$env:USERPROFILE\.gemini\antigravity\scratch\antigravity-pstack-skills"
powershell -ExecutionPolicy Bypass -File .\install.ps1
```

If `git clone` fails because of a stale local git proxy, bypass proxy for the clone:

```powershell
git -c http.proxy= -c https.proxy= clone https://github.com/ykmomo/antigravity-pstack-skills.git "$env:USERPROFILE\.gemini\antigravity\scratch\antigravity-pstack-skills"
```

### Update across machines

```powershell
Set-Location "$env:USERPROFILE\.gemini\antigravity\scratch\antigravity-pstack-skills"
git pull --ff-only
powershell -ExecutionPolicy Bypass -File .\install.ps1
```

### Verify or rollback

```powershell
# Re-verify installed files and checksums against this repo
powershell -ExecutionPolicy Bypass -File .\verify.ps1 -CheckSync

# Remove only these 6 managed skills (leaves other skills untouched)
powershell -ExecutionPolicy Bypass -File .\uninstall.ps1
```

## Prompt for Antigravity on another Windows machine

Replace `https://github.com/ykmomo/antigravity-pstack-skills.git` with your GitHub repository URL and send this to Antigravity on the target Windows PC:

```text
请帮我在当前 Windows 电脑的 Antigravity 全局技能目录安装我的 6 个精简 pstack 技能，仓库地址：https://github.com/ykmomo/antigravity-pstack-skills.git

执行要求：
1. 动态解析当前用户路径（使用 $env:USERPROFILE，不要硬编码用户名）。
2. 将仓库克隆或拉取到 "$env:USERPROFILE\.gemini\antigravity\scratch\antigravity-pstack-skills"：
   - 若目录已存在，直接执行 git pull --ff-only 更新；
   - 若 git 报本地代理连接失败，改用 git -c http.proxy= -c https.proxy= 重试。
3. 运行仓库内的 .\install.ps1（使用 powershell -ExecutionPolicy Bypass -File .\install.ps1），它会将 6 个技能幂等写入 "$env:USERPROFILE\.gemini\config\skills\" 并自动运行 .\verify.ps1 -CheckSync。
4. 验收门禁：必须实际贴出 verify.ps1 的输出，确认 6 个技能（blast-radius、how、in-your-own-words、sharpen、unslop、why）全部显示 OK、SHA-256 与仓库一致、且最后打印 PASS，才算安装完成。不要改动或删除目录里已有的其他技能。
```

## License

MIT License. Derived from [cursor/plugins/pstack](https://github.com/cursor/plugins/tree/main/pstack) by Lauren Tan (`@poteto`).
