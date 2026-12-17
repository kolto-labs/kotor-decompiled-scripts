#include "k_inc_tat"

void main() {
	object oPC = GetFirstPC();
	object oItem = GetModuleItemAcquired();
	if ((((GetTag(oItem) == "ptar_sitharmor") && (GetGlobalBoolean("Tar_Sith_XP") == 0)) && GetIsObjectValid(GetItemPossessedBy(oPC, "ptar_sitharmor")))) {
		GivePlotXP("tar_misc", 30);
		SetGlobalBoolean("Tar_Sith_XP", 1);
	}
}
