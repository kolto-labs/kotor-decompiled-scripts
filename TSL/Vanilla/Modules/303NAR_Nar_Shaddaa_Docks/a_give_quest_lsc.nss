#include "k_inc_utility"
#include "k_inc_tres_old"

void main() {
	int int1 = 1;
	string string1 = "lspart0";
	string string2;
	string sParam = GetScriptStringParameter();
	object object1 = OBJECT_SELF;
	object object2 = OBJECT_SELF;
	if (GetJournalEntry("LightsaberQuest") < 40) {
		int1;
		while (GetIsObjectValid(object1)) {
			string2 = (string1 + IntToString(int1));
			object1 = GetItemPossessedBy(GetPartyLeader(), string2);
			(int1++);
		}
		AddJournalQuestEntry("LightsaberQuest", (10 * int1), 0);
	}
	else {
		string2 = GetTreasureSpecific(((GetGlobalNumber("G_PC_LEVEL") - 2) + Random(5)), 140);
	}
	CreateItemOnObject(string2, object2, 1, 0);
}
