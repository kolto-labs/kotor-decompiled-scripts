#include "k_inc_tar"

int StartingConditional() {
	int int1 = (TAR_GetWearingSithArmor(OBJECT_INVALID) && (!GetGlobalBoolean("TAR_DISGUISEXP")));
	return int1;
}
