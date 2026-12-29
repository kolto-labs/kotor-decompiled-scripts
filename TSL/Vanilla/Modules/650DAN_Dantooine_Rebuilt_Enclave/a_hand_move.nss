#include "k_inc_utility"

void main() {
	int nParam1 = GetScriptParameter(1);
	object oHandmaiden = GetObjectByTag("Handmaiden", 0);
	object oSister1 = GetObjectByTag("Sister1", 0);
	object oSister2 = GetObjectByTag("Sister2", 0);
	if ((nParam1 == 1)) {
		DelayCommand(0.5, AssignCommand(oHandmaiden, ActionForceMoveToObject(GetObjectByTag("WP_HAND_1", 0), 1, 1.0, 30.0)));
		if ((GetGlobalBoolean("000_PLAYER_GENDER") == 0)) {
			DelayCommand(0.5, AssignCommand(oSister1, ActionForceMoveToObject(GetObjectByTag("WP_SISTER1_1", 0), 1, 1.0, 30.0)));
			DelayCommand(0.5, AssignCommand(oSister2, ActionForceMoveToObject(GetObjectByTag("WP_SISTER2_1", 0), 1, 1.0, 30.0)));
		}
	}
}
