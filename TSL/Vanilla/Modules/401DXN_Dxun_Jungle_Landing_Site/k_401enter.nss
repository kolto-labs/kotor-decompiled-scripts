// Prototypes
void RemovePartyMembers();
void StartReunion();

void RemovePartyMembers() {
	SetPartyLeader(0xFFFFFFFF);
	int nNPC = 0;
	while ((nNPC < 12)) {
		if (IsNPCPartyMember(nNPC)) {
			RemoveNPCFromPartyToBase(nNPC);
		}
		(nNPC++);
	}
}

void StartReunion() {
	object oKreia = SpawnAvailableNPC(6, GetLocation(GetObjectByTag("wp_kreia_reunion", 0)));
	SpawnAvailableNPC(GetGlobalNumber("403DXN_PARTY2_NPC1"), GetLocation(GetObjectByTag("wp_party2_reunion", 0)));
	AssignCommand(oKreia, ClearAllActions());
	DelayCommand(0.3, AssignCommand(oKreia, ActionStartConversation(GetFirstPC(), "reunion", 0, 0, 0, "", "", "", "", "", "", 0, 0xFFFFFFFF, 0xFFFFFFFF, 0)));
}

void main() {
	object oTransition = GetObjectByTag("To_402", 0);
	object oUnused1;
	object oUnused2;
	object oEntering = GetEnteringObject();
	if ((oEntering == GetFirstPC())) {
		if (GetLoadFromSaveGame()) {
			return;
		}
		if ((!GetGlobalBoolean("401_FIRST_ENTER"))) {
			SetGlobalBoolean("401_FIRST_ENTER", 1);
			SetGlobalNumber("401DXN_Visited", 1);
		}
		if (((!GetIsObjectValid(GetObjectByTag("man_guide", 0))) && (GetGlobalNumber("403DXN_Camp_Visited") > 0))) {
			CreateObject(1, "f_man_guide", GetLocation(GetWaypointByTag("WP_MANSPAWN")), 0);
			SetGlobalNumber("401DXN_Man_Guide", 1);
		}
		if ((((GetJournalEntry("altroute") == 20) && (!GetLocalBoolean(oTransition, 41))) && GetIsObjectValid(GetObjectByTag("atton", 0)))) {
			if ((!IsNPCPartyMember(0))) {
				DestroyObject(GetObjectByTag("atton", 0), 0.0, 0, 0.0, 0);
			}
			SetLocalBoolean(oTransition, 41, 1);
		}
	}
	if ((((!GetLocalBoolean(OBJECT_SELF, 51)) && (GetGlobalNumber("506OND_End") > 0)) && (oEntering == GetFirstPC()))) {
		AurPostString("Reunion Starts...", 5, 5, 5.0);
		SetNPCSelectability(GetGlobalNumber("403DXN_PARTY2_NPC1"), 1);
		SetNPCSelectability(GetGlobalNumber("403DXN_PARTY2_NPC2"), 1);
		SetNPCSelectability(GetGlobalNumber("403DXN_PARTY2_NPC3"), 1);
		SetLocalBoolean(OBJECT_SELF, 51, 1);
		SetGlobalFadeOut(0.0, 0.0, 0.0, 0.0, 0.0);
		SetFadeUntilScript();
		SetGlobalFadeIn(1.0, 2.0, 0.0, 0.0, 0.0);
		DelayCommand(0.2, RemovePartyMembers());
		DelayCommand(1.0, StartReunion());
	}
}
