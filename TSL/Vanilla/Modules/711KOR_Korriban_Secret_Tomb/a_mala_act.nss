#include "k_inc_utility"
#include "k_inc_ai_old"

void sub2(object objectParam1, int intParam2) {
	int nAlign = GetGoodEvilValue(objectParam1);
	int int3;
	if ((((intParam2 == SW_CONSTANT_DARK_HIT_HIGH) || (intParam2 == SW_CONSTANT_DARK_HIT_MEDIUM)) || (intParam2 == SW_CONSTANT_DARK_HIT_LOW))) {
		int3 = 3;
	}
	else {
		int3 = 2;
	}
	int int4;
	int int5;
	if ((nAlign >= 85)) {
		int5 = 1;
	}
	else {
		if (((nAlign < 85) && (nAlign > 60))) {
			int5 = 2;
		}
		else {
			if (((nAlign <= 60) && (nAlign >= 40))) {
				int5 = 3;
			}
			else {
				if (((nAlign < 40) && (nAlign >= 15))) {
					int5 = 4;
				}
				else {
					int5 = 5;
				}
			}
		}
	}
	int4 = ((int5 + intParam2) * 2);
	if ((int4 < 0)) {
		int4 = (int4 * (-1));
	}
	if ((int4 == 0)) {
		int4 = 1;
	}
	if (((int5 == 1) && (intParam2 == SW_CONSTANT_LIGHT_HIT_LOW))) {
		int4 = 1;
	}
	else {
		if (((int5 == 5) && (intParam2 == SW_CONSTANT_DARK_HIT_LOW))) {
			int4 = 1;
		}
	}
	AurPostString(("Hit = " + IntToString(int4)), 5, 5, 4.0);
	AdjustAlignment(objectParam1, int3, int4, 0);
}

void sub1(object objectParam1) {
	sub2(objectParam1, SW_CONSTANT_DARK_HIT_LOW);
}

void main() {
	int nParam1 = GetScriptParameter(1);
	object object1;
	int int3;
	switch (nParam1) {
		case 0:
			SetLocalBoolean(OBJECT_SELF, 51, 1);
			sub1(GetPCSpeaker());
			break;
		case 1:
			SetLocalBoolean(OBJECT_SELF, 52, 1);
			sub1(GetPCSpeaker());
			break;
		case 2:
			SetLocalBoolean(OBJECT_SELF, 53, 1);
			sub1(GetPCSpeaker());
			break;
		case 3:
			int3 = 1;
			while ((int3 <= 5)) {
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
