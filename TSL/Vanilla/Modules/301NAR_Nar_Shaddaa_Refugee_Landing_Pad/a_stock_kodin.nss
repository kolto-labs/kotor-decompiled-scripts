#include "k_inc_utility"
#include "k_inc_tres_old"

// Prototypes
void sub1(string stringParam1);

void sub1(string stringParam1) {
	int int1 = 1;
	string string1 = "hkpart0";
	string string2;
	object object1 = OBJECT_SELF;
	object object2;
	if (stringParam1 != "") {
		object2 = GetObjectByTag(stringParam1, 0);
	}
	else {
		object2 = OBJECT_SELF;
	}
	if (GetJournalEntry("RebuildHK47") < 80) {
		int1;
		while (GetIsObjectValid(object1)) {
			string2 = (string1 + IntToString(int1));
			object1 = GetItemPossessedBy(GetPartyLeader(), string2);
			(int1++);
		}
	}
	CreateItemOnObject(string2, object2, 1, 0);
}

void main() {
	if (GetLocalBoolean(OBJECT_SELF, 58) == FALSE) {
		SetLocalBoolean(OBJECT_SELF, 58, 1);
		int int2;
		int int3;
		int int4 = 1;
		string string1;
		sub1("KodinStore");
		int2;
		while (int2 < 23) {
			{
				string string2 = GetTreasureNormal(int2, 500);
				int4 = 1;
				if ((int3 = FindSubString(string2, "[")) >= 0) {
				int4 = StringToInt(GetSubString(string2, (int3 + 1), 4));
				string1 = GetSubString(string2, 0, int3);
				}
				else {
				string1 = string2;
				}
				CreateItemOnObject(string1, GetObjectByTag("KodinStore", 0), int4, 0);
			}
			int2 = (int2 + 2);
		}
	}
}
