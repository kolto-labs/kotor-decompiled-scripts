#include "k_inc_utility"

int StartingConditional() {
	int nParam1 = GetScriptParameter(1);
	int nParam2 = GetScriptParameter(2);
	AurPostString(("Boolean: " + IntToString(nParam1)), 5, 6, 5.0);
	if (GetLocalBoolean(OBJECT_SELF, nParam1)) {
		AurPostString("c_battle_cond", 5, 9, 5.0);
		if (GetLocalBoolean(OBJECT_SELF, 52)) {
			AurPostString("CircleWon", 5, 8, 5.0);
			if ((GetGlobalNumber("403DXN_Battle_Circle") == (nParam2 + 1))) {
				return 1;
			}
		}
		else {
			AurPostString("CircleLost", 5, 8, 5.0);
			if ((GetGlobalNumber("403DXN_Battle_Circle") == nParam2)) {
				return 1;
			}
		}
	}
	return 0;
}
