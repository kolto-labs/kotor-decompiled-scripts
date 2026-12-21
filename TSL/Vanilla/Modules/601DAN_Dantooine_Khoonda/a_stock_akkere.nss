#include "k_inc_quest_hk_old"

void main() {
	if ((GetLocalBoolean(OBJECT_SELF, 58) == 0)) {
		SetLocalBoolean(OBJECT_SELF, 58, 1);
		int int2;
		int int3;
		int int4 = 1;
		string string1;
		GiveHKPart("store_adum001");
		string1 = GetTreasureNormal((Random(15) + 1), 500);
		CreateItemOnObject(string1, GetObjectByTag("store_adum001", 0), int4, 0);
		string1 = GetTreasureNormal((Random(15) + 1), 500);
		CreateItemOnObject(string1, GetObjectByTag("store_adum001", 0), int4, 0);
		string1 = GetTreasureNormal((Random(15) + 1), 500);
		CreateItemOnObject(string1, GetObjectByTag("store_adum001", 0), int4, 0);
		string1 = GetTreasureNormal((Random(15) + 1), 500);
		CreateItemOnObject(string1, GetObjectByTag("store_adum001", 0), int4, 0);
		int2;
		while ((int2 < 21)) {
			{
				string string6 = GetTreasureNormal(int2, 500);
				int4 = 1;
				if (((int3 = FindSubString(string6, "[")) >= 0)) {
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
