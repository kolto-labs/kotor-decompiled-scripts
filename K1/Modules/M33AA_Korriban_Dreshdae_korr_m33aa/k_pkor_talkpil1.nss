#include "k_inc_utility"

// Prototypes
void sub1(int intParam1);

void sub1(int intParam1) {
	SetGlobalBoolean("KOR_TALK_PILOT1", intParam1);
}

void main() {
	sub1(1);
}
