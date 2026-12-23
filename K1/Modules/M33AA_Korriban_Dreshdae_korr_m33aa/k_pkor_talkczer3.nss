#include "k_inc_utility"

// Prototypes
void sub1(int intParam1);

void sub1(int intParam1) {
	SetGlobalNumber("KOR_TALK_CZERKA", intParam1);
}

void main() {
	sub1(2);
}
