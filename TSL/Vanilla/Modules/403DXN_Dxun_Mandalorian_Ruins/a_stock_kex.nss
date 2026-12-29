#include "k_inc_utility"
#include "k_inc_tres_old"

void main() {
	if (GetLocalBoolean(OBJECT_SELF, 58) == FALSE) {
		SetLocalBoolean(OBJECT_SELF, 58, 1);
		int int2 = 2;
		int int3;
		int int4 = 1;
		string string1;
		int2;
		while (int2 < 21) {
			{
				string string2 = GetTreasureNormal((int2 + Random(2)), 0);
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
				CreateItemOnObject(string1, GetObjectByTag("kexsstore", 0), int4, 0);
			}
			int2 = (int2 + 2);
		}
	}
}
