#include "k_inc_utility"

void main() {
	SetLocalBoolean(OBJECT_SELF, 10, 1);
	string string1 = "403DXN_TechSupport";
	SetGlobalNumber(string1, (GetGlobalNumber(string1) + 1));
	SetGlobalNumber("403DXN_TS_Telecomp", 1);
	if ((GetJournalEntry("tsupport") == 20)) {
		AddJournalQuestEntry("tsupport", 40, 0);
	}
	else {
		AddJournalQuestEntry("tsupport", 30, 0);
	}
	int nLevel = GetHitDice(GetFirstPC());
	GiveXPToCreature(GetFirstPC(), (nLevel * 25));
	DestroyObject(GetObjectByTag("radar_smoke", 0), 0.0, 0, 0.0, 0);
	DestroyObject(GetObjectByTag("radar_spark", 0), 0.0, 0, 0.0, 0);
	DestroyObject(GetObjectByTag("radar_spark", 1), 0.0, 0, 0.0, 0);
	PlayRoomAnimation("403dxnd", 2);
}
