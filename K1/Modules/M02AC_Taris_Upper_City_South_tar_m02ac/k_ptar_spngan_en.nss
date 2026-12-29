#include "k_inc_utility"
#include "k_inc_debug"

void sub4(object objectParam1);

void sub4(object objectParam1) {
	UT_SetPlotBooleanFlag(objectParam1, SW_PLOT_BOOLEAN_10, 1);
}

void main() {
	object oGanaLavin021 = GetObjectByTag("GanaLavin021", 0);
	object oEntering = GetEnteringObject();
	if ((GetIsPC(oEntering) && GetIsObjectValid(oGanaLavin021)) && (!UT_GetTalkedToBooleanFlag(OBJECT_SELF))) {
		Db_PostString("GANA SPEAK", 5, 5, 5.0);
		UT_SetTalkedToBooleanFlag(OBJECT_SELF, 1);
		sub4(oGanaLavin021);
		BarkString(OBJECT_SELF, 22214);
		ExecuteScript("k_ptar_gana20a", OBJECT_SELF, 0xFFFFFFFF);
	}
}
