#include "k_inc_generic"
#include "k_inc_utility"
#include "k_inc_treasure"

// Prototypes
void sub1(int intParam1);

void sub1(int intParam1) {
}

void main() {
	if (GetGlobalNumber("000_Vrook_Dead") == 1) {
		DestroyObject(OBJECT_SELF, 0.0, 0, 0.0, 0);
	}
	sub1(AMBIENT_PRESENCE_ALWAYS_PRESENT);
	GN_SetListeningPatterns();
	SetLocalNumber(OBJECT_SELF, 11, 6);
	GN_WalkWayPoints();
}
