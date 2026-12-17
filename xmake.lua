set_xmakever('3.0.1')
set_project('SkyrimVR-Visor_Overlay')
set_version(os.getenv('CLIBDT_PROJECT_VERSION') or '0.28.0')
set_languages('c++23')
add_rules('mode.debug', 'mode.release', 'mode.releasedbg')
set_policy('package.requires_lock', true)

-- ImGui for the settings window (an ImGui VR Helper panel); must be outside any target
add_requires('imgui', { configs = { dx11 = true, win32 = true } })
add_requires('nlohmann_json')  -- needed by the helper's input header

local shared = os.getenv('CLIBDT_COMMONLIB_SOURCE')
includes(path.join(shared, 'xmake.lua'))
target('commonlibsse-ng')
    before_config(function(target)
        local header = target:pcheaderfile('cxx')
        if header then target:pcheaderfile_set('cxx', path.absolute(header)) end
    end)
target_end()
target('SkyrimVR-Visor_Overlay')
    add_deps('commonlibsse-ng')
    local runtime = 'se_ae'
    if has_config('skyrim_vr') then runtime = 'vr'
    elseif has_config('skyrim_ae') and not has_config('skyrim_se') then runtime = 'ae'
    elseif has_config('skyrim_se') and not has_config('skyrim_ae') then runtime = 'se' end
    add_rules('commonlibsse-ng.plugin', {name='SkyrimVR-Visor_Overlay', author='Uvithryn', description=os.getenv('CLIBDT_PROJECT_DESCRIPTION') or 'A helmet visor you can see from the inside.', runtime=runtime})
    add_files('src/**.cpp')
    add_headerfiles('src/**.h')
    add_includedirs('src')

    -- ImGui VR Helper client API (vendored, LGPL-3.0) and ImGui, for the settings window
    add_packages('imgui', 'nlohmann_json')
    add_includedirs('extern/imgui-vr-helper/api')

    -- Direct3D, the shader compiler, and Windows' image loader for textures
    add_syslinks('d3d11', 'dxgi', 'd3dcompiler', 'windowscodecs', 'ole32', 'user32')

    for _, variable in ipairs({'CLIBDT_CLIBUTIL_SOURCE', 'CLIBDT_XBYAK_SOURCE'}) do
        local root = os.getenv(variable)
        if root and #root > 0 then
            for _, include in ipairs({root, path.join(root, 'include'), path.join(root, 'include/CLIBUtil/detail')}) do
                if os.isdir(include) then add_includedirs(include) end
            end
        end
    end
target_end()