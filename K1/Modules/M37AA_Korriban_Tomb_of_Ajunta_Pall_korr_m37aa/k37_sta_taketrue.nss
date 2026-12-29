#include "k_inc_utility"

// Globals

	int intGLOB_28 = 24;

void sub6();
void sub5(int intParam1);
void sub3(int intParam1);
int sub1();

void sub6() {
	object oK37_statue = GetObjectByTag("k37_statue", 0);
	object oK37_way_statue = GetObjectByTag("k37_way_statue", 0);
	location lLoc = GetLocation(oK37_way_statue);
	SetGlobalFadeOut(0.0, 1.0, 0.0, 0.0, 0.0);
	DestroyObject(oK37_statue, 0.0, 1, 0.0);
	CreateObject(64, "k37_statuesword", lLoc, 0);
	SetGlobalFadeIn(1.0, 1.0, 0.0, 0.0, 0.0);
}

void sub5(int intParam1) {
	UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_02, intParam1);
}

void sub3(int intParam1) {
	UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, intParam1);
}

int sub1() {
	return UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_02);
}

void main() {
	if (sub1() == 0) {
		sub3(1);
		sub5(1);
		object oPC = GetFirstPC();
		object oNPC = GetPartyMemberByIndex(1);
		object oMember = GetPartyMemberByIndex(2);
		object object7 = GetItemPossessedBy(oPC, "k37_itm_freedont");
		object object9 = GetItemPossessedBy(oNPC, "k37_itm_freedont");
		object object11 = GetItemPossessedBy(oMember, "k37_itm_freedont");
		if (GetIsObjectValid(object7)) {
			DestroyObject(object7, 0.0, 0, 0.0);
		}
		else {
			if (GetIsObjectValid(object9)) {
				DestroyObject(object9, 0.0, 0, 0.0);
			}
			else {
				if (GetIsObjectValid(object11)) {
					DestroyObject(object11, 0.0, 0, 0.0);
				}
			}
		}
		object oK37_trg_ajunta = GetObjectByTag("k37_trg_ajunta", 0);
		UT_SetPlotBooleanFlag(oK37_trg_ajunta, SW_PLOT_BOOLEAN_01, 0);
		sub6();
	}
}
