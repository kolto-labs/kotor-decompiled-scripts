#include "k_inc_utility"
#include "k_inc_tres_old"

// Prototypes
void sub1(string stringParam1);

void sub1(string stringParam1) {
	int int1 = 1;
	string string1 = "hkpart0";
	string string2;
	string string3 = "";
	object object1 = OBJECT_SELF;
	object object2;
	if (string3 != "") {
		object2 = GetObjectByTag(string3, 0);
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
		object oM_chano = GetObjectByTag("m_chano", 0);
		sub1("m_chano");
		int2;
		while (int2 < 20) {
			{
				string string2 = GetTreasureNormal(int2, 500);
				if (int2 < 10) {
				int4 = (Random(2) + 1);
				}
				else {
				int4 = 1;
				}
				if ((int3 = FindSubString(string2, "[")) >= 0) {
				int4 = StringToInt(GetSubString(string2, (int3 + 1), 4));
				string1 = GetSubString(string2, 0, int3);
				}
				else {
				string1 = string2;
				}
				CreateItemOnObject(string1, oM_chano, int4, 0);
			}
			(int2++);
		}
	}
}
