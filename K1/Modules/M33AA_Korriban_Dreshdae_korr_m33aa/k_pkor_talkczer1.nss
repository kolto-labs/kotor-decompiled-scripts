#include "k_inc_utility"

// Prototypes
void sub2(int intParam1);
int sub1();

void sub2(int intParam1) {
	SetGlobalNumber("KOR_TALK_CZERKA", intParam1);
}

int sub1() {
	return GetGlobalNumber("KOR_TALK_CZERKA");
}

void main() {
	if ((sub1() < 1)) {
		sub2(1);
	}
}
