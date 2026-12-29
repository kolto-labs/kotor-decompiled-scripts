#include "k_inc_utility"

// Globals

	int intGLOB_28 = 24;

void sub1(int intParam1);

void sub1(int intParam1) {
	UT_SetTalkedToBooleanFlag(OBJECT_SELF, intParam1);
}

void main() {
	sub1(1);
	object oK37_way_freedon = GetObjectByTag("k37_way_freedon", 0);
	DelayCommand(0.5, ActionMoveToObject(oK37_way_freedon, 0, 1.0));
	SetCommandable(0, OBJECT_SELF);
}
