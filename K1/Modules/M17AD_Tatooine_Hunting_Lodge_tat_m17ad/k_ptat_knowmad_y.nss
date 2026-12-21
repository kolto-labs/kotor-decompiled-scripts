#include "k_inc_tat"

int StartingConditional() {
	object oTat17_03komad_01 = GetObjectByTag("tat17_03komad_01", 0);
	if (((GetMetKomadLodgeGlobal() == 0) && (GetIsObjectValid(oTat17_03komad_01) == 1))) {
		return 1;
	}
	else {
		return 0;
	}
}
