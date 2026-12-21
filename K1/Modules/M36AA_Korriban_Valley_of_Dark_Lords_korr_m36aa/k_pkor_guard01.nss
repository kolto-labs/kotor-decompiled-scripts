#include "k_inc_kor36"

int StartingConditional() {
	int bResult;
	object oPC = GetFirstPC();
	object oSithPass = GetItemPossessedBy(oPC, "k35_itm_sithpass");
	bResult = (((GetYuthuraState1() == 2) && (GetJoinSith() > 0)) && GetIsObjectValid(oSithPass));
	return bResult;
}
