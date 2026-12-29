#include "k_inc_debug"

void sub2();

void sub2() {
	object oNearestTat17aa_exit = GetNearestObjectByTag("tat17aa_exit", OBJECT_SELF, 1);
	ActionMoveToObject(oNearestTat17aa_exit, 0, 1.0);
	ActionDoCommand(DestroyObject(OBJECT_SELF, 0.0, 0, 0.0));
	SetCommandable(0, OBJECT_SELF);
}

void main() {
	Db_PostString("Maana Leaving", 5, 5, 1.0);
	DelayCommand(0.3, sub2());
}
