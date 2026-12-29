#include "k_inc_utility"
#include "k_inc_tres_old"

void main() {
	if (GetLocalBoolean(OBJECT_SELF, 58) == FALSE) {
		SetLocalBoolean(OBJECT_SELF, 58, 1);
		int int2;
		int int3;
		int int4 = 1;
		string string1;
		string string2;
		int2;
		while (int2 < 20) {
			if (int2 > 10) {
				string1 = GetTreasureNormal(int2, 400);
			}
			else {
				string1 = GetTreasureNormal(int2, 0);
			}
			if ((int3 = FindSubString(string1, "[")) >= 0) {
				int4 = StringToInt(GetSubString(string1, (int3 + 1), 4));
				string2 = GetSubString(string1, 0, int3);
			}
			else {
				string2 = string1;
			}
			CreateItemOnObject(string2, GetObjectByTag("store_geg", 0), int4, 0);
			(int2++);
		}
	}
}
