#include "k_inc_fab"

void main() {
	int nParam1 = GetScriptParameter(1);
	if (nParam1 == 1) {
		object o201_benok = GetObjectByTag("201_benok", 0);
		object oCzerkaguard02 = GetObjectByTag("czerkaguard02", 0);
		ActionPauseConversation();
		AssignCommand(o201_benok, ClearAllActions());
		AssignCommand(oCzerkaguard02, ClearAllActions());
		AssignCommand(o201_benok, ActionMoveToLocation(GetLocation(GetObjectByTag("wp_czofficerintercept", 0)), 0));
		AssignCommand(oCzerkaguard02, ActionMoveToLocation(GetLocation(GetObjectByTag("wp_czguard02intercept", 0)), 0));
		AssignCommand(o201_benok, ActionDoCommand(FAB_Face(o201_benok, OBJECT_INVALID)));
		AssignCommand(oCzerkaguard02, ActionDoCommand(FAB_Face(oCzerkaguard02, OBJECT_INVALID)));
		ActionResumeConversation();
	}
	else {
		if (nParam1 == 2) {
			object oUrban = GetObjectByTag("Urban", 0);
			AssignCommand(oUrban, ActionOpenDoor(oUrban));
			object oTarget = GetObjectByTag("201_benok", 0);
			object oTarget2 = GetObjectByTag("czerkaguard02", 0);
			ActionPauseConversation();
			AssignCommand(oTarget, ClearAllActions());
			AssignCommand(oTarget2, ClearAllActions());
			AssignCommand(oTarget, ClearAllActions());
			AssignCommand(oTarget2, ClearAllActions());
			AssignCommand(oTarget, ActionMoveToLocation(GetLocation(GetObjectByTag("wp_czerkaexit", 0)), 0));
			AssignCommand(oTarget2, ActionMoveToLocation(GetLocation(GetObjectByTag("wp_czerkaexit", 0)), 0));
			DelayCommand(7.0, AssignCommand(oUrban, ActionCloseDoor(oUrban)));
			DelayCommand(9.5, DestroyObject(GetObjectByTag("201_benok", 0), 0.0, 0, 0.0, 0));
			DelayCommand(9.5, DestroyObject(GetObjectByTag("czerkaguard02", 0), 0.0, 0, 0.0, 0));
			DelayCommand(8.5, ActionResumeConversation());
		}
	}
}
