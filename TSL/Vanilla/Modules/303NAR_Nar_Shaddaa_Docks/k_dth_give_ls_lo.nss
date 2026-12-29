#include "k_inc_switch"
#include "k_inc_utility"
#include "k_inc_tres_old"

void main() {
	ExecuteScript("k_ai_master", OBJECT_SELF, KOTOR_DEFAULT_EVENT_ON_DEATH);
	if (GetJournalEntry("InterGRU") > 0) {
		if (GetJournalEntry("InterGRU") == 40) {
			AddJournalQuestEntry("InterGRU", 55, 1);
		}
		else {
			AddJournalQuestEntry("InterGRU", 45, 1);
		}
		GivePlotXP("Nar_Shaddaa_Plot_Base_XP", 50);
	}
	int int3 = 1;
	string string1 = "lspart0";
	string string2;
	string sParam = GetScriptStringParameter();
	object object1 = OBJECT_SELF;
	object oLeader;
	if (sParam != "") {
		oLeader = GetObjectByTag(sParam, 0);
	}
	else {
		oLeader = GetPartyLeader();
	}
	if (GetJournalEntry("LightsaberQuest") < 40) {
		int3;
		while (GetIsObjectValid(object1)) {
			string2 = (string1 + IntToString(int3));
			object1 = GetItemPossessedBy(GetPartyLeader(), string2);
			(int3++);
		}
		AddJournalQuestEntry("LightsaberQuest", (10 * int3), 0);
	}
	else {
		string2 = GetTreasureSpecific(((GetGlobalNumber("G_PC_LEVEL") - 2) + Random(5)), 240);
	}
	CreateItemOnObject(string2, oLeader, 1, 0);
	ExecuteScript("a_gbl_react", OBJECT_SELF, 0);
}
