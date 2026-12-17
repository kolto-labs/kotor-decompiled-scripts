#include "k_inc_utility"

void main() {
	object object1 = OBJECT_SELF;
	ActionMoveToObject(GetObjectByTag("tar_igearhome", 0), 0, 1.0);
	ActionDoCommand(SetFacing(GetFacing(GetObjectByTag("tar_igearhome", 0))));
	ActionDoCommand(SetCommandable(1, object1));
	SetCommandable(0, object1);
	SetGlobalFadeIn(0.0, 0.5, 0.0, 0.0, 0.0);
}
