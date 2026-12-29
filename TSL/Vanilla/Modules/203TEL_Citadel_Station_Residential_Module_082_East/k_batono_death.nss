#include "k_inc_switch"
#include "k_inc_utility"

void main() {
	ExecuteScript("k_ai_master", OBJECT_SELF, KOTOR_DEFAULT_EVENT_ON_DEATH);
	if (GetGlobalNumber("202TEL_Batono") == 9) {
		AddJournalQuestEntry("batono", 66, 0);
		SetGlobalNumber("202TEL_Batono", 10);
	}
	if (GetGlobalNumber("202TEL_Batono") == 8) {
		SetGlobalNumber("202TEL_Batono", 11);
		if (GetIsObjectValid(GetObjectByTag("merc1_batono", 0))) {
			SetLocalBoolean(GetObjectByTag("merc1_batono", 0), 37, 1);
			AssignCommand(GetObjectByTag("merc1_batono", 0), ClearAllActions());
			AssignCommand(GetObjectByTag("merc1_batono", 0), ActionStartConversation(GetFirstPC(), "", 0, 0, 0, "", "", "", "", "", "", 0, 0xFFFFFFFF, 0xFFFFFFFF, 0));
		}
		else {
			if (GetIsObjectValid(GetObjectByTag("merc2_batono", 0))) {
				SetLocalBoolean(GetObjectByTag("merc2_batono", 0), 37, 1);
				AssignCommand(GetObjectByTag("merc2_batono", 0), ClearAllActions());
				AssignCommand(GetObjectByTag("merc2_batono", 0), ActionStartConversation(GetFirstPC(), "", 0, 0, 0, "", "", "", "", "", "", 0, 0xFFFFFFFF, 0xFFFFFFFF, 0));
			}
			else {
				AddJournalQuestEntry("batono", 63, 0);
			}
		}
	}
	UT_DarkSml(GetPartyLeader());
}
