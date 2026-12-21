#include "k_inc_utility"

void main() {
	int nParam1 = GetScriptParameter(1);
	int nParam2 = GetScriptParameter(2);
	object oSw_exit1;
	switch (nParam1) {
		case 0:
			SetGlobalNumber("402DXN_Davrel_Fate", nParam2);
			break;
		case 1:
			oSw_exit1 = GetObjectByTag("sw_exit1", 0);
			ActionForceMoveToObject(oSw_exit1, 1, 1.0, 30.0);
			ActionDoCommand(SetCommandable(1, OBJECT_SELF));
			SetCommandable(0, OBJECT_SELF);
			break;
		case 2:
			DelayCommand(1.0, UT_ExitArea(1, 0, OBJECT_SELF));
			break;
		case 3:
			ChangeToStandardFaction(OBJECT_SELF, 2);
			ActionMoveToObject(GetObjectByTag("wp_dav_zakk", 0), 1, 1.0);
			break;
		case 4:
			ChangeToStandardFaction(OBJECT_SELF, 5);
			UT_ExitArea(1, 0, OBJECT_SELF);
			break;
	}
}
