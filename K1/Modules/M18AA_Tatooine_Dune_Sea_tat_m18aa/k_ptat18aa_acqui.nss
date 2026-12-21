#include "k_inc_tat"
#include "k_inc_tat_disguise"

void main() {
	object oPC = GetFirstPC();
	object oAcquiredItem = GetModuleItemAcquired();
	if (((GetTag(oAcquiredItem) == "tat17_sandperdis") && GetIsObjectValid(GetItemPossessedBy(oPC, "tat17_sandperdis")))) {
		AddJournalQuestEntry("tat17ag_sandbounty", 40, 0);
	}
	if (((GetGlobalBoolean("tat_TuskenMad") == 1) || (GetGlobalBoolean("tat_TuskenJob") == 1))) {
		RemoveSandpeopleDisguiseEarly();
	}
}
