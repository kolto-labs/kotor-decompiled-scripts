#include "k_inc_tar"

int StartingConditional() {
	return (TAR_GetWearingSithArmor(OBJECT_INVALID) && (UT_GetTalkedToBooleanFlag(OBJECT_SELF) == 0));
}
