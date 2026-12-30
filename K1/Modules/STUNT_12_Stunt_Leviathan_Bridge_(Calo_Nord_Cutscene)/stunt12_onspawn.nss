#include "k_inc_gen_ambient"

void main() {
	GN_SetDayNightPresence(AMBIENT_PRESENCE_ALWAYS_PRESENT);
	GN_SetListeningPatterns();
	GN_WalkWayPoints();
	float float1 = IntToFloat((Random(2) + 1));
	DelayCommand(float1, PlayAnimation(15, 1.0, 999.0));
}
