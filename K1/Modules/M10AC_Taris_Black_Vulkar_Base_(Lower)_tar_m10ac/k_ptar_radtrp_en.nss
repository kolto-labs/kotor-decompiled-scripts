#include "k_inc_utility"

void main() {
	object oEntering = GetEnteringObject();
	object object3;
	if ((!GetIsObjectValid(object3 = GetItemPossessedBy(oEntering, "g_i_frarmbnds01")))) {
		DelayCommand(1.0, ApplyEffectToObject(0, EffectDeath(0, 1), oEntering, 0.0));
	}
}
