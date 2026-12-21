#include "k_inc_utility"

void main() {
	UT_SetTalkedToBooleanFlag(OBJECT_SELF, 1);
	SetOrientOnClick(OBJECT_SELF, 0);
	ActionPlayAnimation(30, 1.0, (-1.0));
}
