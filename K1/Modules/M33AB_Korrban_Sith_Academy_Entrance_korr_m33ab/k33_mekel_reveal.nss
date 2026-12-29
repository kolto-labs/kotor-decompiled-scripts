#include "k_inc_utility"

void sub1(int intParam1);

void sub1(int intParam1) {
	SetGlobalBoolean("KOR33_MEKEL_REVEAL", intParam1);
}

void main() {
	sub1(1);
	object oK33b_way_exit = GetObjectByTag("k33b_way_exit", 0);
	object oKor33b_kor33a = GetObjectByTag("kor33b_kor33a", 0);
	ActionMoveToObject(oK33b_way_exit, 1, 1.0);
	ActionOpenDoor(oKor33b_kor33a);
	object oK33b_way_mekel = GetObjectByTag("k33b_way_mekel", 0);
	ActionMoveToObject(oK33b_way_mekel, 1, 1.0);
	ActionDoCommand(DestroyObject(OBJECT_SELF, 0.0, 0, 0.0));
	SetCommandable(0, OBJECT_SELF);
}
