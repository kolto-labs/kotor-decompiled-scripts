int BATTLE_MOVIE_NONE = 0;
int BATTLE_MOVIE_NO_MINES = 1;
int BATTLE_MOVIE_MANY_MINES = 2;
int BATTLE_MOVIE_TURRETS_ACTIVE = 3;
int BATTLE_MOVIE_TURRETS_DISABLED = 4;

void ResetSquadAssignments();
string GetWestSquadTag();
string GetEastSquadTag();
string GetWestSquadTemplate();
string GetEastSquadTemplate();
void RemoveMercenaries();
void RemoveMilitia();
int UpdateMineJournal();
void UpdateDroidJournal();
int UpdateTurretJournal();
void UpdateMoraleJournal();
void UpdateDoorJournal();
void UpdateMedicalJournal();

void ResetSquadAssignments() {
	SetGlobalNumber("601DAN_1Squad", 1);
	SetGlobalNumber("601DAN_2Squad", 2);
	SetGlobalNumber("601DAN_3Squad", 4);
	SetGlobalBoolean("601DAN_PC_DOOR_DEFEND", 1);
}

string GetWestSquadTag() {
	if (GetGlobalNumber("601DAN_1Squad") == 1) {
		return "g_militia";
	}
	else if (GetGlobalNumber("601DAN_2Squad") == 1) {
		return "g_militia4";
	}
	else if (GetGlobalNumber("601DAN_3Squad") == 1) {
		return "g_militia2";
	}
	else {
		return "ERROR";
	}
}

string GetEastSquadTag() {
	if (GetGlobalNumber("601DAN_1Squad") == 2) {
		return "g_militia";
	}
	else if (GetGlobalNumber("601DAN_2Squad") == 2) {
		return "g_militia4";
	}
	else if (GetGlobalNumber("601DAN_3Squad") == 2) {
		return "g_militia2";
	}
	else {
		return "ERROR";
	}
}

string GetWestSquadTemplate() {
	if (GetGlobalNumber("601DAN_1Squad") == 1) {
		return "g_militia004";
	}
	else if (GetGlobalNumber("601DAN_2Squad") == 1) {
		return "g_militia006";
	}
	else if (GetGlobalNumber("601DAN_3Squad") == 1) {
		return "g_militia005";
	}
	else {
		return "ERROR";
	}
}

string GetEastSquadTemplate() {
	if (GetGlobalNumber("601DAN_1Squad") == 2) {
		return "g_militia004";
	}
	else if (GetGlobalNumber("601DAN_2Squad") == 2) {
		return "g_militia006";
	}
	else if (GetGlobalNumber("601DAN_3Squad") == 2) {
		return "g_militia005";
	}
	else {
		return "ERROR";
	}
}

void RemoveMercenaries() {
	int nDebugLine = 5;
	int nMercenary = 0;
	object oMercenary = GetObjectByTag("g_merc_east", 0);
	while (GetIsObjectValid(oMercenary)) {
		AurPostString("nuking a merc", 5, nDebugLine++, 5.0);
		DestroyObject(oMercenary);
		oMercenary = GetObjectByTag("g_merc_east", nMercenary++);
	}
	oMercenary = GetObjectByTag("g_merc_west", 0);
	while (GetIsObjectValid(oMercenary)) {
		AurPostString("nuking a merc", 5, nDebugLine++, 5.0);
		DestroyObject(oMercenary);
		oMercenary = GetObjectByTag("g_merc_west", nMercenary++);
	}
}

void RemoveMilitia() {
	string sWestSquad = GetWestSquadTag();
	string sEastSquad = GetEastSquadTag();
	object oMilitia;
	int nMilitia;
	int nInstance = 0;
	nMilitia = 21;
	while (nMilitia < 24) {
		oMilitia = GetObjectByTag(sWestSquad, nInstance);
		nInstance++;
		DestroyObject(oMilitia);
		nMilitia++;
	}
	nInstance = 0;
	nMilitia = 11;
	while (nMilitia < 14) {
		oMilitia = GetObjectByTag(sEastSquad, nInstance);
		nInstance++;
		DestroyObject(oMilitia);
		nMilitia++;
	}
}

int UpdateMineJournal() {
	int nWestMines = GetGlobalNumber("601DAN_Mines_West");
	int nEastMines = GetGlobalNumber("601DAN_Mines_East");
	if (nWestMines == 0 && nEastMines == 0) {
		AddJournalQuestEntry("khoonda_traps", 96, 0);
		return BATTLE_MOVIE_NO_MINES;
	}
	else if (nWestMines >= 10 && nEastMines >= 10) {
		AddJournalQuestEntry("khoonda_traps", 91, 0);
		return BATTLE_MOVIE_MANY_MINES;
	}
	else if (nWestMines + nEastMines > 12 && (nWestMines < 10 || nEastMines < 10)) {
		AddJournalQuestEntry("khoonda_traps", 90, 0);
		return BATTLE_MOVIE_NONE;
	}
	else if (nWestMines + nEastMines < 12 && (nWestMines > 0 || nEastMines > 0)) {
		AddJournalQuestEntry("khoonda_traps", 95, 0);
		return BATTLE_MOVIE_NONE;
	}
	else {
		AddJournalQuestEntry("khoonda_traps", 97, 0);
		return BATTLE_MOVIE_NONE;
	}
}

void UpdateDroidJournal() {
	int nActiveDroids = GetGlobalNumber("602DAN_Droids_Active");
	int nDroidState = GetGlobalNumber("602DAN_Droid_State");
	if (nActiveDroids < 3) {
		AddJournalQuestEntry("khoonda_droids", 92, 0);
	}
	else if (nDroidState == 0 && nActiveDroids == 3) {
		AddJournalQuestEntry("khoonda_droids", 90, 0);
	}
	else if (nDroidState == 1) {
		AddJournalQuestEntry("khoonda_droids", 91, 0);
	}
	else {
		AddJournalQuestEntry("khoonda_droids", 92, 0);
	}
}

int UpdateTurretJournal() {
	int nTurretState = GetGlobalNumber("602DAN_Turret_State");
	if (nTurretState == 1) {
		AddJournalQuestEntry("khoonda_guns", 90, 0);
		return BATTLE_MOVIE_TURRETS_ACTIVE;
	}
	else if (nTurretState == 2) {
		AddJournalQuestEntry("khoonda_guns", 91, 0);
		return BATTLE_MOVIE_TURRETS_ACTIVE;
	}
	else if (nTurretState == 0) {
		AddJournalQuestEntry("khoonda_guns", 93, 0);
		return BATTLE_MOVIE_NONE;
	}
	else if (nTurretState == 3) {
		AddJournalQuestEntry("khoonda_guns", 94, 0);
		return BATTLE_MOVIE_NONE;
	}
	else if (nTurretState == 4) {
		AddJournalQuestEntry("khoonda_guns", 92, 0);
		return BATTLE_MOVIE_TURRETS_DISABLED;
	}
	else {
		AddJournalQuestEntry("khoonda_guns", 93, 0);
		return BATTLE_MOVIE_NONE;
	}
}

void UpdateMoraleJournal() {
	int nSide = GetGlobalNumber("601DAN_Side");
	if (nSide == 2) {
		AddJournalQuestEntry("khoonda_morale", 91, 0);
	}
	else if (nSide == 1) {
		int nRecruits = 0;
		if (GetGlobalNumber("605DAN_Jorran") == 1) {
			nRecruits++;
		}
		if (GetGlobalNumber("602DAN_Suulru") == 1) {
			nRecruits++;
		}
		if (GetGlobalNumber("601DAN_Akkere") == 1) {
			nRecruits++;
		}
		if (GetGlobalNumber("601DAN_Dillan") == 1) {
			nRecruits++;
		}
		if (nRecruits == 4) {
			AddJournalQuestEntry("khoonda_morale", 90, 0);
		}
		else if (nRecruits == 0) {
			AddJournalQuestEntry("khoonda_morale", 92, 0);
		}
		else {
			AddJournalQuestEntry("khoonda_morale", 93, 0);
		}
	}
}

void UpdateDoorJournal() {
	if (GetJournalEntry("khoonda_doors") == 10) {
		int nDoorState = GetGlobalNumber("601DAN_Khoonda_Doors");
		if (nDoorState == 1) {
			AddJournalQuestEntry("khoonda_doors", 91, 0);
		}
		else if (nDoorState == 2) {
			AddJournalQuestEntry("khoonda_doors", 90, 0);
		}
		else {
			AddJournalQuestEntry("khoonda_doors", 92, 0);
		}
	}
}

void UpdateMedicalJournal() {
	int nFirstPatient = GetGlobalNumber("602DAN_Wounded1_State");
	int nSecondPatient = GetGlobalNumber("602DAN_Wounded2_State");
	int nThirdPatient = GetGlobalNumber("602DAN_Wounded3_State");
	int nFourthPatient = GetGlobalNumber("602DAN_Wounded4_State");
	if (((nFirstPatient == 1 && (nSecondPatient = 1)) && (nThirdPatient = 1)) && (nFourthPatient = 1)) {
		AddJournalQuestEntry("khoonda_medic", 92, 0);
	}
	else if (((nFirstPatient == 2 && (nSecondPatient = 2)) && (nThirdPatient = 2)) && (nFourthPatient = 2)) {
		AddJournalQuestEntry("khoonda_medic", 91, 0);
	}
	else {
		AddJournalQuestEntry("khoonda_medic", 93, 0);
	}
}

void main() {
	int nScene = GetScriptParameter(1);
	switch (nScene) {
		case 0:
			AurPostString("ERROR: a_khoondad script.", 5, 15, 10.0);
			break;
		case 1:
			{
				object oVrook = GetObjectByTag("npc_vrook", 0);
				if (GetIsObjectValid(oVrook)) {
					DestroyObject(oVrook);
				}
			}
			break;
		case 2:
			ResetSquadAssignments();
			break;
		case 3:
			{
				int nSquadFlags = GetScriptParameter(2);
				string sSquadGlobal;
				if (nSquadFlags & 1) {
					sSquadGlobal = "601DAN_1Squad";
				}
				else if (nSquadFlags & 2) {
					sSquadGlobal = "601DAN_2Squad";
				}
				else if (nSquadFlags & 4) {
					sSquadGlobal = "601DAN_3Squad";
				}
				else {
					sSquadGlobal = "ERROR";
				}
				int nSquadAssignment;
				if (nSquadFlags & 8) {
					SetLocalBoolean(GetObjectByTag("npc_zherron", 0), 50, 1);
					nSquadAssignment = 1;
				}
				else if (nSquadFlags & 16) {
					SetLocalBoolean(GetObjectByTag("npc_zherron", 0), 51, 1);
					nSquadAssignment = 2;
				}
				else if (nSquadFlags & 32) {
					SetLocalBoolean(GetObjectByTag("npc_zherron", 0), 53, 1);
					nSquadAssignment = 4;
				}
				else {
					nSquadAssignment = 0;
				}
				if (sSquadGlobal == "ERROR" || nSquadAssignment == 0) {
					AurPostString("ERROR: Setting squads!", 5, 15, 10.0);
				}
				else {
					SetGlobalNumber(sSquadGlobal, nSquadAssignment);
				}
			}
			break;
		case 4:
			{
				int bDefendDoors = GetScriptParameter(2);
				SetGlobalBoolean("601DAN_PC_DOOR_DEFEND", bDefendDoors);
			}
			break;
		case 5:
			{
				string sWestSquad = GetWestSquadTag();
				string sEastSquad = GetEastSquadTag();
				object oMilitia;
				int nMilitia;
				int nInstance = 0;
				nMilitia = 1;
				while (nMilitia < 4) {
					oMilitia = GetObjectByTag(sWestSquad, nInstance);
					nInstance++;
					AssignCommand(oMilitia, ClearAllActions());
					AssignCommand(oMilitia, ActionPlayAnimation(108, 1.0, 0.0));
					{
						effect eAttack = EffectAttackIncrease(10, 0);
						ApplyEffectToObject(DURATION_TYPE_PERMANENT, eAttack, oMilitia);
					}
					nMilitia++;
				}
				nInstance = 0;
				nMilitia = 4;
				while (nMilitia < 7) {
					oMilitia = GetObjectByTag(sEastSquad, nInstance);
					nInstance++;
					AssignCommand(oMilitia, ClearAllActions());
					AssignCommand(oMilitia, ActionPlayAnimation(108, 1.0, 0.0));
					{
						effect eAttack = EffectAttackIncrease(10, 0);
						ApplyEffectToObject(DURATION_TYPE_PERMANENT, eAttack, oMilitia);
					}
					nMilitia++;
				}
			}
			break;
		case 6:
			{
				string sWestSquad = GetWestSquadTag();
				string sEastSquad = GetEastSquadTag();
				object oMilitia;
				int nMilitia;
				int nInstance = 0;
				nMilitia = 1;
				while (nMilitia < 4) {
					oMilitia = GetObjectByTag(sWestSquad, nInstance);
					nInstance++;
					AssignCommand(oMilitia, ClearAllActions());
					if (nMilitia < 2) {
						AssignCommand(oMilitia, ActionPlayAnimation(108, 1.0, 0.0));
					}
					{
						effect eAttack = EffectAttackIncrease(5, 0);
						ApplyEffectToObject(DURATION_TYPE_PERMANENT, eAttack, oMilitia);
					}
					nMilitia++;
				}
				nInstance = 0;
				nMilitia = 4;
				while (nMilitia < 7) {
					oMilitia = GetObjectByTag(sEastSquad, nInstance);
					nInstance++;
					AssignCommand(oMilitia, ClearAllActions());
					if (nMilitia < 6) {
						AssignCommand(oMilitia, ActionPlayAnimation(108, 1.0, 0.0));
					}
					{
						effect eAttack = EffectAttackIncrease(5, 0);
						ApplyEffectToObject(DURATION_TYPE_PERMANENT, eAttack, oMilitia);
					}
					nMilitia++;
				}
			}
			break;
		case 7:
			{
				string sWestSquad = GetWestSquadTag();
				string sEastSquad = GetEastSquadTag();
				object oMilitia;
				int nMilitia;
				int nInstance = 0;
				nMilitia = 1;
				while (nMilitia < 4) {
					oMilitia = GetObjectByTag(sWestSquad, nInstance);
					nInstance++;
					AssignCommand(oMilitia, ClearAllActions());
					AssignCommand(oMilitia, ActionPlayAnimation(104, 1.0, 0.0));
					nMilitia++;
				}
				nInstance = 0;
				nMilitia = 4;
				while (nMilitia < 7) {
					oMilitia = GetObjectByTag(sEastSquad, nInstance);
					nInstance++;
					AssignCommand(oMilitia, ClearAllActions());
					AssignCommand(oMilitia, ActionPlayAnimation(104, 1.0, 0.0));
					nMilitia++;
				}
			}
			break;
		case 8:
			{
				string sWestSquad = GetWestSquadTag();
				string sEastSquad = GetEastSquadTag();
				object oMilitia;
				int nMilitia;
				int nInstance = 0;
				nMilitia = 1;
				while (nMilitia < 4) {
					oMilitia = GetObjectByTag(sWestSquad, nInstance);
					nInstance++;
					AssignCommand(oMilitia, ClearAllActions());
					{
						float fDelay;
						int nRoll = d2(1);
						if (nRoll == 1) {
							fDelay = 0.1;
						}
						else {
							fDelay = 0.3;
						}
						DelayCommand(fDelay, AssignCommand(oMilitia, ActionPlayAnimation(18, 1.0, 2.0)));
						effect eAttack = EffectAttackDecrease(5, 0);
						ApplyEffectToObject(DURATION_TYPE_PERMANENT, eAttack, oMilitia);
					}
					nMilitia++;
				}
				nInstance = 0;
				nMilitia = 4;
				while (nMilitia < 7) {
					oMilitia = GetObjectByTag(sEastSquad, nInstance);
					nInstance++;
					AssignCommand(oMilitia, ClearAllActions());
					{
						float fDelay;
						int nRoll = d2(1);
						if (nRoll == 1) {
							fDelay = 0.1;
						}
						else {
							fDelay = 0.3;
						}
						DelayCommand(fDelay, AssignCommand(oMilitia, ActionPlayAnimation(18, 1.0, 2.0)));
						effect eAttack = EffectAttackDecrease(5, 0);
						ApplyEffectToObject(DURATION_TYPE_PERMANENT, eAttack, oMilitia);
					}
					nMilitia++;
				}
			}
			break;
		case 10:
			SetGlobalFadeOut(0.0, 0.0, 0.0, 0.0, 0.0);
			SetFadeUntilScript();
			ResetSquadAssignments();
			{
				string sWestTemplate = GetWestSquadTemplate();
				string sEastTemplate = GetEastSquadTemplate();
				int nMilitia = 1;
				while (nMilitia < 7) {
					{
						string sWaypoint = "sp_g_militia" + IntToString(nMilitia);
						object oWaypoint = GetObjectByTag(sWaypoint, 0);
						if (GetIsObjectValid(oWaypoint)) {
							if (nMilitia < 4) {
								CreateObject(OBJECT_TYPE_CREATURE, sWestTemplate, GetLocation(oWaypoint), 0);
							}
							else {
								CreateObject(OBJECT_TYPE_CREATURE, sEastTemplate, GetLocation(oWaypoint), 0);
							}
						}
						else {
							AurPostString("ERROR spawning militia!", 5, 15, 10.0);
						}
					}
					nMilitia++;
				}
				SetGlobalFadeIn(1.0, 1.0, 0.0, 0.0, 0.0);
			}
			break;
		case 11:
			SetGlobalFadeOut(0.0, 1.0, 0.0, 0.0, 0.0);
			SetFadeUntilScript();
			break;
		case 12:
			break;
		case 13:
			break;
		case 14:
			break;
		case 15:
			break;
		case 16:
			break;
		case 17:
			break;
		case 18:
			SetGlobalNumber("601DAN_Side", 2);
			break;
		case 19:
			{
				RemoveMercenaries();
				RemoveMilitia();
				SetGlobalNumber("601DAN_Battle_Mili", 2);
				int nMineMovie = UpdateMineJournal();
				UpdateDroidJournal();
				int nTurretMovie = UpdateTurretJournal();
				UpdateMoraleJournal();
				UpdateDoorJournal();
				UpdateMedicalJournal();
				if (nMineMovie == BATTLE_MOVIE_NO_MINES) {
					QueueMovie("KhoMov04", TRUE);
				}
				else if (nMineMovie == BATTLE_MOVIE_MANY_MINES) {
					QueueMovie("KhoMov03", TRUE);
				}
				if (nTurretMovie == BATTLE_MOVIE_TURRETS_ACTIVE) {
					QueueMovie("KhoMov01", TRUE);
				}
				else if (nTurretMovie == BATTLE_MOVIE_TURRETS_DISABLED) {
					QueueMovie("KhoMov02", TRUE);
				}
				QueueMovie("KhoMov05", TRUE);
				PlayMovieQueue(TRUE);
			}
			break;
		case 20:
			StartNewModule("602DAN", "From_Battle_PC", "", "", "", "", "", "");
			break;
	}
}
