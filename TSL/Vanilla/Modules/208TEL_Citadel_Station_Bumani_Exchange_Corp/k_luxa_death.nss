#include "k_inc_switch"

void main() {
	ExecuteScript("k_ai_master", OBJECT_SELF, KOTOR_DEFAULT_EVENT_ON_DEATH);
	SetGlobalBoolean("207TEL_Destroy_Luxa", 1);
	IncrementGlobalNumber("203TEL_Luxa_Number", 1);
	IncrementGlobalNumber("203TEL_Total_Number", 1);
	if ((GetGlobalNumber("203TEL_ExchangeChoice") == 2)) {
		AurPostString("Luxa Death: Helping Slusk", 15, 15, 10.0);
		if ((GetGlobalNumber("203TEL_Luxa_Number") == 4)) {
			AurPostString("Luxa Death: Slusk Dialogue", 15, 16, 10.0);
			SetLocalBoolean(GetObjectByTag("203_slusk", 0), 37, 1);
			AssignCommand(GetObjectByTag("203_slusk", 0), ClearAllActions());
			AssignCommand(GetObjectByTag("203_slusk", 0), ActionStartConversation(GetFirstPC(), "", 0, 0, 0, "", "", "", "", "", "", 0, 0xFFFFFFFF, 0xFFFFFFFF, 0));
		}
	}
	else {
		if ((GetGlobalNumber("203TEL_ExchangeChoice") == 3)) {
			AurPostString("Luxa Death: Killing Everyone", 15, 15, 10.0);
			if ((GetGlobalNumber("203TEL_Total_Number") >= 7)) {
				AurPostString("Luxa Death: Seven Dead", 15, 16, 10.0);
				if (IsNPCPartyMember(0)) {
					AurPostString("Luxa Death: Atton Firing a_slusk_set", 15, 17, 10.0);
					ExecuteScript("a_slusk_set", GetFirstPC(), 0xFFFFFFFF);
					SetLocalBoolean(GetObjectByTag("atton", 0), 36, 1);
					AssignCommand(GetObjectByTag("atton", 0), ClearAllActions());
					AssignCommand(GetObjectByTag("atton", 0), ActionStartConversation(GetFirstPC(), "203atton", 0, 0, 0, "", "", "", "", "", "", 0, 0xFFFFFFFF, 0xFFFFFFFF, 0));
				}
				else {
					AurPostString("Luxa Death: Atton NOT IN PARTY", 15, 17, 10.0);
					if ((GetGlobalNumber("203TEL_DroidInt_1") == 4)) {
						AddJournalQuestEntry("IthDip", 25, 0);
						AddJournalQuestEntry("luxa", 40, 0);
						SetGlobalNumber("203TEL_Exchange_M", 2);
						SetGlobalNumber("203TEL_Habat", 7);
					}
					if ((GetGlobalNumber("203TEL_DroidInt_1") == 5)) {
						AddJournalQuestEntry("luxa", 40, 0);
						SetGlobalNumber("200TEL_CzerkaM_Exch", 20);
						AddJournalQuestEntry("exchange", 50, 0);
					}
				}
			}
		}
	}
}
