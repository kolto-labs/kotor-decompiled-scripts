#include "k_inc_utility"

void sub1();

void sub1() {
	object oKor33_mekel = GetObjectByTag("kor33_mekel", 0);
	UT_SetTalkedToBooleanFlag(oKor33_mekel, 1);
}

void main() {
	sub1();
}
