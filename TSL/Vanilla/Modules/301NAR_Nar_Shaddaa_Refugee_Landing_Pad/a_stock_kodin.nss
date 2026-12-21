#include "k_inc_quest_hk_old"

void main() {
	if ((GetLocalBoolean(OBJECT_SELF, 58) == 0)) {
		SetLocalBoolean(OBJECT_SELF, 58, 1);
		int int2;
		int int3;
		int int4 = 1;
		string string1;
		GiveHKPart("KodinStore");
		int2;
		while ((int2 < 23)) {
			{
				string string2 = GetTreasureNormal(int2, 500);
				int4 = 1;
				if (((int3 = FindSubString(string2, "[")) >= 0)) {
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
