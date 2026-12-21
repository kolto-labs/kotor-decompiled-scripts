#include "k_inc_debug"

void main() {
	object oPC = GetFirstPC();
	object oItem = GetModuleItemAcquired();
	if (((GetTag(oItem) == "tar10_accelerator") && GetIsObjectValid(GetItemPossessedBy(oPC, "tar10_accelerator")))) {
		Db_PostString("Got It!", 7, 7, 5.0);
		AddJournalQuestEntry("tar_bastsearch", 47, 0);
	}
}
