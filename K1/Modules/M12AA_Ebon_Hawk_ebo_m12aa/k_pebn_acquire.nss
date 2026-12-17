#include "k_inc_utility"

void main() {
	object oPC = GetFirstPC();
	object oItem = GetModuleItemAcquired();
	if ((GetTag(oItem) == "ebo_spice")) {
		AddJournalQuestEntry("ebo46_unfinishedbusiness", 12, 0);
	}
}
