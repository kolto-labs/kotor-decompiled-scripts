#include "k_inc_utility"
#include "k_inc_debug"

void main() {
	object oEntering = GetEnteringObject();
	if (GetIsPC(oEntering)) {
		Db_PostString("SETTING SWOOP POINTS", 5, 5, 5.0);
		SetGlobalBoolean("K_TAR_SWOOP_POINT_03", 1);
		SetGlobalBoolean("K_TAR_SWOOP_POINT_04", 1);
	}
}
