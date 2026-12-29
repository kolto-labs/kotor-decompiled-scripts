#include "k_inc_utility"

void main() {
	SetLocalBoolean(OBJECT_SELF, 10, 1);
	DestroyObject(GetObjectByTag("ESparkSm", 0), 0.0, 0, 0.0, 0);
	DestroyObject(GetObjectByTag("ESparkSm", 1), 0.0, 0, 0.0, 0);
	DestroyObject(GetObjectByTag("ESparkSm", 2), 0.0, 0, 0.0, 0);
	DestroyObject(GetObjectByTag("SWireWal", 0), 0.0, 0, 0.0, 0);
	string string1 = "403DXN_TechSupport";
	SetGlobalNumber(string1, (GetGlobalNumber(string1) + 1));
	SetGlobalNumber("403DXN_TS_Wires", 1);
	if ((GetJournalEntry("tsupport") == 30)) {
		AddJournalQuestEntry("tsupport", 40, 0);
	}
	else {
		AddJournalQuestEntry("tsupport", 20, 0);
	}
}
