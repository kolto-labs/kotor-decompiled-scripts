#include "k_inc_fab"

void main()
{
	object oEntering = GetEnteringObject();
	if (!GetIsPartyLeader(oEntering))
		return;
	if (GetGlobalNumber("500OND_DarkSide_Iziz") == 1)
		return;
	if (GetLocalBoolean(OBJECT_SELF, 40))
		return;
	object oBostuco = GetObjectByTag("bostuco");
	SetLocalBoolean(oBostuco, 51, TRUE);
	SetLocalBoolean(oBostuco, 40, TRUE);
	AssignCommand(oBostuco, ClearAllActions());
	AssignCommand(oBostuco, ActionJumpToLocation(FAB_Behind(GetFirstPC(), 2.5)));
	object oSoldier = FAB_Spawn("roy_sold_pc", 1);
	SetLocalBoolean(oSoldier, 40, FALSE);
	AssignCommand(oSoldier, ActionMoveToObject(GetFirstPC(), TRUE));
	oSoldier = FAB_Spawn("roy_sold_pc", 2);
	SetLocalBoolean(oSoldier, 40, FALSE);
	AssignCommand(oSoldier, ActionMoveToObject(GetFirstPC(), TRUE));
	DelayCommand(0.1, AssignCommand(oBostuco, ActionStartConversation(oEntering, "", FALSE, FALSE)));
	SetLocalBoolean(OBJECT_SELF, 40, TRUE);
}
