#!/usr/bin/env python3
"""Install this extension: the feature-branching skill plus its global rule.

The configuration below states what gets installed; the engine lives in the
vendored extension-installer submodule. See ARCHITECTURE.md there.
"""

from pathlib import Path
import sys

sys.path.insert(0, str(Path(__file__).resolve().parent / "vendor" / "extension-installer"))
import installer

CONFIG = {
    "name": "feature-branching",
    "entries": [
        {"kind": "skill", "source": "."},
        {"kind": "rule", "source": "rules/feature-branching.md", "name": "feature-branching.md"},
    ],
}

raise SystemExit(installer.main(extension_root=Path(__file__).resolve().parent, config=CONFIG))
