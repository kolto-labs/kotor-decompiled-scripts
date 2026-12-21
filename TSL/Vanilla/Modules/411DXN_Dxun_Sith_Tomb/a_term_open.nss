#include "k_inc_fab"

void main()
{
	int nTerminal = GetScriptParameter(1);
	object oDoor;
	switch (nTerminal)
	{
		case 1:
			oDoor = GetObjectByTag("sw_door");
			SetLocalBoolean(GetObjectByTag("tr_mira_talk_1"), 50, TRUE);
			SetLocalBoolean(OBJECT_SELF, 40, TRUE);
			if (GetLocalBoolean(GetObjectByTag("anc_terminal_se"), 40))
			{
				AurPostString("Second Door Opened", 5, 5, 5.0);
				oDoor = GetObjectByTag("se_door");
				SetLocalBoolean(GetObjectByTag("tr_mira_talk_2"), 50, TRUE);
				SetLocalBoolean(OBJECT_SELF, 41, TRUE);
			}
			break;
		case 2:
			oDoor = GetObjectByTag("sw_door");
			SetLocalBoolean(GetObjectByTag("tr_mira_talk_1"), 50, TRUE);
			SetLocalBoolean(OBJECT_SELF, 40, TRUE);
			if (GetLocalBoolean(GetObjectByTag("anc_terminal_sw"), 40))
			{
				AurPostString("Second Door Opened", 5, 5, 5.0);
				oDoor = GetObjectByTag("se_door");
				SetLocalBoolean(GetObjectByTag("tr_mira_talk_2"), 50, TRUE);
				SetLocalBoolean(OBJECT_SELF, 41, TRUE);
			}
			break;
		case 3:
			oDoor = GetObjectByTag("nw_door");
			break;
	}
	SetLocked(oDoor, FALSE);
	DelayCommand(0.5, AssignCommand(oDoor, ActionOpenDoor(oDoor)));
	FAB_PCPort(GetFirstPC());
}
