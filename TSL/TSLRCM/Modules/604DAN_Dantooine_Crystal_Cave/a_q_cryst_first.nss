#include "k_inc_utility"
#include "k_inc_q_crystal"

void main() {
	if (!GetLocalBoolean(OBJECT_SELF, 45)) {
		SetLocalBoolean(OBJECT_SELF, 45, 1);
		int nGlobal = GetGlobalNumber("000_Quest_Crystal");
		string string1 = IntToString(nGlobal);
		object oPC = GetFirstPC();
		string string3 = (((("qcrystal" + "_") + GetStringLeft(string1, 1)) + "_") + GetStringRight(string1, 1));
		object object3 = GetItemPossessedBy(oPC, string3);
		if (GetIsObjectValid(object3) || (nGlobal == 0)) {
			int int5 = GetCrystalLevel();
			string string6 = IntToString(int5);
			string string8 = GetPCAlignType();
			string string10 = (((("qcrystal" + "_") + string6) + "_") + string8);
			SetGlobalNumber("000_Quest_Crystal", StringToInt((string6 + string8)));
			AurPostString(IntToString(nGlobal), 10, 11, 2.5);
			AurPostString(IntToString(GetGlobalNumber("000_Quest_Crystal")), 10, 12, 2.5);
			ActionTakeItem(object3, oPC);
			CreateItemOnObject(string10, OBJECT_SELF, 1, 0);
			AurPostString(string10, 10, 10, 5.0);
		}
	}
}
