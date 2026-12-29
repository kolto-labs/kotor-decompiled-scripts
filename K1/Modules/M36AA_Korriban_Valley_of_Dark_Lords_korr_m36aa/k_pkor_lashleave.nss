#include "k_inc_utility"

void sub1();

void sub1() {
	object oK36_way_leave1 = GetObjectByTag("k36_way_leave1", 0);
	object oK36_way_leave2 = GetObjectByTag("k36_way_leave2", 0);
	object oK36_way_leave3 = GetObjectByTag("k36_way_leave3", 0);
	object oK36_way_leave4 = GetObjectByTag("k36_way_leave4", 0);
	object oK36_way_leave5 = GetObjectByTag("k36_way_leave5", 0);
	object oK36_WAY_K35 = GetObjectByTag("K36_WAY_K35", 0);
	ActionMoveToObject(oK36_way_leave1, 1, 1.0);
	ActionMoveToObject(oK36_way_leave2, 1, 1.0);
	ActionMoveToObject(oK36_way_leave3, 1, 1.0);
	ActionMoveToObject(oK36_way_leave4, 1, 1.0);
	ActionMoveToObject(oK36_way_leave5, 1, 1.0);
	ActionMoveToObject(oK36_WAY_K35, 1, 1.0);
	ActionDoCommand(DestroyObject(OBJECT_SELF, 0.0, 1, 0.0));
	SetCommandable(0, OBJECT_SELF);
}

void main() {
	SetGlobalNumber("KOR_LASHOWE_PLOT", 3);
	sub1();
}
