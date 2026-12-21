#include "k_inc_utility"

void PlayAmbushRumble();

void PlayAmbushRumble() {
	PlayRumblePattern(8);
}

void main() {
	object oPC = GetFirstPC();
	effect efDroidStun = EffectDroidStun();
	effect efIonRay = EffectVisualEffect(VFX_BEAM_ION_RAY_01, FALSE);
	effect efDroidExplosion = EffectVisualEffect(VFX_COM_DROID_EXPLOSION_1, FALSE);
	if (GetIsObjectValid(oPC)) {
		DelayCommand(0.0, PlaySound("v_imp_stun"));
		DelayCommand(0.6, PlayAmbushRumble());
		DelayCommand(0.7, ApplyEffectToObject(2, efIonRay, oPC, 0.0));
		DelayCommand(0.7, ApplyEffectToObject(2, efDroidStun, oPC, 0.0));
		DelayCommand(0.8, ApplyEffectToObject(2, efDroidExplosion, oPC, 0.0));
		DelayCommand(0.8, ApplyEffectToObject(0, EffectSleep(), oPC, 0.0));
	}
}
