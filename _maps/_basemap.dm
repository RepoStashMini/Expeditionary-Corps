#ifndef MINIMAL_CENTCOM
#include "map_files\generic\CentCom.dmm"
#else
#include "map_files\generic\CentCom_minimal.dmm"
#endif

#ifndef LOWMEMORYMODE
	#ifdef ALL_MAPS
		#include "map_files\debug\multiz.dmm"
		#include "map_files\debug\runtimestation.dmm"
		#include "map_files\Deltastation\DeltaStation2.dmm"
	#endif
	#ifdef ALL_TEMPLATES
		#include "templates.dm"
	#endif
	// NOVA EDIT ADDITION START
	#ifdef NOVA_TEMPLATES
		#include "templates_nova.dm"
	#endif
	// NOVA EDIT ADDITION END
#endif
#ifdef ALL_TEMPLATES
	#include "templates.dm"
#endif
// NOVA EDIT ADDITION START
#ifdef NOVA_TEMPLATES
	#include "templates_nova.dm"
#endif
// NOVA EDIT ADDITION END
