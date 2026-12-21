#include "k_inc_utility"
#include "k_inc_fab"

void main() {
	int nParam1 = GetScriptParameter(1);
	int int3;
	object oBostuco;
	switch (nParam1) {
		case 0:
			int3 = GetJournalEntry("matter_leader");
			AddJournalQuestEntry("matter_leader", (int3 + 10), 0);
			break;
		case 1:
			FAB_Spawn("npc_ond_soldier", 1);
			FAB_Spawn("npc_ond_soldier", 2);
			oBostuco = FAB_Spawn("npc_cp_replace", 0);
			DelayCommand(0.1, SetLocalBoolean(oBostuco, 50, 1));
			break;
		case 2:
			UT_DarkHigh(GetPCSpeaker());
			SetLocalBoolean(OBJECT_SELF, 51, 1);
			oBostuco = GetObjectByTag("g_anda", 0);
			SetLocalBoolean(oBostuco, 41, 1);
			oBostuco = GetObjectByTag("bostuco", 0);
			if (GetIsObjectValid(oBostuco)) {
				int3 = GetJournalEntry("matter_leader");
				AddJournalQuestEntry("matter_leader", (int3 + 10), 0);
				SetGlobalNumber("502OND_Captain_Killer", (GetGlobalNumber("502OND_Captain_Killer") + 1));
			}
			SetGlobalNumber("502OND_SkyRamp_Boom", 1);
			break;
		case 3:
			CreateItemOnObject("pl_iziz_security", GetFirstPC(), 1, 0);
			SetLocalBoolean(OBJECT_SELF, 51, 1);
			break;
		case 4:
			oBostuco = GetObjectByTag("g_anda", 0);
			SetLocalBoolean(oBostuco, 40, 1);
			break;
		case 5:
			oBostuco = GetObjectByTag("g_anda", 0);
			SetLocalBoolean(oBostuco, 42, 1);
			int3 = GetJournalEntry("matter_leader");
			AddJournalQuestEntry("matter_leader", (int3 + 10), 0);
			break;
		case 6:
			SetGlobalNumber("502OND_Gelesi_Cantina", 1);
			DestroyObject(GetObjectByTag("gelesi", 0), 0.0, 0, 0.0, 0);
			break;
		case 10:
			SetGlobalNumber("502OND_Vocal_Vaklu", 1);
			break;
		case 11:
			if ((!GetLocalBoolean(OBJECT_SELF, 57))) {
				SetLocalBoolean(OBJECT_SELF, 57, 1);
				GiveGoldToCreature(GetFirstPC(), 2500);
			}
			if ((!GetLocalBoolean(OBJECT_SELF, 56))) {
				SetLocalBoolean(OBJECT_SELF, 56, 1);
				GiveGoldToCreature(GetFirstPC(), 2500);
			}
			if ((!GetLocalBoolean(OBJECT_SELF, 55))) {
				SetLocalBoolean(OBJECT_SELF, 55, 1);
				GiveGoldToCreature(GetFirstPC(), 2500);
			}
			break;
	}
}
