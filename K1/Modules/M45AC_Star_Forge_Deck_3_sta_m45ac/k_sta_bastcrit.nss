#include "k_inc_generic_v1"
#include "k_inc_debug"

void main() {
	int nMaxHP = GetMaxHitPoints(OBJECT_SELF);
	int nCurHP = GetCurrentHitPoints(OBJECT_SELF);
	int nMaxFP = GetMaxForcePoints(OBJECT_SELF);
	int nCurFP = GetCurrentForcePoints(OBJECT_SELF);
	effect efHeal = EffectHeal((nMaxHP - nCurHP));
	effect eHealFP = EffectHealForcePoints((nMaxFP - nCurFP));
	ApplyEffectToObject(0, efHeal, OBJECT_SELF, 0.0);
	ApplyEffectToObject(0, eHealFP, OBJECT_SELF, 0.0);
	object oSta_bastila_heal = GetObjectByTag("sta_bastila_heal", 0);
	ApplyEffectToObject(1, EffectBeam(2038, oSta_bastila_heal, 1, 0), OBJECT_SELF, 2.0);
	ApplyEffectToObject(1, EffectVisualEffect(1019, 0), OBJECT_SELF, 3.0);
	object oPC = GetFirstPC();
	ChangeToStandardFaction(OBJECT_SELF, 1);
	ClearAllActions();
	ActionCastSpellAtObject(35, oPC, 0, 0, 0, 0, 0);
	DelayCommand(0.5, GN_DetermineCombatRound(oPC));
	int nGlobal = GetGlobalNumber("Sta_BastConversion");
	Db_PostString(("Bast Conversion = " + IntToString(nGlobal)), 10, 10, 4.0);
}
