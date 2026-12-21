#include "k_inc_utility"

void main() {
	object oEntering = GetEnteringObject();
	if ((GetIsPC(oEntering) && (!UT_GetTalkedToBooleanFlag(OBJECT_SELF)))) {
		UT_SetTalkedToBooleanFlag(OBJECT_SELF, 1);
		SetReturnStrref(1, 32228, 0);
		SetGlobalNumber("K_CURRENT_PLANET", 10);
		SetGlobalFadeOut(0.0, 0.0, 0.0, 0.0, 0.0);
		DelayCommand(2.0, UT_NPC_InitConversation("Carth02", "tar02_carth022", OBJECT_INVALID));
	}
}
