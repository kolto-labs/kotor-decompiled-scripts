#include "k_inc_tat"

 void main() {
 	if ((GetTalkedToConserveGlobal() == 1)) {
 		AddJournalQuestEntry("tat17ag_sandbounty", 15, 0);
 	}
 	else {
 		AddJournalQuestEntry("tat17ag_sandbounty", 10, 0);
 	}
 }
