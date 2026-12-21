#include "k_inc_utility"

void main() {
	int nParam1 = GetScriptParameter(1);
	int nParam2 = GetScriptParameter(2);
	int int5;
	switch (nParam1) {
		case 1:
			if ((GetGlobalNumber("502OND_First_Visa") == 0)) {
				int5 = 30;
			}
			else {
				int5 = 91;
			}
			if ((!nParam2)) {
				UT_LightHigh(GetPCSpeaker());
			}
			break;
		case 2:
			if ((GetGlobalNumber("502OND_First_Visa") == 0)) {
				int5 = 40;
			}
			else {
				int5 = 92;
			}
			if ((!nParam2)) {
				UT_LightMed(GetPCSpeaker());
			}
			GiveGoldToCreature(GetFirstPC(), 500);
			break;
		case 3:
			if ((GetGlobalNumber("502OND_First_Visa") == 0)) {
				int5 = 50;
			}
			else {
				int5 = 93;
			}
			break;
		case 4:
			if ((GetGlobalNumber("502OND_First_Visa") == 0)) {
				int5 = 60;
			}
			else {
				int5 = 94;
			}
			if ((!nParam2)) {
				UT_LightHigh(GetPCSpeaker());
			}
			break;
		case 5:
			if ((GetGlobalNumber("502OND_First_Visa") == 0)) {
				int5 = 70;
			}
			else {
				int5 = 95;
			}
			if ((!nParam2)) {
				UT_DarkMed(GetPCSpeaker());
			}
			break;
	}
	AddJournalQuestEntry("starportvisa", int5, 0);
	SetGlobalNumber("502OND_First_Visa", 1);
	if (GetIsObjectValid(GetItemPossessedBy(GetFirstPC(), "pl_visa"))) {
		DestroyObject(GetItemPossessedBy(GetFirstPC(), "pl_visa"), 0.0, 0, 0.0, 0);
	}
	else {
		DestroyObject(GetItemPossessedBy(GetFirstPC(), "pl_visa_sliced"), 0.0, 0, 0.0, 0);
	}
}
