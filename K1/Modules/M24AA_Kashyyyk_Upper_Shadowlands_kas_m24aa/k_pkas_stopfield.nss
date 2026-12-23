#include "k_inc_kas"

void main() {
	object oForcefieldloop = GetObjectByTag("forcefieldloop", 0);
	SoundObjectStop(oForcefieldloop);
	if ((GetForceFieldOpenLocal(OBJECT_SELF) == 0)) {
		GivePlotXP("kas23_mainwookplot", 5);
		SetForceFieldOpenLocal(1, OBJECT_SELF);
	}
}
