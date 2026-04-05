# -*- mode: python ; coding: utf-8 -*-
#
# PyInstaller spec file for Shruggie Fetcher
# Generated for building CLI binaries for Linux and Windows
# Configuration: One-file bundled executable with minimal dependencies
#

import os
from PyInstaller.utils.hooks import collect_submodules, collect_data_files

block_cipher = None

# Collect all submodules and data files from shruggie_fetcher package
a = Analysis(
    [os.path.join(os.path.dirname(__file__), 'shruggie_fetcher', '__main__.py')],
    pathex=[],
    binaries=[],
    datas=collect_data_files('shruggie_fetcher'),
    hiddenimports=collect_submodules('shruggie_fetcher'),
    hookspath=[],
    hooksconfig={},
    runtime_hooks=[],
    excludedimports=[],
    win_no_prefer_redirects=False,
    win_private_assemblies=False,
    cipher=block_cipher,
    noarchive=False,
)

pyz = PYZ(a.pure, a.zipped_data, cipher=block_cipher)

exe = EXE(
    pyz,
    a.scripts,
    a.binaries,
    a.zipfiles,
    a.datas,
    [],
    name='shruggie-fetcher',
    debug=False,
    bootloader_ignore_signals=False,
    strip=False,
    upx=True,
    upx_exclude=[],
    runtime_tmpdir=None,
    console=True,
    disable_windowed_traceback=False,
    target_arch=None,
    codesign_identity=None,
    entitlements_file=None,
)

# Coll is used for one-folder mode (commented out; using one-file above)
# coll = COLLECT(exe,
#                a.binaries,
#                a.zipfiles,
#                a.datas,
#                strip=False,
#                upx=True,
#                upx_exclude=[],
#                name='shruggie-fetcher')
