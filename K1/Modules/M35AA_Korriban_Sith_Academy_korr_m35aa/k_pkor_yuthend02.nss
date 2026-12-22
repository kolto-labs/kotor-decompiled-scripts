#include "k_inc_kor35"

void SetYuthuraState(int intParam1) {
	SetGlobalNumber("KOR_YUTHURA1", intParam1);
}

void main() {

	SetYuthuraState(3);

	object oPC = GetFirstPC();
	object oPass = GetItemPossessedBy(oPC, "k35_itm_sithpass");

	if (GetIsObjectValid(oPass))
		{
			DestroyObject(oPass);
		}

	object oWP = GetObjectByTag("k35_way_yuthura", 0);

	ActionMoveToObject(oWP);
	DelayCommand(6.0, DestroyObject(OBJECT_SELF));
}
