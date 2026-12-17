# Visor Overlay (Skyrim VR)

An SKSE plugin for Skyrim VR that gives helmets a real, three-dimensional visor you can see from the inside: shaped to the helmet you're wearing, with its eye slits and other openings cut out, raised and lowered by hand, lit by the game and with its own sounds.

**Download and full description:** [Visor Overlay on Nexus Mods](https://www.nexusmods.com/skyrimspecialedition/mods/202687)

## Building

The plugin is built with [ClibDT](https://www.nexusmods.com/skyrimspecialedition/mods/154240) (xmake, MSVC 2022, C++23) against [CommonLibVR](https://github.com/alandtse/CommonLibVR) at commit `94faaed0c60eddd8347767f2d4d29a97c93bde8c`.

### With ClibDT

1. Install ClibDT, with CommonLibVR at the commit above as its CommonLib source.
2. Add this folder as a ClibDT project.
3. Build for Skyrim VR (release). The plugin, `SkyrimVR-Visor_Overlay.dll`, ends up in the build folder.

### Without ClibDT

`xmake.lua` finds CommonLib through the `CLIBDT_COMMONLIB_SOURCE` environment variable. Point it at a CommonLibVR checkout (at the commit above), then:

```
set CLIBDT_COMMONLIB_SOURCE=C:\path\to\CommonLibVR
xmake f -m release --skyrim_vr=y
xmake
```

xmake fetches the other dependencies (ImGui, nlohmann/json) itself, at the versions in `xmake-requires.lock`.

## Layout

- `src/main.cpp`: the plugin.
- `src/Uvi_ImGuiVR_Settings.h`: the settings window's ImGui helpers.
- `src/HMDHUD_API.h`: the interface to Head-Locked HUD VR.
- `src/IVHApi.cpp`, `extern/imgui-vr-helper/api/`: the ImGui VR Helper client API (LGPL-3.0, see its `COPYING` and `COPYING.LESSER`).

## License

Visor Overlay is free software, released under the [GNU General Public License v3.0](LICENSE).

The ImGui VR Helper client API in `extern/imgui-vr-helper/api/` is by alandtse, under the GNU Lesser General Public License v3.0.

## Credits

- alandtse, for [ImGui VR Helper](https://github.com/alandtse/imgui-vr-helper) and CommonLibVR.
- The SKSE team, for SKSEVR.
- Supertron, for ClibDT.
- The mod's textures and sounds are credited on its Nexus page.
