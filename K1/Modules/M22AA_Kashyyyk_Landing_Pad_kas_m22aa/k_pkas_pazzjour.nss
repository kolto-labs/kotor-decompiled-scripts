#include "k_inc_utility"
#include "k_inc_generic"

int StartingConditional() {
	if ((GetJournalEntry("k_pazaak") == 0)) {
		return 1;
	}
	else {
		return 0;
	}
}
