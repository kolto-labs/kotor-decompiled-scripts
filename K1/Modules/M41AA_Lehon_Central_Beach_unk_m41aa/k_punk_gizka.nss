#include "k_inc_utility"
#include "k_inc_generic"

void main() {
	object object1;
	object oUnk41_gizkap;
	if ((GetIsPC(GetEnteringObject()) == TRUE) && (UT_GetTalkedToBooleanFlag(OBJECT_SELF) == FALSE)) {
		UT_SetTalkedToBooleanFlag(OBJECT_SELF, 1);
		oUnk41_gizkap = CreateObject(1, "unk41_gizkap", GetLocation(GetObjectByTag("gizkastart", 0)), 0);
		AssignCommand(oUnk41_gizkap, ActionDoCommand(ActionMoveToObject(GetObjectByTag("gizkaend", 0), 0, 1.0)));
	}
}
