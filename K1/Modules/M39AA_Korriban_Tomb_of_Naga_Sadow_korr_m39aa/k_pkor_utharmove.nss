#include "k_inc_kor39"

void main() {

	object oPC = GetFirstPC();
	object oSaber = GetItemPossessedBy(oPC, "k39_itm_cersaber");
	object oWP_Uthar = GetObjectByTag("k39_way_utharjmp", 0);
	object oWP_Yuthura = GetObjectByTag("k39_way_yuthjump", 0);
	object oUthar = GetObjectByTag("kor39_utharwynn", 0);
	object oYuthura = GetObjectByTag("kor39_yuthura", 0);

	if ((((((((GetEnteringObject() == oPC)
	&& GetIsObjectValid(oSaber))
	&& GetIsObjectValid(oUthar))
	&& GetIsObjectValid(oYuthura))
	&& (!GetIsDead(oUthar)))
	&& (!GetIsDead(oYuthura)))
	&& (!GetFlag())))
		{
			SetFlag(TRUE);
			AssignCommand(oUthar, ActionJumpToObject(oWP_Uthar));
			AssignCommand(oYuthura, ActionJumpToObject(oWP_Yuthura));
		}
}
