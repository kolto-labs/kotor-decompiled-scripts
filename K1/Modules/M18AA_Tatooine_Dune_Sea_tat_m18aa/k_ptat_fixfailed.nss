// GetStringByStrRef hotfix

#include "k_inc_tat"

 void sub1(int intParam1);

 void sub1(int intParam1) {
 	if ((intParam1 == 1) || (intParam1 == 0)) {
 		UT_SetPlotBooleanFlag(GetArea(OBJECT_SELF), SW_PLOT_BOOLEAN_05, intParam1);
 	}
 	return;
 }

 void main() {
 	object oPC = GetFirstPC();
 	object oTat18_10tanis_01 = GetObjectByTag("tat18_10tanis_01", 0);
 	sub1(1);
 	ApplyEffectToObject(0, EffectVisualEffect(3003, 0), OBJECT_SELF, 0.0);
 	ApplyEffectToObject(0, EffectDamage(10, 8, 0), oPC, 0.0);
 	ApplyEffectToObject(0, EffectDamage(FloatToInt((GetCurrentHitPoints(oTat18_10tanis_01) / 2.0)), 8, 0), oTat18_10tanis_01, 0.0);
 	ApplyEffectToObject(0, EffectDamage(GetCurrentHitPoints(OBJECT_SELF), 8, 0), OBJECT_SELF, 0.0);
 }
