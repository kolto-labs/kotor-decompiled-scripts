#include "k_inc_generic"
#include "k_inc_debug"

void main() {
	Db_PostString("Spawning", 5, 11, 3.0);
	SetNPCAIStyle(OBJECT_SELF, 4);
	GN_SetDayNightPresence(AMBIENT_PRESENCE_ALWAYS_PRESENT);
	GN_SetListeningPatterns();
}
