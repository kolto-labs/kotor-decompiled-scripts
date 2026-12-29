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
		sub1("store_adum001");
		string1 = GetTreasureNormal((Random(15) + 1), 500);
		CreateItemOnObject(string1, GetObjectByTag("store_adum001", 0), int4, 0);
		string1 = GetTreasureNormal((Random(15) + 1), 500);
		CreateItemOnObject(string1, GetObjectByTag("store_adum001", 0), int4, 0);
		string1 = GetTreasureNormal((Random(15) + 1), 500);
		CreateItemOnObject(string1, GetObjectByTag("store_adum001", 0), int4, 0);
		string1 = GetTreasureNormal((Random(15) + 1), 500);
		CreateItemOnObject(string1, GetObjectByTag("store_adum001", 0), int4, 0);
		int2;
		while (int2 < 21) {
			{
				string string6 = GetTreasureNormal(int2, 500);
				int4 = 1;
				if ((int3 = FindSubString(string6, "[")) >= 0) {
				int4 = StringToInt(GetSubString(string6, (int3 + 1), 4));
				string1 = GetSubString(string6, 0, int3);
				}
				else {
				string1 = string6;
				}
				CreateItemOnObject(string1, GetObjectByTag("store_adum001", 0), int4, 0);
			}
			int2 = (int2 + 2);
		}
	}
}
