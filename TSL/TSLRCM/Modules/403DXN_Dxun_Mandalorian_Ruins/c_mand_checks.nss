#include "k_inc_utility"

int StartingConditional() {
	int nParam1 = GetScriptParameter(1);
	int nParam2 = GetScriptParameter(2);
	ClearAllActions();
	SetGlobalNumber("403DXN_Camp_Visited", 1);
	switch (nParam1) {
		case 0:
			if (((GetJournalEntry("scouthunt") == 99) && (!GetLocalBoolean(OBJECT_SELF, 54)))) {
				return 1;
			}
			if (((nParam2 == 1) && (GetJournalEntry("scouthunt") == 99))) {
				return 1;
			}
			break;
		case 1:
			if (((UT_GetTalkedToBooleanFlag(OBJECT_SELF) == 0) && (GetGlobalNumber("402DXN_Sentry_Killer") == 1))) {
				return 1;
			}
			break;
		case 2:
			if (((GetJournalEntry("battle_circle") == 90) && (!GetLocalBoolean(OBJECT_SELF, 58)))) {
				return 1;
			}
			break;
	}
	return 0;
}
