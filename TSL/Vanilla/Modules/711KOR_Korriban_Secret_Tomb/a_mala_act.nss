#include "k_inc_utility"
#include "k_inc_ai_old"

void main() {
	int nParam1 = GetScriptParameter(1);
	object object1;
	int int3;
	switch (nParam1) {
		case 0:
			SetLocalBoolean(OBJECT_SELF, 51, 1);
			UT_DarkSml(GetPCSpeaker());
			break;
		case 1:
			SetLocalBoolean(OBJECT_SELF, 52, 1);
			UT_DarkSml(GetPCSpeaker());
			break;
		case 2:
			SetLocalBoolean(OBJECT_SELF, 53, 1);
			UT_DarkSml(GetPCSpeaker());
			break;
		case 3:
			int3 = 1;
			while (int3 <= 5) {
				AurPostString("Okay", 5, 5, 2.0);
				object1 = GetObjectByTag(("g_jedi" + IntToString(int3)), 0);
				if (GetIsObjectValid(object1)) {
					DelayCommand(0.2, ChangeToStandardFaction(object1, 1));
					DelayCommand(0.2, AssignCommand(object1, ActionAttack(GetFirstPC(), 0)));
				}
				(int3++);
			}
			DelayCommand(0.3, GN_OldDetermineCombatRound(OBJECT_INVALID));
			break;
	}
}
