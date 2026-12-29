// GetStringByStrRef hotfix

#include "k_inc_tat"

void sub4(int intParam1);
int sub1();

void sub4(int intParam1) {
	if ((intParam1 == 1) || (intParam1 == 0)) {
		UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, intParam1);
	}
	return;
}

int sub1() {
	return UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01);
}

void main() {
	object oTat17_03komad_01 = GetObjectByTag("tat17_03komad_01", 0);
	object oTat17_03tanis_01 = GetObjectByTag("tat17_03tanis_01", 0);
	object oTat17_03gurke_01 = GetObjectByTag("tat17_03gurke_01", 0);
	object oTat17_03ugzak_01 = GetObjectByTag("tat17_03ugzak_01", 0);
	object oTat17_03narka_01 = GetObjectByTag("tat17_03narka_01", 0);
	if ((sub1() == 0) && (GetKraytMapGlobal() == 1)) {
		sub4(1);
		DestroyObject(oTat17_03komad_01, 0.0, 1, 0.0);
	}
	if ((GetIsObjectValid(oTat17_03tanis_01) == TRUE) && ((GetGlobalBoolean("tat_TanisDead") == TRUE) || (GetGlobalBoolean("tat_DuneSea") == TRUE))) {
		DestroyObject(oTat17_03tanis_01, 0.0, 1, 0.0);
	}
	if (GetGammoreansDeadGlobal() == 1) {
		DestroyObject(oTat17_03gurke_01, 0.0, 1, 0.0);
		DestroyObject(oTat17_03ugzak_01, 0.0, 1, 0.0);
		DestroyObject(oTat17_03narka_01, 0.0, 1, 0.0);
	}
	object oSittingRodian = GetObjectByTag("SittingRodian", 0);
	object oSittingWalrusman = GetObjectByTag("SittingWalrusman", 0);
	AssignCommand(oSittingRodian, ActionPlayAnimation(204, 1.0, 10000.0));
	AssignCommand(oSittingWalrusman, ActionPlayAnimation(204, 1.0, 10000.0));
	RevealMap([0.0,0.0,0.0], 0xFFFFFFFF);
}
