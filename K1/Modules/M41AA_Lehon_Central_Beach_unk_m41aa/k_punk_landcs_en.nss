#include "k_inc_utility"
#include "k_inc_generic"

void main() {
	object oEntering = GetEnteringObject();
	if ((GetIsPC(oEntering) && (!UT_GetTalkedToBooleanFlag(OBJECT_SELF)))) {
		UT_SetTalkedToBooleanFlag(OBJECT_SELF, 1);
		DelayCommand(2.0, AssignCommand(GetObjectByTag("carth", 0), ActionStartConversation(oEntering, "unk41_carth", 0, 0, 1, "", "", "", "", "", "")));
	}
}
