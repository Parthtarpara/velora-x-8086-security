# VELORA-X Spacecraft Security Control (8086 Assembly)

A 16-bit 8086 DOS `.COM` console program simulating a role-based spacecraft security and subsystem control terminal, built for the Semester 5 Microprocessor & Interfacing innovative assignment.

## Overview

`VELORA.asm` boots into a text-mode terminal using BIOS and DOS interrupts (`INT 10H` and `INT 21H`) and provides authenticated access to simulated spacecraft subsystems, threat monitoring, emergency lockdown handling, event logging, and a basic XOR message encryption demo.

## Features

- **System Boot Screen** — Initializes and displays status for CPU, memory, life support, communication, and security, then records the boot event.
- **Role-Based Authentication** — Masked 4-digit PIN entry (`INT 21H / AH=08H`, displayed as `*`) supporting three clearance levels.
- **Authentication Lockout** — Locks login after 3 failed attempts and requires a Commander PIN override to resume.
- **Threat Scoring & Emergency Lockdown** — Tracks suspicious activity and escalates threat levels from `LOW` to `CRITICAL`. Reaching `CRITICAL` (or triggering it manually as Commander) locks down the system until overridden.
- **Subsystem Controls**
  - **Engine Control** — Toggle engine state between `ONLINE` and `STANDBY`.
  - **Navigation** — View navigation status, current course (`ORBITAL TRANSFER`), and core state.
  - **Life Support** — View cabin oxygen (`94%`), temperature (`22 C`), and pressure (`NORMAL`).
  - **System Status** — Summary of subsystem states, active clearance level, numeric threat score, and threat level.
- **Security Event Log** — In-memory buffer recording up to 20 events across 11 event codes (`[01]`–`[11]`).
- **Secure Communication Demo** — Encrypts and decrypts the string `VELORA SECURE` using XOR key `5AH`, displaying the encrypted bytes in hexadecimal alongside the decrypted output.

## Roles & PINs

| Role | PIN | Permissions |
| --- | --- | --- |
| Crew | `1111` | Life Support, System Status, Logout (`Engine Control` and `Navigation` are locked) |
| Engineer | `2222` | Engine Control, Navigation, Life Support, System Status, Security Log, Secure Communication, Logout |
| Commander | `3333` | All Engineer features, plus Emergency Lockdown and System Shutdown |

## Threat Scoring

| Event | Score Change |
| --- | --- |
| Wrong login PIN | `+2` |
| Unauthorized access attempt (Crew accessing locked module) | `+3` |
| Failed Commander override during lockdown | `+5` |

| Score | Threat Level | Behavior |
| --- | --- | --- |
| `0–3` | `LOW` | Normal operation |
| `4–6` | `MEDIUM` | Elevated monitoring |
| `7–9` | `HIGH` | Logs `[06] THREAT LEVEL HIGH` |
| `10+` | `CRITICAL` | Logs `[07] EMERGENCY LOCKDOWN` and enters lockdown |

Entering the Commander PIN (`3333`) during lockdown clears the lockdown flag and resets the threat score and stage to `0`.

## Security Log Codes

- `[01]` `SYSTEM BOOT`
- `[02]` `LOGIN SUCCESS`
- `[03]` `WRONG PIN`
- `[04]` `UNAUTHORIZED ACCESS`
- `[05]` `AUTHENTICATION LOCKED`
- `[06]` `THREAT LEVEL HIGH`
- `[07]` `EMERGENCY LOCKDOWN`
- `[08]` `COMMANDER OVERRIDE`
- `[09]` `FAILED OVERRIDE`
- `[10]` `LOGOUT`
- `[11]` `SECURE COMMUNICATION`

## Running the Program

`VELORA.asm` uses `.MODEL TINY`, `ORG 100H`, and the `JUMPS` directive (Turbo Assembler / TASM syntax). You can assemble and run it in **DOSBox** with TASM/TLINK:

```bat
tasm VELORA.asm
tlink /t VELORA.obj
VELORA.COM
```

## File Structure

```text
.
├── README.md
└── VELORA.asm
```
