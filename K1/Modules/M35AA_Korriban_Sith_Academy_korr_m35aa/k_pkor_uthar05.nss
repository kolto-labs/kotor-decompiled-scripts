#include "k_inc_kor35"

void main() {

	AdjustAlignment(GetPCSpeaker(), ALIGNMENT_DARK_SIDE, 10);

	SetSithHostile(3);

	object oYuth = GetObjectByTag("kor35_yuthura", 0);
	object oPC = GetFirstPC();

	if (GetIsObjectValid(GetItemPossessedBy(oPC, "k35_itm_sithpass")))
		{
			DestroyObject(GetItemPossessedBy(oPC, "k35_itm_sithpass"));
		}

	AssignCommand(oYuth, SpeakString("I am dead!"));
	SpeakString("I am dead!");
	DestroyObject(oYuth);

	SetYuthuraState1(3);
	SetTestState(10);

	DestroyObject(OBJECT_SELF);
}
