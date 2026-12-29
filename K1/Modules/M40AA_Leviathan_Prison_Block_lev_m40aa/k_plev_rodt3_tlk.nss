#include "k_inc_utility"

int StartingConditional() {
	int int1 = ((GetTag(GetPCSpeaker()) == "T3M4") && (UT_GetTalkedToBooleanFlag(OBJECT_SELF) == TRUE));
	return int1;
}
