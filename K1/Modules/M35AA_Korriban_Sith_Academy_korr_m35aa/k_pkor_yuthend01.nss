#include "k_inc_kor35"

void main() {

	SetYuthuraState1(3);

	object oSpeaker = GetPCSpeaker();

	AdjustAlignment(oSpeaker, ALIGNMENT_DARK_SIDE, 10);

	ChangeToStandardFaction(OBJECT_SELF, STANDARD_FACTION_HOSTILE_1);

	object oPass = GetItemPossessedBy(oSpeaker, "k35_itm_sithpass");

	if (GetIsObjectValid(oPass))
		{
			DestroyObject(oPass);
		}
}
