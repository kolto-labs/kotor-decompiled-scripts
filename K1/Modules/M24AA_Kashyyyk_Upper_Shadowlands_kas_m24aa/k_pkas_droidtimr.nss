#include "k_inc_generic"

void main() {
	object oEntering = GetEnteringObject();
	object oKas24_droid_01 = GetObjectByTag("kas24_droid_01", 0);
	if ((oEntering == oKas24_droid_01)) {
		ChangeToStandardFaction(oEntering, 2);
		AssignCommand(oEntering, DelayCommand(30.0, ApplyEffectToObject(0, EffectDamage(GetCurrentHitPoints(OBJECT_SELF), 8, 0), OBJECT_SELF, 0.0)));
		DestroyObject(OBJECT_SELF, 0.0, 0, 0.0);
	}
}
