#include "k_inc_utility"
#include "k_inc_generic"

void main() {
	SetGlobalBoolean("UNK_DISRUPT_OFF", 1);
	if ((GetGlobalBoolean("UNK_DISRUPT_OFF") && GetGlobalBoolean("UNK_SHIELD_OFF"))) {
		SetLocked(GetObjectByTag("unk44_tpllckdoor", 0), 0);
		if ((GetGlobalNumber("G_FinalChoice") == 1)) {
			AddJournalQuestEntry("k_starforge", 70, 0);
			AddJournalQuestEntry("unk_trapped", 98, 0);
		}
		else {
			AddJournalQuestEntry("k_starforge", 75, 0);
			AddJournalQuestEntry("unk_trapped", 99, 0);
		}
	}
}
