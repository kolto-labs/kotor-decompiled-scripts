#include "k_inc_utility"

// Globals

	int intGLOB_28 = 24;

// Prototypes
int sub3();
int sub1();

int sub3() {
	return UT_GetTalkedToBooleanFlag(OBJECT_SELF);
}

int sub1() {
	object oK37_inv_statue = GetObjectByTag("k37_inv_statue", 0);
	return UT_GetPlotBooleanFlag(oK37_inv_statue, SW_PLOT_BOOLEAN_01);
}

int StartingConditional() {
	int int1 = (((sub1() == 0) && sub3()) && GetGlobalBoolean("KOR_SWORD_PLACED"));
	return int1;
}
