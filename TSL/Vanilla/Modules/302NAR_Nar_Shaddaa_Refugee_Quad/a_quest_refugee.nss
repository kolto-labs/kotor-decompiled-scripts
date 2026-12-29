#include "k_inc_utility"

void main() {
	int int1 = GetJournalEntry("30004");
	int int3 = GetJournalEntry("30003");
	int nGlobal = GetGlobalNumber("302NAR_Saquesh");
	int int7 = int1;
	if ((int1 == 0)) {
		if ((nGlobal == 0)) {
			if ((int3 == 11)) {
				int7 = 21;
			}
			if ((int3 == 12)) {
				int7 = 22;
			}
			if ((int3 == 22)) {
				int7 = 20;
			}
		}
		else {
			if ((nGlobal == 1)) {
				int7 = 31;
				if ((int3 == 11)) {
					int7 = 41;
				}
				if ((int3 == 12)) {
					int7 = 40;
				}
			}
			else {
				if ((nGlobal == 2)) {
					int7 = 32;
					if ((int3 == 22)) {
						int7 = 42;
					}
					if ((int3 == 12)) {
						int7 = 44;
					}
				}
			}
		}
		if ((int7 != int1)) {
			AddJournalQuestEntry("30004", int7, 1);
			if ((int7 >= 40)) {
				GivePlotXP("Nar_Shaddaa_Plot_Base_XP", 150);
				UT_LightMed(GetFirstPC());
			}
		}
	}
}
