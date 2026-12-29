#include "k_inc_utility"

void main() {
	object oHudrow081 = GetObjectByTag("hudrow081", 0);
	object object3 = OBJECT_SELF;
	if ((!UT_GetTalkedToBooleanFlag(OBJECT_SELF))) {
		UT_SetTalkedToBooleanFlag(OBJECT_SELF, 1);
		ApplyEffectToObject(2, EffectHorrified(), oHudrow081, 0.0);
		ApplyEffectToObject(2, EffectBeam(2037, object3, 2, 0), oHudrow081, 0.0);
	}
}
