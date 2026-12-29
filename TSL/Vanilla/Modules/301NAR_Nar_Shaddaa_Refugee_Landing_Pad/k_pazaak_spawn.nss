#include "k_inc_generic"

// Prototypes
void sub1(int intParam1);

void sub1(int intParam1) {
}

void main() {
	sub1(AMBIENT_PRESENCE_ALWAYS_PRESENT);
	GN_SetListeningPatterns();
	SetLocalNumber(OBJECT_SELF, 11, 6);
	ActionPlayAnimation(38, 1.0, (-1.0));
}
