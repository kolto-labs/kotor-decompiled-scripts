#include "k_inc_switch"
#include "k_inc_utility"
#include "k_inc_tres_old"

void main() {
	if (!GetLocalBoolean(OBJECT_SELF, 30)) {
		ExecuteScript("a_gbl_react", OBJECT_SELF, 0);
	}
	ExecuteScript("k_ai_master", OBJECT_SELF, KOTOR_DEFAULT_EVENT_ON_DEATH);
	int int2 = 1;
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
		int2;
		while (GetIsObjectValid(object1)) {
			string2 = (string1 + IntToString(int2));
			object1 = GetItemPossessedBy(GetPartyLeader(), string2);
			(int2++);
		}
		AddJournalQuestEntry("LightsaberQuest", (10 * int2), 0);
	}
	else {
		string2 = GetTreasureSpecific(((GetGlobalNumber("G_PC_LEVEL") - 2) + Random(5)), 240);
	}
	CreateItemOnObject(string2, oLeader, 1, 0);
}
