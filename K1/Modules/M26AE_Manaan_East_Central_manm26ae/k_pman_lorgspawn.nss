#include "k_inc_utility"

void main() {
	if (((GetIsPC(GetEnteringObject()) && (UT_GetTalkedToBooleanFlag(OBJECT_SELF) == 0)) && (GetGlobalNumber("K_Geno_Lorgal") >= 1))) {
		AssignCommand(GetObjectByTag("EnergyCage", 0), PlayAnimation(203, 1.0, 0.0));
		UT_SetTalkedToBooleanFlag(OBJECT_SELF, 1);
		CreateObject(1, "Lorgal", GetLocation(GetObjectByTag("wp_Lorgal", 0)), 0);
		CreateObject(1, "man26_repkol002", GetLocation(GetObjectByTag("man_soldier_wp", 0)), 0);
		DestroyObject(OBJECT_SELF, 0.0, 0, 0.0);
	}
}
