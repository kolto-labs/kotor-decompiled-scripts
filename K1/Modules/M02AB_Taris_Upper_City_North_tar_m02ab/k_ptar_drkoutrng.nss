#include "k_inc_tar"

int StartingConditional() {
	int int1;
	object oDrunk021 = GetObjectByTag("drunk021", 0);
	object oDrunk022 = GetObjectByTag("drunk022", 0);
	int1 = ((GetDistanceBetween(oDrunk021, oDrunk022) > 10.0) && TAR_GetWearingSithArmor(OBJECT_INVALID));
	return int1;
}
