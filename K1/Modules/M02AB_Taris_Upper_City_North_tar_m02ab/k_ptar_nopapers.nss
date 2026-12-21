#include "k_inc_utility"

int StartingConditional() {
	int bResult;
	int bHasPapersOrArmor = (GetIsObjectValid(GetItemPossessedBy(GetFirstPC(), "ptar_sithpapers")) || GetGlobalBoolean("TAR_SITHARMOR"));
	bResult = ((!bHasPapersOrArmor) || (!UT_GetTalkedToBooleanFlag(OBJECT_SELF)));
	return bResult;
}
