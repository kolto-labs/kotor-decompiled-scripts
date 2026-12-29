#include "k_inc_tat"

 int StartingConditional() {
 	if ((GetJournalEntry("k_pazaak") == 0)) {
 		return 1;
 	}
 	else {
 		return 0;
 	}
 }
