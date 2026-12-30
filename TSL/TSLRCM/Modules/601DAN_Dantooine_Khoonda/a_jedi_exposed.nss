#include "k_inc_utility"

void main() {
	int nParam1 = GetScriptParameter(1);
	SetGlobalNumber("601DAN_Jedi_Exposed", nParam1);
	object oMechanic = GetObjectByTag("mechanic", 0);
	if (GetIsObjectValid(oMechanic)) {
		AurPostString("Trying to move mechanic", 5, 5, 5.0);
		object oSW_EXIT = GetObjectByTag("SW_EXIT", 0);
		if (GetIsObjectValid(oSW_EXIT)) {
			AurPostString("Moving mechanic", 5, 6, 5.0);
			AssignCommand(oMechanic, ClearAllActions());
			AssignCommand(oMechanic, ActionForceMoveToObject(oSW_EXIT, 1, 1.0, 30.0));
			DelayCommand(5.0, DestroyObject(oMechanic, 0.0, 1, 0.0, 0));
		}
	}
}
