void SpawnSithFlanker(int nFlanker)
{
	object oFlanker = CreateObject(OBJECT_TYPE_CREATURE, "sith_flanker" + IntToString(nFlanker + 1), GetLocation(GetObjectByTag("SP_SithAssassin" + IntToString(nFlanker + 1))));
	DelayCommand(2.0, AssignCommand(oFlanker, ActionMoveToLocation(GetLocation(GetWaypointByTag("WP_SithAssassin" + IntToString(nFlanker + 1))))));
}

void SwitchToMira()
{
	SwitchPlayerCharacter(NPC_MIRA);
}

void StartMiraScene()
{
	DelayCommand(0.2, AssignCommand(GetPartyLeader(), ClearAllActions()));
	DelayCommand(0.2, AssignCommand(GetPartyLeader(), ActionJumpToObject(GetWaypointByTag("sp_mira"), TRUE)));
	SetMinOneHP(GetPartyLeader(), TRUE);
	SetGlobalFadeIn(0.5, 2.0, 0.0, 0.0, 0.0);
	AssignCommand(GetPartyLeader(), ActionStartConversation(GetPartyLeader(), "902mira"));
}

void main()
{
	int nPhase = GetScriptParameter(1);
	switch (nPhase)
	{
		case 1:
		{
			object oPC = GetFirstPC();
			object oWaypoint = GetObjectByTag("WP_ASSASSIN_FLANK");
			AssignCommand(oPC, ClearAllActions());
			AssignCommand(oPC, ActionMoveToObject(oWaypoint));
		}
			break;
		case 2:
		{
			int nFlanker = 0;
			float fDelay = 0.0;
			while (nFlanker < 10)
			{
				DelayCommand(fDelay, SpawnSithFlanker(nFlanker));
				if (nFlanker % 2)
					fDelay = fDelay + 2.0;
				nFlanker++;
			}
		}
			break;
		case 3:
			break;
		case 4:
		{
			object oPC = GetFirstPC();
			object oFlank = GetObjectByTag("InvisFlank");
			AssignCommand(oPC, ClearAllActions());
			AssignCommand(oPC, ActionMoveToObject(oFlank));
		}
			break;
		case 5:
		{
			int nFlanker = 0;
			while (nFlanker < 10)
			{
				DelayCommand(2.0, DestroyObject(GetObjectByTag("SithFlanker" + IntToString(nFlanker + 1))));
				nFlanker++;
			}
			if (IsAvailableCreature(NPC_MIRA))
			{
				SetGlobalFadeOut(2.0, 2.0, 0.0, 0.0, 0.0);
				SetFadeUntilScript();
				DelayCommand(5.5, SwitchToMira());
				DelayCommand(5.8, StartMiraScene());
			}
			else
			{
				SetGlobalFadeOut(2.0, 2.0, 0.0, 0.0, 0.0);
				SetFadeUntilScript();
				SetGlobalBoolean("MAL_TURNINTO_REMOTE", TRUE);
				DelayCommand(4.5, StartNewModule("901MAL", "wp_remote_start"));
			}
			break;
		}
	}
}
