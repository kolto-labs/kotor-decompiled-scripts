#include "k_inc_generic"
#include "k_inc_utility"


void main() {
	
	int nUser = GetUserDefinedEventNumber();
	
	if (nUser == 1007)
		{
			AddJournalQuestEntry("k_jagi", 20, 0);
		}
}
