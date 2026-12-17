#include "k_inc_debug"

void main() {
	object oPC = GetFirstPC();
	object object3 = GetModuleItemAcquired();
	if (((GetTag(object3) == "tar10_accelerator") && GetIsObjectValid(GetItemPossessedBy(oPC, "tar10_accelerator")))) {
		Db_PostString("Got It!", 7, 7, 5.0);
		AddJournalQuestEntry("tar_bastsearch", 47, 0);
	}
}
