#include "k_inc_utility"

// Prototypes
int sub3();
int sub2();
int sub1();

int sub3() {
	int nAlign = GetGoodEvilValue(GetPCSpeaker());
	if (((nAlign >= 0) && (nAlign < 20))) {
		return 1;
	}
	else {
		return 0;
	}
}

int sub2() {
	int nAlign = GetGoodEvilValue(GetPCSpeaker());
	if (((nAlign >= 20) && (nAlign < 40))) {
		return 1;
	}
	else {
		return 0;
	}
}

int sub1() {
	if ((sub2() || sub3())) {
		return 1;
	}
	else {
		return 0;
	}
}

int StartingConditional() {
	int nParam1 = GetScriptParameter(1);
	switch (nParam1) {
		case 0:
			if (((GetGlobalNumber("502OND_Vocal_Vaklu") == 1) && (!GetLocalBoolean(OBJECT_SELF, 10)))) {
				return 1;
			}
			break;
		case 1:
			if ((sub1() && (!GetLocalBoolean(OBJECT_SELF, 10)))) {
				return 1;
			}
			break;
		case 2:
			if (GetLocalBoolean(OBJECT_SELF, 10)) {
				return 1;
			}
			break;
		case 3:
			if ((GetJournalEntry("docalibi") > 10)) {
				return 1;
			}
			break;
	}
	return 0;
}
