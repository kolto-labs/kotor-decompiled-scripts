#include "k_inc_utility"
#include "k_inc_debug"

void main() {
	object oPC = GetFirstPC();
	int int1 = (GetGlobalNumber("Sta_BastTalk") + 1);
	SetGlobalNumber("Sta_BastTalk", int1);
	Db_PostString(("Bast Talk=" + IntToString(int1)), 10, 10, 5.0);
	int nCurHP = GetCurrentHitPoints(OBJECT_SELF);
	int nMaxHP = GetMaxHitPoints(OBJECT_SELF);
	int int7 = ((nMaxHP / 2) - nCurHP);
	ApplyEffectToObject(0, EffectHeal(int7), OBJECT_SELF, 0.0);
}
