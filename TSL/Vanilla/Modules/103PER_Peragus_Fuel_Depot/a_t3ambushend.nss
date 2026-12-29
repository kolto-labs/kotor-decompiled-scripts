#include "k_inc_utility"

// Prototypes
void sub1();

void sub1() {
	PlayRumblePattern(8);
}

void main() {
	object oPC = GetFirstPC();
	effect effect1 = EffectDroidStun();
	effect efVisual = EffectVisualEffect(2049, 0);
	effect effect5 = EffectVisualEffect(4034, 0);
	if (GetIsObjectValid(oPC)) {
		DelayCommand(0.0, PlaySound("v_imp_stun"));
		DelayCommand(0.6, sub1());
		DelayCommand(0.7, ApplyEffectToObject(2, efVisual, oPC, 0.0));
		DelayCommand(0.7, ApplyEffectToObject(2, effect1, oPC, 0.0));
		DelayCommand(0.8, ApplyEffectToObject(2, effect5, oPC, 0.0));
		DelayCommand(0.8, ApplyEffectToObject(0, EffectSleep(), oPC, 0.0));
	}
}
