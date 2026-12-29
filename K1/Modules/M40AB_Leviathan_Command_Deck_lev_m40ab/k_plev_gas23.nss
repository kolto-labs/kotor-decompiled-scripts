#include "k_inc_utility"

void main() {
	object oLev40_gas23 = GetObjectByTag("lev40_gas23", 0);
	object object3 = GetFirstInPersistentObject(oLev40_gas23, 1, 0);
	while (GetIsObjectValid(object3)) {
		ApplyEffectToObject(1, EffectSleep(), object3, 60.0);
		object3 = GetNextInPersistentObject(oLev40_gas23, 1, 0);
	}
}
