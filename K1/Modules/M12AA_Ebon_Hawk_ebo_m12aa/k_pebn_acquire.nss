#include "k_inc_utility"

void main() {
	object oPC = GetFirstPC();
	object object3 = GetModuleItemAcquired();
	if ((GetTag(object3) == "ebo_spice")) {
		AddJournalQuestEntry("ebo46_unfinishedbusiness", 12, 0);
	}
}
