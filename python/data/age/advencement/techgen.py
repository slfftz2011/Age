#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""旧石器时代·科技树进度生成器

读取同目录 tech.json，生成 data/age/advancement/old_stone_age/tech_*.json。

tech.json 每一项字段：
  id          进度文件 id（tech_xxx）
  title       进度标题
  description 进度描述
  icon        图标（{"id": "..."}）
  parent      父进度（完整 id，如 "age:old_stone_age/phase_1"）
  criteria    完整 criteria 对象（缺省为 impossible，由函数 grant）
  rewards     额外奖励（如 recipes 列表），function 会自动补
  frame       缺省 "goal"
"""
import json
from pathlib import Path

TECH_FILE = Path(__file__).parent / "tech.json"
ROOT = Path(__file__).resolve().parents[4]
OUT_DIR = ROOT / "data" / "age" / "advancement" / "old_stone_age"
FUNC_PREFIX = "age:task/old_stone_age/tech/"


def build(entry):
    title = entry.get("title", "")
    crit = entry.get("criteria") or {"complete": {"trigger": "minecraft:impossible"}}
    rewards = {"function": FUNC_PREFIX + entry["id"].removeprefix("tech_")}
    rewards.update(entry.get("rewards", {}))
    return {
        "display": {
            "title": [
                "",
                {"text": "科技:", "color": "aqua", "bold": True},
                " " + title,
            ],
            "description": entry.get("description", ""),
            "icon": entry.get("icon", {"id": "minecraft:flint"}),
            "frame": entry.get("frame", "goal"),
            "show_toast": True,
            "announce_to_chat": False,
            "hidden": False,
        },
        "parent": entry["parent"],
        "criteria": crit,
        "rewards": rewards,
    }


def main():
    entries = json.loads(TECH_FILE.read_text(encoding="utf-8"))
    OUT_DIR.mkdir(parents=True, exist_ok=True)
    for entry in entries:
        obj = build(entry)
        path = OUT_DIR / f"{entry['id']}.json"
        path.write_text(json.dumps(obj, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
        print("write", path.relative_to(ROOT))


if __name__ == "__main__":
    main()
