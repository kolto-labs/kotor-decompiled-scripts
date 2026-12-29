#include "k_inc_utility"

void main() {
	int nParam1 = GetScriptParameter(1);
	int int3;
	switch (nParam1) {
		case 1:
			if ((GetGlobalNumber("502OND_First_Visa") == 0)) {
				int3 = 30;
			}
			else {
				int3 = 91;
			}
			UT_LightHigh(GetPCSpeaker());
			break;
		case 2:
			if ((GetGlobalNumber("502OND_First_Visa") == 0)) {
				int3 = 40;
			}
			else {
				int3 = 92;
			}
			break;
		case 3:
			if ((GetGlobalNumber("502OND_First_Visa") == 0)) {
				int3 = 50;
			}
			else {
				int3 = 93;
			}
			break;
		case 4:
			if ((GetGlobalNumber("502OND_First_Visa") == 0)) {
				int3 = 60;
			}
			else {
				int3 = 94;
			}
			break;
		case 5:
			if ((GetGlobalNumber("502OND_First_Visa") == 0)) {
				int3 = 70;
			}
			else {
				int3 = 95;
			}
			break;
	}
	AddJournalQuestEntry("starportvisa", int3, 0);
	SetGlobalNumber("502OND_First_Visa", 1);
	if (GetIsObjectValid(GetItemPossessedBy(GetFirstPC(), "pl_visa"))) {
		DestroyObject(GetItemPossessedBy(GetFirstPC(), "pl_visa"), 0.0, 0, 0.0, 0);
	}
	else {
		DestroyObject(GetItemPossessedBy(GetFirstPC(), "pl_visa_sliced"), 0.0, 0, 0.0, 0);
	}
}
