#include "k_inc_utility"

// Prototypes
void sub1();

void sub1() {
	object oRukil04 = GetObjectByTag("rukil04", 0);
	DestroyObject(oRukil04, 0.0, 1, 0.0);
}

void main() {
	object object1 = OBJECT_SELF;
	ActionMoveToObject(GetObjectByTag("tar_igearhome", 0), 0, 1.0);
	ActionDoCommand(SetFacing(GetFacing(GetObjectByTag("tar_igearhome", 0))));
	ActionDoCommand(SetCommandable(1, object1));
	SetCommandable(0, object1);
	SetGlobalFadeIn(0.0, 0.5, 0.0, 0.0, 0.0);
	sub1();
}
