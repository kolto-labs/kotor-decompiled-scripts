#include "k_inc_debug"
#include "k_inc_tar"

void main() {
	object oGanaLavin021 = GetObjectByTag("GanaLavin021", 0);
	object oEntering = GetEnteringObject();
	if (((GetIsPC(oEntering) && GetIsObjectValid(oGanaLavin021)) && (!UT_GetTalkedToBooleanFlag(OBJECT_SELF)))) {
		Db_PostString("GANA SPEAK", 5, 5, 5.0);
		UT_SetTalkedToBooleanFlag(OBJECT_SELF, 1);
		TAR_MarkForCleanup(oGanaLavin021);
		BarkString(OBJECT_SELF, 22214);
		ExecuteScript("k_ptar_gana20a", OBJECT_SELF, 0xFFFFFFFF);
	}
}
