#include "k_inc_utility"

int StartingConditional() {
	int int1 = ((GetTag(GetPCSpeaker()) == "T3M4") && (UT_GetTalkedToBooleanFlag(OBJECT_SELF) == 1));
	return int1;
}
