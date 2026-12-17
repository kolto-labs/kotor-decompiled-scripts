#include "k_inc_utility"

void main() {
	location location1 = GetLocation(GetObjectByTag("kas_xor1_spawn", 0));
	location location3 = GetLocation(GetObjectByTag("kas_xor2_spawn", 0));
	location location5 = GetLocation(GetObjectByTag("kas_xor3_spawn", 0));
	int nGlobal = GetGlobalNumber("K_XOR_AMBUSH");
	if ((((nGlobal == 1) && (UT_GetTalkedToBooleanFlag(OBJECT_SELF) == 0)) && GetIsPC(GetEnteringObject()))) {
		UT_SetTalkedToBooleanFlag(OBJECT_SELF, 1);
		CreateObject(1, "kas_xor1", location1, 0);
		CreateObject(1, "kas_xor2", location3, 0);
		CreateObject(1, "kas_xor3", location5, 0);
		AssignCommand(GetObjectByTag("invis_xor_conv", 0), ActionStartConversation(OBJECT_SELF, "", 0, 0, 0, "", "", "", "", "", ""));
	}
}
