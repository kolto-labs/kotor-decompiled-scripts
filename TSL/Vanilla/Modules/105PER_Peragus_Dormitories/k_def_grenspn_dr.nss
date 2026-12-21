#include "k_inc_debug"
#include "k_inc_tres_old"
#include "k_inc_generic"

void main() {
	PlaceTreasurePeragus(OBJECT_SELF, (Random(4) - 2), 0);
	SetNPCAIStyle(OBJECT_SELF, 4);
	GN_SetDayNightPresence(AMBIENT_PRESENCE_ALWAYS_PRESENT);
	GN_SetListeningPatterns();
	GN_WalkWayPoints();
}
