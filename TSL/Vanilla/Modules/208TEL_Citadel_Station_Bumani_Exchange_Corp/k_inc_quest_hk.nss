#include "k_inc_utility"
#include "k_inc_treasure"

void main() {
	int int1 = 1;
	string string1 = "hkpart0";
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
	if (GetJournalEntry("RebuildHK47") < 80) {
		int1;
		while (GetIsObjectValid(object1)) {
			string2 = (string1 + IntToString(int1));
			object1 = GetItemPossessedBy(GetPartyLeader(), string2);
			(int1++);
		}
	}
	CreateItemOnObject(string2, oLeader, 1, 0);
}
