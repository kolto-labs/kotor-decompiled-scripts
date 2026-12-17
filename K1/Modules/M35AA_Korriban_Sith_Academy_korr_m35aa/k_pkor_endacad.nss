#include "k_inc_kor35"

void main() {

	SetYuthuraState1(1);
	SetTestState(10);

	object oPC = GetFirstPC();
	object oEnt = GetObjectByTag("k35_way_entrance", 0);

	AssignCommand(oPC, ActionJumpToObject(oEnt, TRUE));

	if (GetIsObjectValid(GetItemPossessedBy(oPC, "k35_itm_sithpass")))
		{
			DestroyObject(GetItemPossessedBy(oPC, "k35_itm_sithpass"));
		}
}
