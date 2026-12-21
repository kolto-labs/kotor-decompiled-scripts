// Reconstructed earlier ambient, listening and waypoint routines. The original include name is unknown.
// Globals
int SW_BOSS_ATTACK_TYPE_GRENADE = 1;
int SW_BOSS_ATTACK_TYPE_FORCE_POWER = 2;
int SW_BOSS_ATTACK_TYPE_NPC = 3;
int SW_BOSS_ATTACK_TYPE_PC = 4;
int SW_BOSS_ATTACK_ANY = 5;
int SW_NUMBER_COMBO_ROUTINE = 3;
int SW_NUMBER_COMBO_INDEX = 4;
int SW_NUMBER_LAST_COMBO = 5;
int SW_NUMBER_ROUND_COUNTER = 6;
int SW_COMBO_RANGED_FEROCIOUS = 1;
int SW_COMBO_RANGED_AGGRESSIVE = 2;
int SW_COMBO_RANGED_DISCIPLINED = 3;
int SW_COMBO_RANGED_CAUTIOUS = 4;
int SW_COMBO_MELEE_FEROCIOUS = 5;
int SW_COMBO_MELEE_AGGRESSIVE = 6;
int SW_COMBO_MELEE_DISCIPLINED = 7;
int SW_COMBO_MELEE_CAUTIOUS = 8;
int SW_COMBO_BUFF_PARTY = 9;
int SW_COMBO_BUFF_DEBILITATE = 10;
int SW_COMBO_BUFF_DAMAGE = 11;
int SW_COMBO_BUFF_DEBILITATE_DESTROY = 12;
int SW_COMBO_SUPRESS_DEBILITATE_DESTROY = 13;
int SW_COMBO_SITH_ATTACK = 14;
int SW_COMBO_BUFF_ATTACK = 15;
int SW_COMBO_SITH_CONFOUND = 16;
int SW_COMBO_JEDI_SMITE = 17;
int SW_COMBO_SITH_TAUNT = 18;
int SW_COMBO_SITH_BLADE = 19;
int SW_COMBO_SITH_CRUSH = 20;
int SW_COMBO_JEDI_CRUSH = 21;
int SW_COMBO_SITH_BRUTALIZE = 22;
int SW_COMBO_SITH_DRAIN = 23;
int SW_COMBO_SITH_ESCAPE = 24;
int SW_COMBO_JEDI_BLITZ = 25;
int SW_COMBO_SITH_SPIKE = 26;
int SW_COMBO_SITH_SCYTHE = 27;
int SW_COMBO_DROID_UTILITIES = 28;
int SW_COMBO_DROID_UTILITIES_2 = 29;
int SW_FLAG_TARGET_FRIEND = 59;
int WALKWAYS_CURRENT_POSITION = 0;
int WALKWAYS_END_POINT = 1;
int WALKWAYS_SERIES_NUMBER = 2;
int SW_FLAG_AMBIENT_ANIMATIONS = 29;
int SW_FLAG_AMBIENT_ANIMATIONS_MOBILE = 30;
int SW_FLAG_WAYPOINT_WALK_ONCE = 34;
int SW_FLAG_WAYPOINT_WALK_CIRCULAR = 35;
int SW_FLAG_WAYPOINT_WALK_PATH = 36;
int SW_FLAG_WAYPOINT_WALK_STOP = 37;
int SW_FLAG_WAYPOINT_WALK_RANDOM = 38;
int SW_FLAG_WAYPOINT_WALK_RUN = 39;
int SW_FLAG_WAYPOINT_DIRECTION = 41;
int SW_FLAG_WAYPOINT_DEACTIVATE = 42;
int SW_FLAG_WAYPOINT_WALK_STOP_LONG = 46;
int SW_FLAG_WAYPOINT_WALK_STOP_RANDOM = 47;
int DR_HIGH_LEVEL = 15;
int DR_MEDIUM_LEVEL = 10;
int DR_LOW_LEVEL = 5;
int DR_SUBRACE_BEAST = 2;
int nLastAction;
int nLastActionID;
int nLastTalentCode;
object oLastTarget;
int nTalentSuccessCode;
int nIsLastTargetDebil;
int nLastCombo;
int nLastComboIndex;
int nCurrentCombo;
int nBossSwitchCurrent;
int AMBIENT_PRESENCE_DAY_ONLY = 1;
int AMBIENT_PRESENCE_NIGHT_ONLY = 2;
int AMBIENT_PRESENCE_ALWAYS_PRESENT = 3;
int SW_FLAG_EVENT_ON_PERCEPTION = 20;
int SW_FLAG_EVENT_ON_ATTACKED = 21;
int SW_FLAG_EVENT_ON_DAMAGED = 22;
int SW_FLAG_EVENT_ON_FORCE_AFFECTED = 23;
int SW_FLAG_EVENT_ON_DISTURBED = 24;
int SW_FLAG_EVENT_ON_COMBAT_ROUND_END = 25;
int SW_FLAG_EVENT_ON_DIALOGUE = 26;
int SW_FLAG_EVENT_ON_DEATH = 27;
int SW_FLAG_EVENT_ON_HEARTBEAT = 28;
int SW_FLAG_FAST_BUFF = 31;
int SW_FLAG_ASC_IS_BUSY = 32;
int SW_FLAG_ASC_AGGRESSIVE_MODE = 33;
int SW_FLAG_AMBIENT_DAY_ONLY = 40;
int SW_FLAG_AMBIENT_NIGHT_ONLY = 43;
int SW_FLAG_EVENT_ON_SPELL_CAST_AT = 44;
int SW_FLAG_EVENT_ON_BLOCKED = 45;
int SW_FLAG_ON_DIALOGUE_COMPUTER = 48;
int SW_FLAG_FORMATION_POSITION_0 = 49;
int SW_FLAG_FORMATION_POSITION_1 = 50;
int SW_FLAG_FORMATION_POSITION_2 = 51;
int SW_FLAG_FORMATION_POSITION_3 = 52;
int SW_FLAG_FORMATION_POSITION_4 = 53;
int SW_FLAG_FORMATION_POSITION_5 = 54;
int SW_FLAG_FORMATION_POSITION_6 = 55;
int SW_FLAG_FORMATION_POSITION_7 = 56;
int SW_FLAG_FORMATION_POSITION_8 = 57;
int SW_FLAG_FORMATION_POSITION_9 = 58;
int SW_FLAG_COMMONER_BEHAVIOR = 60;
int SW_FLAG_SPECTATOR_STATE = 61;
int SW_FLAG_AI_OFF = 62;
int SW_CANDEROUS_COMBAT_REGEN = 63;
int SW_FLAG_BOSS_AI = 64;
int SW_FLAG_SHIELD_USED = 65;
int SW_FLAG_EVENT_ON_DIALOGUE_END = 66;
int SW_FLAG_RESISTANCES_APPLIED = 67;
int SW_FLAG_EVENT_DIALOGUE_END = 68;
int GEN_TALENT_SUPRESS_FORCE = 1;
int GEN_TALENT_REMOVE_POISON = 2;
int GEN_TALENT_HEALING = 3;
int GEN_TALENT_BUFF = 4;

// Prototypes
void GN_PlayWalkWaysAnimation();
void GN_SetSpawnInCondition(int nFlag, int nState = TRUE);
int GN_GetWayPointDirection(int intParam1, int intParam2);
int GN_GetSpawnInCondition(int intParam1);
void GN_WalkWayPoints();
void DR_CreateLowTreasure();
void DR_CreateFillerCredits();
void DR_CreateMidTreasure();
void DR_CreateHighTreasure();
void DR_CreateRandomTreasure(object objectParam1);
int DR_SpawnCreatureTreasure(object objectParam1);
void GN_SetUpWayPoints();
void GN_SetListeningPatterns();
void GN_SetDayNightPresence(int intParam1);

void GN_PlayWalkWaysAnimation() {
	int nRandom = d8(1);
	if ((nRandom == 1)) {
		ActionPlayAnimation(103, 1.0, 0.0);
	}
	else {
		if ((nRandom == 2)) {
			ActionPlayAnimation(102, 1.0, 0.0);
		}
		else {
			if ((nRandom == 3)) {
				ActionPlayAnimation(1, 1.0, 3.0);
			}
			else {
				if ((((nRandom == 4) || (nRandom == 5)) && (GetRacialType(OBJECT_SELF) != 5))) {
					if ((GetGender(OBJECT_SELF) == 0)) {
						GN_SetSpawnInCondition(SW_FLAG_AMBIENT_ANIMATIONS, 0);
						ActionPlayAnimation(24, 1.0, 20.4);
						ActionDoCommand(GN_SetSpawnInCondition(SW_FLAG_AMBIENT_ANIMATIONS, 1));
					}
					else {
						if ((GetGender(OBJECT_SELF) == 1)) {
							GN_SetSpawnInCondition(SW_FLAG_AMBIENT_ANIMATIONS, 0);
							ActionPlayAnimation(24, 1.0, 13.3);
							ActionDoCommand(GN_SetSpawnInCondition(SW_FLAG_AMBIENT_ANIMATIONS, 1));
						}
					}
				}
				else {
					if ((((nRandom == 6) || (nRandom == 4)) || (nRandom == 5))) {
						ActionPlayAnimation(100, 1.0, 0.0);
					}
					else {
						if ((nRandom == 7)) {
							ActionPlayAnimation(101, 1.0, 0.0);
						}
						else {
							if ((nRandom == 8)) {
								GN_SetSpawnInCondition(SW_FLAG_AMBIENT_ANIMATIONS, 0);
								ActionPlayAnimation(1, 1.0, 5.0);
								ActionDoCommand(GN_SetSpawnInCondition(SW_FLAG_AMBIENT_ANIMATIONS, 1));
							}
						}
					}
				}
			}
		}
	}
}

void GN_SetSpawnInCondition(int intParam1, int intParam2) {
	SetLocalBoolean(OBJECT_SELF, intParam1, intParam2);
}

int GN_GetWayPointDirection(int intParam1, int intParam2) {
	int int1;
	int int2 = GN_GetSpawnInCondition(SW_FLAG_WAYPOINT_DIRECTION);
	if (((intParam1 == intParam2) && (int2 == 0))) {
		int1 = (-1);
		GN_SetSpawnInCondition(SW_FLAG_WAYPOINT_DIRECTION, 1);
	}
	else {
		if (((intParam2 == 1) && (int2 == 1))) {
			int1 = 1;
			GN_SetSpawnInCondition(SW_FLAG_WAYPOINT_DIRECTION, 0);
		}
		else {
			if ((int2 == 0)) {
				int1 = 1;
			}
			else {
				if ((int2 == 1)) {
					int1 = (-1);
				}
			}
		}
	}
	return int1;
}

int GN_GetSpawnInCondition(int intParam1) {
	int nLocalBool = GetLocalBoolean(OBJECT_SELF, intParam1);
	if ((nLocalBool > 0)) {
		return 1;
	}
	return 0;
}

void GN_WalkWayPoints() {
	if ((!GN_GetSpawnInCondition(SW_FLAG_WAYPOINT_DEACTIVATE))) {
		string string1 = "POST_";
		string string2 = "WP_";
		string string3;
		int nLocal = GetLocalNumber(OBJECT_SELF, WALKWAYS_CURRENT_POSITION);
		int int4 = GetLocalNumber(OBJECT_SELF, WALKWAYS_END_POINT);
		int int6 = GetLocalNumber(OBJECT_SELF, WALKWAYS_SERIES_NUMBER);
		if (((nLocal < 10) && (nLocal > 0))) {
			string3 = ("0" + IntToString(nLocal));
		}
		else {
			if ((nLocal == 0)) {
				if (GN_GetSpawnInCondition(SW_FLAG_WAYPOINT_WALK_RANDOM)) {
					nLocal = (Random(int4) + 1);
					if ((nLocal < 10)) {
						string3 = ("0" + IntToString(nLocal));
					}
					else {
						string3 = IntToString(nLocal);
					}
				}
				else {
					string3 = "01";
				}
			}
			else {
				if ((nLocal < 10)) {
					string3 = ("0" + IntToString(nLocal));
				}
				else {
					string3 = IntToString(nLocal);
				}
			}
		}
		string string9;
		string string10;
		if ((int6 > 0)) {
			string string11;
			if ((int6 < 10)) {
				string11 = ("0" + IntToString(int6));
			}
			else {
				string11 = IntToString(int6);
			}
			string10 = ((string2 + string11) + "_02");
		}
		else {
			string10 = ((string2 + GetTag(OBJECT_SELF)) + "_02");
		}
		object oWP = GetWaypointByTag(string10);
		if (((int4 == 0) && GetIsObjectValid(oWP))) {
		}
		if (GetIsObjectValid(oWP)) {
			int nLen = GetStringLength(string10);
			string9 = (GetStringLeft(string10, (nLen - 2)) + string3);
		}
		else {
			string2 = "UNKNOWN";
			string9 = (string1 + GetTag(OBJECT_SELF));
		}
		object object3 = GetWaypointByTag(string9);
		int int14 = GN_GetSpawnInCondition(SW_FLAG_WAYPOINT_WALK_RUN);
		if ((GetDistanceToObject2D(object3) <= 2.5)) {
			int int16;
			if (GN_GetSpawnInCondition(SW_FLAG_WAYPOINT_WALK_RANDOM)) {
				nLocal = (Random(int4) + 1);
			}
			else {
				if (((nLocal < int4) && (!GN_GetSpawnInCondition(SW_FLAG_WAYPOINT_WALK_RANDOM)))) {
					int16 = GN_GetWayPointDirection(int4, nLocal);
					nLocal = (nLocal + int16);
				}
				else {
					if ((nLocal == int4)) {
						int16 = GN_GetWayPointDirection(int4, nLocal);
						if (GN_GetSpawnInCondition(SW_FLAG_WAYPOINT_WALK_ONCE)) {
							GN_SetSpawnInCondition(SW_FLAG_WAYPOINT_DEACTIVATE, 1);
						}
						else {
							if (GN_GetSpawnInCondition(SW_FLAG_WAYPOINT_WALK_CIRCULAR)) {
								nLocal = 1;
								GN_SetSpawnInCondition(SW_FLAG_WAYPOINT_DIRECTION, 0);
							}
							else {
								nLocal = (nLocal + int16);
							}
						}
					}
				}
			}
		}
		if (GetIsObjectValid(GetWaypointByTag(string9))) {
			int nRandom;
			if (GN_GetSpawnInCondition(SW_FLAG_WAYPOINT_WALK_STOP)) {
				nRandom = d3(1);
			}
			else {
				if (GN_GetSpawnInCondition(SW_FLAG_WAYPOINT_WALK_STOP_LONG)) {
					nRandom = (d6(1) + 6);
				}
				else {
					if (GN_GetSpawnInCondition(SW_FLAG_WAYPOINT_WALK_STOP_RANDOM)) {
						nRandom = d12(1);
					}
					else {
						if ((nRandom > 0)) {
							PrintString("Wait being added to stack");
							ActionWait(IntToFloat(nRandom));
						}
					}
				}
			}
			object3 = GetWaypointByTag(string9);
			float float3 = (GetDistanceBetween2D(GetWaypointByTag(string9), OBJECT_SELF) / 1.25);
			if ((float3 < 30.0)) {
				float3 = 30.0;
			}
			ActionForceMoveToObject(object3, GN_GetSpawnInCondition(SW_FLAG_WAYPOINT_WALK_RUN), 2.5, float3);
			if (GN_GetSpawnInCondition(SW_FLAG_AMBIENT_ANIMATIONS)) {
				ActionDoCommand(GN_PlayWalkWaysAnimation());
			}
			SetLocalNumber(OBJECT_SELF, WALKWAYS_CURRENT_POSITION, nLocal);
			if ((string2 != "UNKNOWN")) {
				ActionDoCommand(GN_WalkWayPoints());
			}
		}
	}
}

void DR_CreateLowTreasure() {
	string string1;
	int int1 = 1;
	int nRandom = Random(6);
	switch (nRandom) {
		case 0:
			string1 = "g_i_drdrepeqp001";
			break;
		case 1:
			string1 = "g_i_credits001";
			int1 = 5;
			DR_CreateFillerCredits();
			break;
		case 2:
			string1 = "g_i_credits002";
			int1 = 10;
			DR_CreateFillerCredits();
			break;
		case 3:
			string1 = "g_i_credits003";
			int1 = 25;
			DR_CreateFillerCredits();
			break;
		case 4:
			string1 = "g_i_medeqpmnt01";
			break;
		case 5:
			string1 = "g_w_fraggren01";
			break;
	}
	CreateItemOnObject(string1, OBJECT_SELF, int1);
}

void DR_CreateFillerCredits() {
	CreateItemOnObject("g_i_credits015", OBJECT_SELF, (Random(4) + 1));
}

void DR_CreateMidTreasure() {
	string string1;
	int int1 = 1;
	int nRandom = Random(15);
	switch (nRandom) {
		case 0:
			string1 = "g_i_drdrepeqp002";
			break;
		case 1:
			string1 = "g_i_credits004";
			int1 = 50;
			DR_CreateFillerCredits();
			break;
		case 2:
			string1 = "g_i_medeqpmnt02";
			break;
		case 3:
			string1 = "g_i_cmbtshot001";
			break;
		case 4:
			string1 = "g_i_adrnaline003";
			break;
		case 5:
			string1 = "g_i_adrnaline002";
			break;
		case 6:
			string1 = "g_i_adrnaline001";
			break;
		case 7:
			string1 = "g_w_stungren01";
			int1 = 2;
			break;
		case 8:
			string1 = "g_w_fraggren01";
			int1 = 2;
			break;
		case 9:
			string1 = "g_w_poisngren01";
			break;
		case 10:
			string1 = "g_w_sonicgren01";
			break;
		case 11:
			string1 = "g_w_adhsvgren001";
			break;
		case 12:
			string1 = "g_w_cryobgren001";
			break;
		case 13:
			string1 = "g_w_firegren001";
			break;
		case 14:
			string1 = "g_w_iongren01";
			break;
	}
	CreateItemOnObject(string1, OBJECT_SELF, int1);
}

void DR_CreateHighTreasure() {
	string string1;
	int int1 = 1;
	int nRandom = Random(15);
	switch (nRandom) {
		case 0:
			string1 = "g_i_drdrepeqp001";
			break;
		case 1:
			string1 = "g_w_thermldet01";
			break;
		case 2:
			string1 = "g_i_medeqpmnt03";
			break;
		case 3:
			string1 = "g_i_cmbtshot003";
			break;
		case 4:
			string1 = "g_i_cmbtshot002";
			break;
		case 5:
			string1 = "g_i_adrnaline005";
			break;
		case 6:
			string1 = "g_i_adrnaline005";
			break;
		case 7:
			string1 = "g_i_adrnaline004";
			break;
		case 8:
			string1 = "g_w_poisngren01";
			int1 = 2;
			break;
		case 9:
			string1 = "g_w_sonicgren01";
			int1 = 2;
			break;
		case 10:
			string1 = "g_w_adhsvgren001";
			int1 = 2;
			break;
		case 11:
			string1 = "g_w_cryobgren001";
			int1 = 2;
			break;
		case 12:
			string1 = "g_w_firegren001";
			int1 = 2;
			break;
		case 13:
			string1 = "g_w_iongren01";
			int1 = 2;
			break;
		case 14:
			string1 = "g_i_credits015";
			int1 = (Random(50) + 50);
			break;
	}
	CreateItemOnObject(string1, OBJECT_SELF, int1);
}

void DR_CreateRandomTreasure(object objectParam1) {
	int nLevel = GetHitDice(objectParam1);
	if ((nLevel > DR_HIGH_LEVEL)) {
		DR_CreateHighTreasure();
		if ((Random(2) == 0)) {
			DR_CreateHighTreasure();
		}
		if ((Random(2) == 0)) {
			DR_CreateMidTreasure();
		}
	}
	else {
		if (((nLevel <= DR_HIGH_LEVEL) && (nLevel > DR_MEDIUM_LEVEL))) {
			DR_CreateMidTreasure();
			if ((Random(3) == 0)) {
				DR_CreateHighTreasure();
			}
			if ((Random(2) == 0)) {
				DR_CreateMidTreasure();
			}
		}
		else {
			if (((nLevel <= DR_MEDIUM_LEVEL) && (nLevel > DR_LOW_LEVEL))) {
				DR_CreateMidTreasure();
				if ((Random(2) == 0)) {
					DR_CreateLowTreasure();
				}
			}
			else {
				DR_CreateLowTreasure();
				if ((Random(3) == 0)) {
					DR_CreateLowTreasure();
				}
				if ((Random(4) == 0)) {
					DR_CreateMidTreasure();
				}
			}
		}
	}
}

int DR_SpawnCreatureTreasure(object objectParam1) {
	int nRace = GetRacialType(objectParam1);
	int int3 = GetStandardFaction(objectParam1);
	int int5 = GetSubRace(objectParam1);
	if ((((Random(4) == 0) && (nRace != 5)) && (int5 != DR_SUBRACE_BEAST))) {
		DR_CreateRandomTreasure(objectParam1);
		return 1;
	}
	return 0;
}

void GN_SetUpWayPoints() {
	string string1;
	int nLocal = GetLocalNumber(OBJECT_SELF, WALKWAYS_SERIES_NUMBER);
	if ((nLocal > 0)) {
		string string2;
		if ((nLocal < 10)) {
			string2 = ("0" + IntToString(nLocal));
		}
		else {
			string2 = IntToString(nLocal);
		}
		string1 = ("WP_" + string2);
	}
	else {
		string1 = ("WP_" + GetTag(OBJECT_SELF));
	}
	int int3 = 1;
	string string6 = (string1 + "_01");
	object oWP = GetWaypointByTag(string6);
	while (GetIsObjectValid(oWP)) {
		(int3++);
		if ((int3 < 10)) {
			string6 = ((string1 + "_0") + IntToString(int3));
		}
		else {
			string6 = ((string1 + "_") + IntToString(int3));
		}
		oWP = GetWaypointByTag(string6);
	}
	int3 = (int3 - 1);
	if ((int3 > 0)) {
		SetLocalNumber(OBJECT_SELF, WALKWAYS_END_POINT, int3);
	}
}

void GN_SetListeningPatterns() {
	SetListening(OBJECT_SELF, 1);
	SetListenPattern(OBJECT_SELF, "GEN_I_WAS_ATTACKED", 1);
	SetListenPattern(OBJECT_SELF, "GEN_I_AM_DEAD", 3);
	SetListenPattern(OBJECT_SELF, "GEN_CALL_TO_ARMS", 6);
	if ((GetHasSpell(48, OBJECT_SELF) || GetHasSpell(19, OBJECT_SELF))) {
		SetListenPattern(OBJECT_SELF, "GEN_SUPRESS_FORCE", 9);
	}
	SetListenPattern(OBJECT_SELF, "GEN_GRENADE_TOSSED", 12);
	SetListenPattern(OBJECT_SELF, "GEN_I_SEE_AN_ENEMY", 14);
	SetListenPattern(OBJECT_SELF, "GEN_COMBAT_ACTIVE", 15);
	GN_SetUpWayPoints();
	DR_SpawnCreatureTreasure(OBJECT_SELF);
}

void GN_SetDayNightPresence(int intParam1) {
}
