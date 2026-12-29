#include "k_inc_utility"
#include "k_inc_treas_k2"

void main() {
	if (GetLocalBoolean(OBJECT_SELF, 58) == FALSE) {
		SetLocalBoolean(OBJECT_SELF, 58, 1);
		int int2 = 6;
		int int3;
		int int4 = 1;
		string string1 = GetTreasureNormal((Random(5) + 5), 440);
		CreateItemOnObject(string1, GetObjectByTag("store_daraala", 0), int4, 0);
		string1 = GetTreasureNormal((Random(5) + 9), 440);
		CreateItemOnObject(string1, GetObjectByTag("store_daraala", 0), int4, 0);
		string1 = GetTreasureNormal((Random(5) + 13), 440);
		CreateItemOnObject(string1, GetObjectByTag("store_daraala", 0), int4, 0);
		string1 = GetTreasureNormal((Random(5) + 13), 244);
		CreateItemOnObject(string1, GetObjectByTag("store_daraala", 0), int4, 0);
		string1 = GetTreasureNormal((Random(5) + 13), 244);
		CreateItemOnObject(string1, GetObjectByTag("store_daraala", 0), int4, 0);
		int2;
		while (int2 < 21) {
			{
				string string7 = GetTreasureNormal(int2, 240);
				if (int2 < 10) {
				int4 = (Random(2) + 1);
				}
				else {
				int4 = 1;
				}
				if ((int3 = FindSubString(string7, "[")) >= 0) {
				int4 = StringToInt(GetSubString(string7, (int3 + 1), 4));
				string1 = GetSubString(string7, 0, int3);
				}
				else {
				string1 = string7;
				}
				CreateItemOnObject(string1, GetObjectByTag("store_daraala", 0), int4, 0);
			}
			(int2++);
		}
	}
}
