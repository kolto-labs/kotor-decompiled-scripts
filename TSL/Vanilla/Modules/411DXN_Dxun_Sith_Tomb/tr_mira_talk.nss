#include "k_inc_fab"

void main()
{
	if (GetLocalBoolean(OBJECT_SELF, 50))
		return;

	object oEntering = GetEnteringObject();
	if (!GetIsPartyLeader(oEntering))
		return;

	FAB_PCPort(GetFirstPC());

	int nTrigger;
	object oPC = GetFirstPC();
	object oMira = GetObjectByTag("fake_mira");
	if (GetTag(OBJECT_SELF) == "tr_mira_talk_1")
		nTrigger = 1;
	if (GetTag(OBJECT_SELF) == "tr_mira_talk_2")
		nTrigger = 2;
	if (GetTag(OBJECT_SELF) == "tr_mira_talk_3")
		nTrigger = 3;
	if (GetTag(OBJECT_SELF) == "tr_mira_talk_4")
		nTrigger = 4;
	switch (nTrigger)
	{
		case 1:
			break;
		case 2:
			break;
		case 3:
			break;
		case 4:
			if (!GetLocalBoolean(GetObjectByTag("tr_mira_talk_4"), 45))
			{
				SetLocalBoolean(GetObjectByTag("tr_mira_talk_4"), 45, TRUE);
				DelayCommand(0.1, AssignCommand(oMira, ActionStartConversation(GetFirstPC(), "cnpc_dse")));
				SetLocalBoolean(GetObjectByTag("tr_mira_talk_4"), 50, TRUE);
				SetLocalBoolean(GetObjectByTag("tr_mira_talk_4", 1), 50, TRUE);
			}
			break;
	}
}
