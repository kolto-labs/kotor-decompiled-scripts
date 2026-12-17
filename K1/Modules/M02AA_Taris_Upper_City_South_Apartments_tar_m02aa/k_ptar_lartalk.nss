#include "k_inc_utility"

void main() {
	object oEntering = GetEnteringObject();
	object oNearest = GetNearestCreature(3, 1, oEntering, 1, 7, 7, 0xFFFFFFFF, 0xFFFFFFFF);
	if (((!GetIsObjectValid(oNearest)) || (GetIsObjectValid(oNearest) && (GetDistanceBetween(oEntering, oNearest) > 35.0)))) {
		if (((GetEnteringObject() == GetFirstPC()) && (UT_GetTalkedToBooleanFlag(OBJECT_SELF) == 0))) {
			AssignCommand(GetObjectByTag("tar02_larrim", 0), ActionStartConversation(GetFirstPC(), "", 0, 0, 0, "", "", "", "", "", ""));
			UT_SetTalkedToBooleanFlag(OBJECT_SELF, 1);
		}
	}
}
