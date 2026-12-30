#include "k_inc_generic_v1"
#include "k_inc_utility"

void main() {
	SetMinOneHP(OBJECT_SELF, 0);
	ApplyEffectToObject(0, EffectHeal(75), OBJECT_SELF, 0.0);
	ChangeToStandardFaction(OBJECT_SELF, 1);
	GN_DetermineCombatRound(OBJECT_INVALID);
	UT_DarkHigh(GetPCSpeaker());
}
