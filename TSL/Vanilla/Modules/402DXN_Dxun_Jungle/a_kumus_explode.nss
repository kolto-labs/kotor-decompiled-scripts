#include "k_inc_utility"

// Prototypes
void sub3(object objectParam1, int intParam2);
void sub2(object objectParam1);
void sub1(object objectParam1);

void sub3(object objectParam1, int intParam2) {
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

void sub2(object objectParam1) {
	sub3(objectParam1, SW_CONSTANT_DARK_HIT_MEDIUM);
}

void sub1(object objectParam1) {
	effect efVisual = EffectVisualEffect(3003, 0);
	ApplyEffectAtLocation(0, efVisual, GetLocation(objectParam1), 0.0);
	ApplyEffectAtLocation(0, EffectVisualEffect(1044, 0), GetLocation(objectParam1), 0.0);
}

void main() {
	ActionWait(0.5);
	ActionDoCommand(sub1(GetObjectByTag("WP_KUMUSBOMB_1", 0)));
	ActionWait(1.0);
	ActionDoCommand(sub1(GetObjectByTag("WP_KUMUSBOMB_2", 0)));
	ActionWait(1.5);
	ActionDoCommand(sub1(GetObjectByTag("WP_KUMUSBOMB_3", 0)));
	ActionDoCommand(sub1(GetObjectByTag("WP_KUMUSBOMB_2", 0)));
	ActionDoCommand(sub1(GetObjectByTag("WP_KUMUSBOMB_1", 0)));
	object oFake_kumus = GetObjectByTag("fake_kumus", 0);
	if (GetIsObjectValid(oFake_kumus)) {
		DelayCommand(3.1, ApplyEffectToObject(0, EffectDeath(0, 1, 0), GetObjectByTag("kumus", 0), 0.0));
		DestroyObject(oFake_kumus, 0.0, 0, 0.0, 0);
		sub2(GetPCSpeaker());
		SetGlobalNumber("403DXN_Missing_Mand", 5);
	}
}
