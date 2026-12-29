#include "k_inc_utility"
#include "k_inc_generic"

void main() {
	object oEntering = GetEnteringObject();
	if ((!GetIsPC(oEntering))) {
		return;
	}
	if (UT_GetTalkedToBooleanFlag(OBJECT_SELF)) {
		return;
	}
	UT_SetTalkedToBooleanFlag(OBJECT_SELF, 1);
	AddAvailableNPCByTemplate(4, "p_jolee");
	AddAvailableNPCByTemplate(5, "p_juhani");
	DelayCommand(2.0, ShowPartySelectionGUI("", 0xFFFFFFFF, 0xFFFFFFFF));
}
