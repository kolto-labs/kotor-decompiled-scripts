#include "k_inc_generic"

// Prototypes
void sub1(int intParam1);

void sub1(int intParam1) {
}

void main() {
	sub1(AMBIENT_PRESENCE_ALWAYS_PRESENT);
	GN_SetListeningPatterns();
	GN_WalkWayPoints();
	SetLocalNumber(OBJECT_SELF, 11, 6);
	SetOrientOnClick(OBJECT_SELF, 0);
	ActionPlayAnimation(30, 1.0, (-1.0));
}
