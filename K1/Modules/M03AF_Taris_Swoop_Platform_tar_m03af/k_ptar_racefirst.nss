#include "k_inc_utility"

void main() {
	object oEntering = GetEnteringObject();
	if ((GetIsPC(oEntering) && (!UT_GetTalkedToBooleanFlag(OBJECT_SELF)))) {
		UT_SetTalkedToBooleanFlag(OBJECT_SELF, 1);
		SetGlobalNumber("TAR_SWOOP_MIN_BEAT", 0);
		SetGlobalNumber("TAR_SWOOP_SEC_BEAT", 38);
		SetGlobalNumber("TAR_SWOOP_MSEC_BEAT", 43);
		SetGlobalNumber("TAR_SWOOP_ACCEL", 7);
		SetCustomToken(30, ((((IntToString(GetGlobalNumber("TAR_SWOOP_MIN_BEAT")) + ":") + IntToString(GetGlobalNumber("TAR_SWOOP_SEC_BEAT"))) + ":") + IntToString(GetGlobalNumber("TAR_SWOOP_MSEC_BEAT"))));
		SetGlobalFadeIn(0.0, 1.0, 0.0, 0.0, 0.0);
		AssignCommand(GetObjectByTag("tar03_Mechanic", 0), ActionStartConversation(oEntering, "", 0, 0, 1, "", "", "", "", "", ""));
	}
}
