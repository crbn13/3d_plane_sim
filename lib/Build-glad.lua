project "glad"
	kind "StaticLib"
	language "C"
	staticruntime "off"

  targetdir ("../binaries/" .. OutputDir .. "/%{prj.name}")
  objdir ("../binaries/Intermediates/" .. OutputDir .. "/%{prj.name}")

    includedirs
    {
        "glad/include"
    }
	files
	{
		"glad/include/glad/glad.h",
        "glad/include/KHR/khrplatform.h",
        "glad/src/glad.c"
	}

	filter "configurations:debug"
		runtime "Debug"
		symbols "on"

	filter "configurations:release"
		runtime "Release"
		optimize "on"

	filter "configurations:dist"
		runtime "Release"
		optimize "on"
        symbols "off"
