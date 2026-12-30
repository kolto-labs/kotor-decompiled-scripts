#include "k_inc_utility"

// Prototypes
void sub1(object objectParam1);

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
		UT_DarkMed(GetPCSpeaker());
		SetGlobalNumber("403DXN_Missing_Mand", 5);
	}
}
