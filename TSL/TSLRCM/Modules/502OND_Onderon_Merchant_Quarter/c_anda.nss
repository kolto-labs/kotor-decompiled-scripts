#include "k_inc_utility"

int StartingConditional() {
	int nParam1 = GetScriptParameter(1);
	switch (nParam1) {
		case 0:
			if ((GetGlobalNumber("502OND_Vocal_Vaklu") == 1) && (!GetLocalBoolean(OBJECT_SELF, 10))) {
				return 1;
			}
			break;
		case 1:
			if (IsDark() && (!GetLocalBoolean(OBJECT_SELF, 10))) {
				return 1;
			}
			break;
		case 2:
			if (GetLocalBoolean(OBJECT_SELF, 10)) {
				return 1;
			}
			break;
		case 3:
			if (GetJournalEntry("docalibi") > 10) {
				return 1;
			}
			break;
	}
	return 0;
}
