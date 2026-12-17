#include "k_inc_utility"
#include "k_inc_debug"

void main() {
	object oPC = GetFirstPC();
	object object3 = GetModuleItemAcquired();
	string string1 = IntToString(GetItemStackSize(GetItemPossessedBy(GetFirstPC(), "ptar_rukjournal")));
	AurPostString(GetTag(object3), 5, 10, 5.0);
	if ((GetTag(object3) == "ptar_rukjournal")) {
		AurPostString("First True", 5, 8, 5.0);
	}
	if ((GetGlobalNumber("Tar_Rukil") >= 20)) {
		AurPostString("Second True", 5, 9, 5.0);
	}
	if (((GetTag(object3) == "ptar_rukjournal") && (GetGlobalNumber("Tar_Rukil") >= 20))) {
		if ((GetItemStackSize(GetItemPossessedBy(GetFirstPC(), "ptar_rukjournal")) >= 2)) {
			Db_PostString("Adding entry 25", 6, 6, 6.0);
			AddJournalQuestEntry("tar_promisedland", 25, 0);
		}
		if ((GetItemStackSize(GetItemPossessedBy(GetFirstPC(), "ptar_rukjournal")) == 1)) {
			Db_PostString("Adding entry 22", 5, 5, 5.0);
			AddJournalQuestEntry("tar_promisedland", 22, 0);
		}
	}
}
