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
	SetLocalBoolean(oBostuco, 50, TRUE);
	SetLocalBoolean(oBostuco, 40, TRUE);
	SetMinOneHP(oBostuco, TRUE);
	DestroyObject(GetObjectByTag("g_t_sonic02"));
	DestroyObject(GetObjectByTag("g_t_trap002"));
	DestroyObject(GetObjectByTag("g_t_trap002", 1));
	DestroyObject(GetObjectByTag("g_t_trap002", 2));
	DestroyObject(GetObjectByTag("g_t_trap005"));
	DestroyObject(GetObjectByTag("g_t_trap005", 1));
	DestroyObject(GetObjectByTag("g_t_trap005", 2));
	DestroyObject(GetObjectByTag("g_t_trap008"));
	DestroyObject(GetObjectByTag("g_t_trap008", 1));
	SetEncounterActive(FALSE, GetObjectByTag("ds_barrack_guard"));
	SetEncounterActive(FALSE, GetObjectByTag("ds_barrack_guard", 1));
	SetEncounterActive(FALSE, GetObjectByTag("ds_ramp"));
	SetEncounterActive(FALSE, GetObjectByTag("ds_ramp", 1));
	SetEncounterActive(TRUE, GetObjectByTag("ls_cowards"));
	DestroyObject(GetObjectByTag("ro_plat", 1));
	AssignCommand(oBostuco, ClearAllActions());
	AssignCommand(oBostuco, ActionJumpToLocation(FAB_Behind(GetFirstPC(), 2.5)));
	DelayCommand(0.1, AssignCommand(oBostuco, ActionStartConversation(oEntering, "", FALSE, FALSE)));
	SetLocalBoolean(OBJECT_SELF, 40, TRUE);
}
