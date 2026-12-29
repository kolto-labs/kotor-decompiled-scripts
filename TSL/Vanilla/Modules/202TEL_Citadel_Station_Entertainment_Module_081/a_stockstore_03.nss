#include "k_inc_utility"
#include "k_inc_treas_k2"

void main() {
	if (GetLocalBoolean(OBJECT_SELF, 58) == FALSE) {
		SetLocalBoolean(OBJECT_SELF, 58, 1);
		int int2;
		int int3;
		int int4 = 1;
		string string1 = GetTreasureNormal((Random(25) + 1), 245);
		CreateItemOnObject(string1, GetObjectByTag("m_202_003", 0), int4, 0);
		string1 = GetTreasureNormal((Random(15) + 1), 100);
		CreateItemOnObject(string1, GetObjectByTag("m_202_003", 0), int4, 0);
		string1 = GetTreasureNormal((Random(15) + 1), 100);
		CreateItemOnObject(string1, GetObjectByTag("m_202_003", 0), int4, 0);
		string1 = GetTreasureNormal((Random(15) + 1), 200);
		CreateItemOnObject(string1, GetObjectByTag("m_202_003", 0), int4, 0);
		string1 = GetTreasureNormal((Random(15) + 1), 200);
		CreateItemOnObject(string1, GetObjectByTag("m_202_003", 0), int4, 0);
		string1 = GetTreasureNormal((Random(15) + 1), 300);
		CreateItemOnObject(string1, GetObjectByTag("m_202_003", 0), int4, 0);
		string1 = GetTreasureNormal((Random(15) + 1), 300);
		CreateItemOnObject(string1, GetObjectByTag("m_202_003", 0), int4, 0);
		string1 = GetTreasureNormal((Random(15) + 1), 400);
		CreateItemOnObject(string1, GetObjectByTag("m_202_003", 0), int4, 0);
		string1 = GetTreasureNormal((Random(15) + 1), 400);
		CreateItemOnObject(string1, GetObjectByTag("m_202_003", 0), int4, 0);
		int2;
		while (int2 < 15) {
			{
				string string11 = GetTreasureNormal(int2, 0);
				if (int2 < 10) {
				int4 = (Random(2) + 1);
				}
				else {
				int4 = 1;
				}
				if ((int3 = FindSubString(string11, "[")) >= 0) {
				int4 = StringToInt(GetSubString(string11, (int3 + 1), 4));
				string1 = GetSubString(string11, 0, int3);
				}
				else {
				string1 = string11;
				}
				CreateItemOnObject(string1, GetObjectByTag("m_202_003", 0), int4, 0);
			}
			int2 = (int2 + 2);
		}
	}
}
