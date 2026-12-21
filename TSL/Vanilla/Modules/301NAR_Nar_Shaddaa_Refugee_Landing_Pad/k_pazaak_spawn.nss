#include "k_inc_generic"

void main() {
	GN_SetDayNightPresence(AMBIENT_PRESENCE_ALWAYS_PRESENT);
	GN_SetListeningPatterns();
	SetLocalNumber(OBJECT_SELF, 11, 6);
	ActionPlayAnimation(38, 1.0, (-1.0));
}
