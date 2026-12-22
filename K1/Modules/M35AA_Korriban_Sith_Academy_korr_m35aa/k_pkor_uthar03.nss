#include "k_inc_kor35"

void main() {

	SetYuthuraState1(3);
	SetTestState(10);
	SetSithHostile(1);

	AdjustAlignment(GetPCSpeaker(), ALIGNMENT_DARK_SIDE, 10);

	ChangeToStandardFaction(OBJECT_SELF, STANDARD_FACTION_HOSTILE_1);

	object oPC = GetFirstPC();

	if (GetIsObjectValid(GetItemPossessedBy(oPC, "k35_itm_sithpass")))
		{
			DestroyObject(GetItemPossessedBy(oPC, "k35_itm_sithpass"));
		}
}
