#include "k_inc_utility"

void main() {
	object oEntering = GetEnteringObject();
	object oTar10_kandona001;
	object oAreaObject;
	if (((GetIsPC(oEntering) && GetGlobalBoolean("Tar_GadonDead")) && (!UT_GetTalkedToBooleanFlag(OBJECT_SELF)))) {
		UT_SetTalkedToBooleanFlag(OBJECT_SELF, 1);
		oTar10_kandona001 = CreateObject(1, "tar10_kandona001", GetLocation(GetObjectByTag("tar10_spkand", 0)), 0);
		oAreaObject = GetFirstObjectInArea(OBJECT_INVALID, 1);
		while (GetIsObjectValid(oAreaObject)) {
			if (((GetTag(oAreaObject) == "kandonguard02") || (GetTag(oAreaObject) == "kandonark102"))) {
				ChangeToStandardFaction(oAreaObject, 5);
			}
			oAreaObject = GetNextObjectInArea(OBJECT_INVALID, 1);
		}
		AssignCommand(oTar10_kandona001, ActionWait(2.0));
		AssignCommand(oTar10_kandona001, ActionStartConversation(oEntering, "", 0, 0, 1, "", "", "", "", "", ""));
	}
}
