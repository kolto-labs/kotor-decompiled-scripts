#include "k_inc_tat"

 void main() {
 	object oPC = GetFirstPC();
 	object object3 = GetModuleItemAcquired();
 	if (((GetTag(object3) == "tat20_gaffichief") && GetIsObjectValid(GetItemPossessedBy(oPC, "tat20_gaffichief")))) {
 		AddJournalQuestEntry("tat17ag_sandbounty", 127, 0);
 	}
 	if (((GetTag(object3) == "tat20aa_westmap") && GetIsObjectValid(GetItemPossessedBy(oPC, "tat20aa_westmap")))) {
 		SetKraytMapGlobal(1);
 		AddJournalQuestEntry("tat17_starmap", 30, 0);
 	}
 	if (((GetTag(object3) == "tat20_banthafod") && GetIsObjectValid(GetItemPossessedBy(oPC, "tat20_banthafod")))) {
 		if ((GetJournalEntry("tat18ac_dragonhunt") > 0)) {
 			AddJournalQuestEntry("tat18ac_dragonhunt", 30, 0);
 		}
 	}
 }
