#include "k_inc_fab"

void main()
{
	object oEntering = GetEnteringObject();
	if (!GetIsPartyLeader(oEntering))
		return;
	if (GetGlobalNumber("500OND_DarkSide_Iziz") == 0)
		return;
	if (GetLocalBoolean(OBJECT_SELF, 40))
		return;
	if (!GetLocalBoolean(OBJECT_SELF, 45))
		return;
	SetLocalBoolean(OBJECT_SELF, 40, TRUE);
	object oOfficer = GetObjectByTag("va_officer");
	SetLocalBoolean(oOfficer, 52, TRUE);
	SetLocalBoolean(oOfficer, 40, TRUE);
	AssignCommand(oOfficer, ClearAllActions());
	AssignCommand(oOfficer, ActionJumpToLocation(FAB_Behind(GetFirstPC(), 2.5)));
	DelayCommand(0.1, AssignCommand(oOfficer, ActionStartConversation(oEntering, "", FALSE, FALSE)));
}
