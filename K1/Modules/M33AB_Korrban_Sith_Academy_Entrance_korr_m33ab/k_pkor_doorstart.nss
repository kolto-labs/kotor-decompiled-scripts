#include "k_inc_utility"

// Prototypes
int sub1();

int sub1() {
	return GetGlobalBoolean("KOR33_MEKEL_REVEAL");
}

int StartingConditional() {
	int int1;
	object oKor33_mekel = GetObjectByTag("kor33_mekel", 0);
	int1 = (sub1() && GetIsObjectValid(oKor33_mekel));
	return int1;
}
