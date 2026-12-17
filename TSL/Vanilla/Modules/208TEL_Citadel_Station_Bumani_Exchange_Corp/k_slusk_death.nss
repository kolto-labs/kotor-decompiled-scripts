#include "k_inc_switch"

void main() {
	ExecuteScript("k_ai_master", OBJECT_SELF, KOTOR_DEFAULT_EVENT_ON_DEATH);
	IncrementGlobalNumber("203TEL_Slusk_Number", 1);
	IncrementGlobalNumber("203TEL_Total_Number", 1);
	SetGlobalBoolean("203TEL_Slusk_Dead", 1);
	if ((GetGlobalNumber("203TEL_ExchangeChoice") == 1)) {
		if ((GetGlobalNumber("203TEL_Slusk_Number") == 3)) {
			SetLocalBoolean(GetObjectByTag("203_luxa", 0), 36, 1);
			AssignCommand(GetObjectByTag("203_luxa", 0), ClearAllActions());
			AssignCommand(GetObjectByTag("203_luxa", 0), ActionStartConversation(GetFirstPC(), "", 0, 0, 0, "", "", "", "", "", "", 0, 0xFFFFFFFF, 0xFFFFFFFF, 0));
		}
	}
	else {
		if ((GetGlobalNumber("203TEL_ExchangeChoice") == 3)) {
			if ((GetGlobalNumber("203TEL_Total_Number") >= 7)) {
				if (IsNPCPartyMember(0)) {
					ExecuteScript("a_slusk_set", GetFirstPC(), 0xFFFFFFFF);
					SetLocalBoolean(GetObjectByTag("atton", 0), 36, 1);
					AssignCommand(GetObjectByTag("atton", 0), ClearAllActions());
					AssignCommand(GetObjectByTag("atton", 0), ActionStartConversation(GetFirstPC(), "203atton", 0, 0, 0, "", "", "", "", "", "", 0, 0xFFFFFFFF, 0xFFFFFFFF, 0));
				}
				else {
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
