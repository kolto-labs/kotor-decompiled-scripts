#include "k_inc_utility"
#include "k_inc_tres_old"

void main() {
	if (GetLocalBoolean(OBJECT_SELF, 58) == FALSE) {
		SetLocalBoolean(OBJECT_SELF, 58, 1);
		int int2;
		int int3;
		int int4 = 1;
		string string1 = GetTreasureNormal((Random(15) + 1), 110);
		CreateItemOnObject(string1, GetObjectByTag("store_adum", 0), int4, 0);
		string1 = GetTreasureNormal((Random(15) + 1), 120);
		CreateItemOnObject(string1, GetObjectByTag("store_adum", 0), int4, 0);
		string1 = GetTreasureNormal((Random(15) + 1), 130);
		CreateItemOnObject(string1, GetObjectByTag("store_adum", 0), int4, 0);
		string1 = GetTreasureNormal((Random(15) + 1), 200);
		CreateItemOnObject(string1, GetObjectByTag("store_adum", 0), int4, 0);
		string1 = GetTreasureNormal((Random(15) + 1), 200);
		CreateItemOnObject(string1, GetObjectByTag("store_adum", 0), int4, 0);
		string1 = GetTreasureNormal((Random(20) + 1), 310);
		CreateItemOnObject(string1, GetObjectByTag("store_adum", 0), int4, 0);
		string1 = GetTreasureNormal((Random(20) + 1), 320);
		CreateItemOnObject(string1, GetObjectByTag("store_adum", 0), int4, 0);
		string1 = GetTreasureNormal((Random(20) + 1), 330);
		CreateItemOnObject(string1, GetObjectByTag("store_adum", 0), int4, 0);
		string1 = GetTreasureNormal((Random(20) + 1), 300);
		CreateItemOnObject(string1, GetObjectByTag("store_adum", 0), int4, 0);
		string1 = GetTreasureNormal((Random(20) + 1), 300);
		CreateItemOnObject(string1, GetObjectByTag("store_adum", 0), int4, 0);
		string1 = GetTreasureNormal((Random(20) + 1), 300);
		CreateItemOnObject(string1, GetObjectByTag("store_adum", 0), int4, 0);
		string1 = GetTreasureNormal((Random(15) + 1), 400);
		CreateItemOnObject(string1, GetObjectByTag("store_adum", 0), int4, 0);
		string1 = GetTreasureNormal((Random(15) + 1), 400);
		CreateItemOnObject(string1, GetObjectByTag("store_adum", 0), int4, 0);
		int2;
		while (int2 < 21) {
			{
				string string15 = GetTreasureNormal(int2, 100);
				if (int2 < 10) {
				int4 = (Random(2) + 1);
				}
				else {
				int4 = 1;
				}
				if ((int3 = FindSubString(string15, "[")) >= 0) {
				int4 = StringToInt(GetSubString(string15, (int3 + 1), 4));
				string1 = GetSubString(string15, 0, int3);
				}
				else {
				string1 = string15;
				}
				CreateItemOnObject(string1, GetObjectByTag("store_adum", 0), int4, 0);
			}
			(int2++);
		}
	}
}
