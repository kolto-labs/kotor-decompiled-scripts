#include "k_inc_utility"
#include "k_inc_tres_old"

void main() {
	if (GetLocalBoolean(OBJECT_SELF, 58) == FALSE) {
		SetLocalBoolean(OBJECT_SELF, 58, 1);
		int int2;
		int int3;
		int int4 = 1;
		string string1;
		CreateItemOnObject(GetTreasureNormal((Random(15) + 1), 100), GetObjectByTag("OondarStore", 0), int4, 0);
		CreateItemOnObject(GetTreasureNormal((Random(22) + 1), 100), GetObjectByTag("OondarStore", 0), int4, 0);
		CreateItemOnObject(GetTreasureNormal((Random(22) + 1), 100), GetObjectByTag("OondarStore", 0), int4, 0);
		CreateItemOnObject(GetTreasureNormal((Random(15) + 1), 200), GetObjectByTag("OondarStore", 0), int4, 0);
		CreateItemOnObject(GetTreasureNormal((Random(15) + 1), 300), GetObjectByTag("OondarStore", 0), int4, 0);
		CreateItemOnObject(GetTreasureNormal((Random(15) + 1), 400), GetObjectByTag("OondarStore", 0), int4, 0);
		int2;
		while (int2 < 25) {
			{
				string string8 = GetTreasureNormal(int2, 0);
				if (int2 < 10) {
				int4 = (Random(2) + 1);
				}
				else {
				int4 = 1;
				}
				if ((int3 = FindSubString(string8, "[")) >= 0) {
				int4 = StringToInt(GetSubString(string8, (int3 + 1), 4));
				string1 = GetSubString(string8, 0, int3);
				}
				else {
				string1 = string8;
				}
				CreateItemOnObject(string1, GetObjectByTag("OondarStore", 0), int4, 0);
			}
			int2 = (int2 + 2);
		}
	}
}
