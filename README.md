# Portable AI Kit

ชุดกติกา (`AGENTS.md`) และทักษะ (`.agents/skills/`) สำหรับใช้งานกับ AI Coding Agent ข้ามเครื่อง ข้าม OS (Windows / macOS / Linux) และใช้ร่วมกันได้ทั้ง **Antigravity**, **Claude Code**, **Codex CLI**, และ **Cursor**

---

## โครงสร้างไฟล์

```text
portable-ai-kit/
├── AGENTS.md                  # กติกาหลัก (Single Source of Truth)
├── GEMINI.md                  # ตัวชี้ทางสำหรับ Antigravity / Gemini
├── CLAUDE.md                  # ตัวชี้ทางสำหรับ Claude Code
├── .cursorrules               # ตัวชี้ทางสำหรับ Cursor
├── .agents/
│   └── skills/
│       ├── systematic-debugging/SKILL.md
│       ├── verification-before-completion/SKILL.md
│       └── multi-agent-handoff/SKILL.md
├── .ai-handoff/
│   ├── MEMORY.md              # เมโมรี่กลางของโปรเจกต์ (ใช้ร่วมกันทุก AI / ทุกแชท)
│   └── plan.md                # บอร์ดกลางสำหรับส่งต่องานระหว่าง AI หลายเจ้า
├── setup-links.ps1            # (ทางเลือก) สร้าง Symlink บน Windows
├── setup-links.sh             # (ทางเลือก) สร้าง Symlink บน macOS/Linux
└── README.md                  # คู่มือนี้
```

---

## วิธีติดตั้งใช้งาน (เลือก 1 ใน 2 วิธี)

### วิธีที่ 1: ก๊อปปี้เข้าโปรเจกต์ (ง่ายที่สุด)
คัดลอกไฟล์ทั้งหมดในโฟลเดอร์นี้ไปวางที่ **root ของโปรเจกต์** (ระดับเดียวกับ `.git`)
ตัวชี้ทาง (`GEMINI.md`, `CLAUDE.md`, `.cursorrules`) จะบอกให้ AI ทุกตัวมาอ่าน `AGENTS.md` และ `.agents/skills/` โดยอัตโนมัติ

### วิธีที่ 2: ใช้ Symlink (แนะนำถ้าไม่อยากแก้ไฟล์ชี้ทาง)
- **Windows (PowerShell):** รัน `.\setup-links.ps1`
- **macOS / Linux:** รัน `bash setup-links.sh`

### วิธีที่ 3: ติดตั้งแบบ Global (ให้ทำงานอัตโนมัติทุกโปรเจกต์บนเครื่อง)
ถ้าอยากให้กติกาและสกิลชุดนี้ทำงานอัตโนมัติทุกครั้งโดยไม่ต้องก๊อปปี้เข้าทุกโปรเจกต์ ให้นำ `AGENTS.md` และ `.agents/skills/*` ไปวางในโฟลเดอร์ Global ของแต่ละเครื่องมือ:
- **Antigravity:** กติกาที่ `~/.gemini/GEMINI.md` · สกิลที่ `~/.gemini/config/skills/`
- **Claude Code:** กติกาที่ `~/.claude/CLAUDE.md`
- **Codex CLI:** กติกาที่ `~/.codex/AGENTS.md`

*(ส่วน `.ai-handoff/MEMORY.md` แนะนำให้เก็บไว้ในแต่ละโปรเจกต์ เพื่อไม่ให้ความจำของต่างโปรเจกต์ปนกัน)*

---

## ระบบ Worker ทำงานยังไงถ้าไม่มี Server/Docker?

ชุดนี้ตั้งค่าให้ **External Worker เป็นแบบ Optional (มี Graceful Fallback)**:
- ถ้าเครื่องของคุณ **ไม่มี** ระบบ worker ภายนอก (เช่น NAS Docker หรือ API worker pool) AI จะ **ไม่ error** และจะสลับมาทำงานด้วยเครื่องมือในเครื่องแทนโดยอัตโนมัติ (เช่น อ่านไฟล์เป็น batch เล็กๆ หรือใช้ built-in subagent)

| ส่วนประกอบเดิม (สำหรับระบบใหญ่) | หน้าที่จริง | สิ่งที่ใช้แทนได้บนเครื่องเดียว |
| :--- | :--- | :--- |
| External Queue + Docker Workers | ส่งงานหนักไปรันบนเครื่อง/container อื่น | ใช้ **Built-in Subagent** ของ IDE/CLI หรือรันทีละงาน |
| Multi-Account API Swarm | กระจายงานอ่าน/ตรวจโค้ดขนาน | แบ่งอ่านไฟล์สำคัญทีละส่วน หรือใช้ `git worktree` |
| War Room / Task Graph | วนลูปแก้บั๊กแบบมี Anti-Loop Guard | ใช้กติกาใน `AGENTS.md` (หยุดเปลี่ยนแผนถ้าพลาด 2 รอบติด) |

---

## วิธีใช้ AI 3 เจ้าพร้อมกันบนเครื่องเดียว (เช่น Antigravity + Claude Code + Codex)

1. **แบ่งหน้าที่ให้ชัด:**
   - **เจ้าที่ 1 (Architect):** วางแผนและแตกงานลง `.ai-handoff/plan.md`
   - **เจ้าที่ 2 (Builder):** หยิบงานไปเขียนโค้ดและรันเทสต์
   - **เจ้าที่ 3 (Reviewer):** ตรวจ `git diff` และผลเทสต์เพื่อหาจุดพลาดข้ามโมเดล
2. **ห้ามแก้ไฟล์ในโฟลเดอร์เดียวกันพร้อมกัน:** ถ้ารันพร้อมกันหลายตัว ให้แยกโฟลเดอร์ด้วย `git worktree`:
   ```bash
   git worktree add ../project-task-a -b feat/task-a
   git worktree add ../project-task-b -b feat/task-b
   ```
3. **ส่งต่องานผ่าน `.ai-handoff/plan.md`:** เขียน Ticket แบบสั้น (<15 บรรทัด) ชี้ไปที่ path ของไฟล์/spec และคำสั่งเทสต์แทนการก๊อปข้อความยาวๆ และแบ่งระดับการตรวจตามความเสี่ยง (**Low / Medium / High**)

---

## ระบบคัดกรองงาน (Complexity Gate Tier 0–3)

- **Tier 0 (Direct):** แก้คำผิด, config, หรือจุดเล็กๆ -> ให้ AI ตัวหลักทำเองทันที ไม่ต้องแตก ticket
- **Tier 1 (Single):** งานขอบเขตชัด 1 โมดูล -> 1 ticket, 1 agent, แล้ว verify
- **Tier 2 (Parallel):** งานแยกส่วนอิสระ -> 2–3 agents (คนละ `git worktree`), แล้วตรวจรวมหลัง merge
- **Tier 3 (Complex):** งานสถาปัตย์/ความปลอดภัย/migration -> spec -> tickets -> ทำทีละส่วนหรือขนาน -> verify -> **Cross-Model Review**

---

## Optional Add-on (สำหรับ macOS / Linux + Node 20+)

ชุดนี้เป็น Pure Markdown จึงรันได้ 100% บน Windows, macOS, และ Linux โดยไม่ต้องลงโปรแกรมเพิ่ม แต่ถ้าใครใช้ **macOS / Linux (มี Node 20+)** และอยากได้สคริปต์ช่วยสั่งรัน CLI worker อัตโนมัติพร้อม JSON report สามารถติดตั้ง [ptsuriya/dispatch-workers-skill](https://github.com/ptsuriya/dispatch-workers-skill) เพิ่มเติมได้:
```bash
npx skills add ptsuriya/dispatch-workers-skill
```
