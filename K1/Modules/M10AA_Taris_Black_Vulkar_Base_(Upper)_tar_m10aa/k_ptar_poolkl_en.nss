#include "k_inc_utility"

void main() {
	object oEntering = GetEnteringObject();
	object object3;
	int int1;
	if ((GetTag(oEntering) == "PoolDroid")) {
		SetPlotFlag(oEntering, 0);
		ApplyEffectToObject(0, EffectVisualEffect(3003, 0), oEntering, 0.0);
		ApplyEffectToObject(0, EffectDeath(0, 1), oEntering, 0.0);
	}
}
