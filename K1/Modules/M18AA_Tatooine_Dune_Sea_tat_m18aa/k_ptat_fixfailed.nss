#include "k_inc_tat"

void main() {
	object oPC = GetFirstPC();
	object oTat18_10tanis_01 = GetObjectByTag("tat18_10tanis_01", 0);
	SetFailedFixLocal(1);
	ApplyEffectToObject(0, EffectVisualEffect(3003, 0), OBJECT_SELF, 0.0);
	ApplyEffectToObject(0, EffectDamage(10, 8, 0), oPC, 0.0);
	ApplyEffectToObject(0, EffectDamage(FloatToInt((GetCurrentHitPoints(oTat18_10tanis_01) / 2.0)), 8, 0), oTat18_10tanis_01, 0.0);
	ApplyEffectToObject(0, EffectDamage(GetCurrentHitPoints(OBJECT_SELF), 8, 0), OBJECT_SELF, 0.0);
}
