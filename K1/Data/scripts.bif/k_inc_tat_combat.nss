// Reconstructed Tatooine combat include. The original filename is unknown.
// Global names follow the matching declarations in the shipped includes.

struct tLastRound {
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
};

// Globals
int SW_PLOT_BOOLEAN_01 = 0;
int SW_PLOT_BOOLEAN_02 = 1;
int SW_PLOT_BOOLEAN_03 = 2;
int SW_PLOT_BOOLEAN_04 = 3;
int SW_PLOT_BOOLEAN_05 = 4;
int SW_PLOT_BOOLEAN_06 = 5;
int SW_PLOT_BOOLEAN_07 = 6;
int SW_PLOT_BOOLEAN_08 = 7;
int SW_PLOT_BOOLEAN_09 = 8;
int SW_PLOT_BOOLEAN_10 = 9;
int SW_PLOT_HAS_TALKED_TO = 10;
int SW_PLOT_COMPUTER_OPEN_DOORS = 11;
int SW_PLOT_COMPUTER_USE_GAS = 12;
int SW_PLOT_COMPUTER_DEACTIVATE_TURRETS = 13;
int SW_PLOT_COMPUTER_DEACTIVATE_DROIDS = 14;
int SW_PLOT_COMPUTER_MODIFY_DROID = 15;
int SW_PLOT_REPAIR_WEAPONS = 16;
int SW_PLOT_REPAIR_TARGETING_COMPUTER = 17;
int SW_PLOT_REPAIR_SHIELDS = 18;
int SW_PLOT_REPAIR_ACTIVATE_PATROL_ROUTE = 19;
int HOSTILE_RETREAT = 1100;
int SW_CONSTANT_DARK_HIT_HIGH = (-6);
int SW_CONSTANT_DARK_HIT_MEDIUM = (-5);
int SW_CONSTANT_DARK_HIT_LOW = (-4);
int SW_CONSTANT_LIGHT_HIT_LOW = (-2);
int SW_CONSTANT_LIGHT_HIT_MEDIUM = (-1);
int SW_CONSTANT_LIGHT_HIT_HIGH = 0;
int SW_BOSS_ATTACK_TYPE_GRENADE = 1;
int SW_BOSS_ATTACK_TYPE_FORCE_POWER = 2;
int SW_BOSS_ATTACK_TYPE_NPC = 3;
int SW_BOSS_ATTACK_TYPE_PC = 4;
int SW_BOSS_ATTACK_ANY = 5;
int SW_BOSS_ATTACK_DROID = 6;
int SW_NUMBER_COMBO_ROUTINE = 3;
int SW_NUMBER_COMBO_INDEX = 4;
int SW_NUMBER_LAST_COMBO = 5;
int SW_NUMBER_ROUND_COUNTER = 6;
int SW_NUMBER_COMBAT_ZONE = 7;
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
int SW_COMBO_INVALID = 30;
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
struct tLastRound tPR;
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
int SW_FLAG_STATE_AGITATED = 69;
int SW_FLAG_MALAK_AI_ON = 70;
int SW_FLAG_DYNAMIC_COMBAT_ZONE = 71;
int SW_FLAG_EVENT_ON_DIALOGUE_INTERRUPT = 72;
int GEN_TALENT_SUPRESS_FORCE = 1;
int GEN_TALENT_REMOVE_POISON = 2;
int GEN_TALENT_HEALING = 3;
int GEN_TALENT_BUFF = 4;
int NONE = 0;
int GARM = 1;
int YUKA = 2;
int ZORIIS = 3;
int GARM_TIME = 2600;
int YUKA_TIME = 2470;
int ZORIIS_TIME = 2350;
string RACE_DEFAULT = GetStringByStrRef(32289);

// Prototypes
void GN_PostString(string stringParam1, int intParam2, int intParam3, float floatParam4);
void GN_PlayWalkWaysAnimation();
int GN_GetWayPointDirection(int intParam1, int intParam2);
void GN_WalkWayPoints();
void WK_MyPrintString(string stringParam1);
int GN_CheckWalkWays(object objectParam1);
void GN_ActionDoPostDCRChecks();
int GN_CommonAI();
int GN_DoPostDCRChecks();
object GN_DetermineAttackTarget(object objectParam1);
int GN_RunJediSupportAIRoutine(object objectParam1);
int GN_RunGrenadeAIRoutine(object objectParam1);
talent GN_CheckDroidUtilityUsage(object objectParam1, talent talentParam2);
int GN_GetStandardNPCCombo(int intParam1);
int GN_GetStandardDroidCombo(int intParam1);
int GN_GetSeriesRangedFeat();
int GN_GetSeriesBreach();
int GN_GetSeriesDrainLife();
int GN_GetSeriesSaberThrow();
int GN_GetSeriesAfflict();
int GN_GetSeriesHold();
int GN_GetSeriesLightning();
int GN_GetSeriesMeleeFeat();
int GN_GetSeriesSpeed();
int GN_GetSeriesForceArmor();
int GN_GetSeriesJump();
int GN_GetSeriesForcePush();
int GN_GetSeriesChoke();
talent GN_GetNextTalentInCombo(int intParam1);
string GN_FetchComboString(int intParam1);
int GN_CheckSeriesDroidUtilities();
int GN_CheckSeriesBreach();
int GN_CheckSeriesDrainLife();
int GN_CheckSeriesSaberThrow();
int GN_CheckSeriesAfflict();
int GN_CheckSeriesHold();
int GN_CheckSeriesLightning();
int GN_CheckSeriesSpeed();
int GN_CheckSeriesArmor();
int GN_CheckSeriesJump();
int GN_CheckSeriesChoke();
int GN_CheckSeriesForcePush();
int GN_GetHasDamagingForcePower();
int GN_GetIsComboValid(int intParam1);
int GN_GetStandardJediCombo(int intParam1);
talent GN_GetComboMove(int intParam1);
object GN_CheckIfPoisoned();
int GN_RunDefaultAIRoutine(object objectParam1);
talent GN_CheckNonDroidForcePower(object objectParam1, talent talentParam2);
talent GN_CheckThrowLightSaberUsage(object objectParam1, talent talentParam2);
int GN_RunBossTargetedRoutine();
object GN_FindAOETarget();
int GN_RunBossAOEPowerRoutine();
talent GN_GetTargetedForcePower(int intParam1);
talent GN_GetAOEForcePower(int intParam1);
talent GN_GetGrenadeTalent(int intParam1);
talent GN_GetBossCombatMove(int intParam1, int intParam2);
int GN_CheckEnemyGroupingOnTarget(object objectParam1, float floatParam2);
int GN_CheckFriendlyFireOnTarget(object objectParam1, float floatParam2);
object GN_FindGrenadeTarget();
int GN_RunBossGrenadeAI();
int GN_GetWeaponType(object objectParam1);
int GN_EquipAppropriateWeapon();
object GN_GetActivePartyMember(int intParam1);
int GN_TalentMasterRoutine(int intParam1, object objectParam2);
object GN_CheckIfInjured();
int GN_RunBossAIRoutine(object objectParam1);
int GN_RunMalakAIRoutine();
int GN_ActivateResistances();
void GN_SetSpawnInCondition(int intParam1, int intParam2);
string GN_ITS(int intParam1);
int GN_ActivateForceField();
int GN_GetSpawnInCondition(int intParam1);
string GN_ReturnAIStyle(object objectParam1);
void GN_SetLastRoundData();
string GN_ReturnDebugName(object objectParam1);
void GN_MyPrintString(string stringParam1);
void GN_DetermineCombatRound(object oIntruder = OBJECT_INVALID);

void GN_PostString(string stringParam1, int intParam2, int intParam3, float floatParam4) {
}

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

void WK_MyPrintString(string stringParam1) {
	if ((!ShipBuild())) {
		PrintString(stringParam1);
	}
}

int GN_CheckWalkWays(object objectParam1) {
	string string1 = (("WP_" + GetTag(objectParam1)) + "_01");
	string string3 = ("POST_" + GetTag(objectParam1));
	int nLocal = GetLocalNumber(objectParam1, WALKWAYS_SERIES_NUMBER);
	string string5;
	if ((nLocal < 10)) {
		string5 = ("0" + IntToString(nLocal));
	}
	else {
		string5 = IntToString(nLocal);
	}
	string string8 = (("WP_" + string5) + "_01");
	object oWP = GetWaypointByTag(string1);
	object object3 = GetWaypointByTag(string8);
	object object5 = GetWaypointByTag(string3);
	WK_MyPrintString(("Walk Initiate for " + GetTag(objectParam1)));
	WK_MyPrintString(("TAG WAY FOUND = " + IntToString(GetIsObjectValid(oWP))));
	WK_MyPrintString(("WAY POINT NAME = " + GetTag(oWP)));
	WK_MyPrintString(("SERIES INT = " + IntToString(nLocal)));
	WK_MyPrintString(("SERIES WAY FOUND = " + IntToString(GetIsObjectValid(object3))));
	WK_MyPrintString(("SERIES Series Tag = " + string8));
	WK_MyPrintString("");
	if (((GetIsObjectValid(oWP) || GetIsObjectValid(object3)) || GetIsObjectValid(object5))) {
		return 1;
	}
	return 0;
}

void GN_ActionDoPostDCRChecks() {
	int int1 = GN_DoPostDCRChecks();
}

int GN_CommonAI() {
	GN_MyPrintString("GENERIC DEBUG *************** Start Commoner AI");
	object oNearest = GetNearestCreature(3, 1, OBJECT_SELF, 1, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF);
	object object3;
	int int1 = 1;
	int int2 = 1;
	object object4 = GetNearestCreature(3, 2, OBJECT_SELF, 1, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF);
	while ((GetIsObjectValid(object4) && (int1 == 1))) {
		if ((((GetStandardFaction(object4) == 1) || (GetStandardFaction(object4) == 3)) || (GetStandardFaction(object4) == 6))) {
			if ((GetDistanceBetween(OBJECT_SELF, object4) <= 20.0)) {
				object3 = object4;
				int1 = 0;
			}
		}
		else {
			(int2++);
			object4 = GetNearestCreature(3, 2, OBJECT_SELF, int2, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF);
		}
	}
	if (GetIsObjectValid(oNearest)) {
		GN_MyPrintString("GENERIC DEBUG *************** Clear 2710");
		ClearAllActions();
		ActionMoveAwayFromObject(oNearest, 1, 20.0);
		DelayCommand(0.2, ActionDoCommand(GN_ActionDoPostDCRChecks()));
		return 1;
	}
	else {
		if (GetIsObjectValid(object3)) {
			GN_MyPrintString(("GENERIC DEBUG *************** Object Flee = " + GN_ReturnDebugName(object3)));
			GN_MyPrintString("GENERIC DEBUG *************** Clear 2720");
			ClearAllActions();
			ActionMoveAwayFromObject(object3, 1, 20.0);
			DelayCommand(0.2, ActionDoCommand(GN_ActionDoPostDCRChecks()));
			return 1;
		}
	}
	return 0;
}

int GN_DoPostDCRChecks() {
	GN_MyPrintString(("GENERIC DEBUG *************** Post DCR Checks for " + GN_ReturnDebugName(OBJECT_SELF)));
	if ((GN_GetSpawnInCondition(SW_FLAG_COMMONER_BEHAVIOR) && (!GN_GetSpawnInCondition(SW_FLAG_SPECTATOR_STATE)))) {
		if (GN_CommonAI()) {
			return 1;
		}
	}
	else {
		if (GN_GetSpawnInCondition(SW_FLAG_SPECTATOR_STATE)) {
			GN_MyPrintString("GENERIC DEBUG *************** Clear 1000");
			ClearAllActions();
			return 1;
		}
	}
	if (((!IsObjectPartyMember(OBJECT_SELF)) && (GN_CheckWalkWays(OBJECT_SELF) == 1))) {
		GN_MyPrintString("GENERIC DEBUG *************** Clear 1100");
		ClearAllActions();
		DelayCommand(1.0, GN_WalkWayPoints());
		return 1;
	}
	else {
		if ((((GetPartyMemberByIndex(0) != OBJECT_SELF) && (!GetIsObjectValid(GetNearestCreature(3, 1, OBJECT_SELF, 1, 7, 7, 0xFFFFFFFF, 0xFFFFFFFF)))) && IsObjectPartyMember(OBJECT_SELF))) {
			if ((!GetSoloMode())) {
				GN_PostString("NO TARGET: FOLLOW LEADER", 10, 10, 4.0);
				CancelCombat(OBJECT_SELF);
				GN_MyPrintString("GENERIC DEBUG *************** Clear 1200");
				ClearAllActions();
				ActionFollowLeader();
			}
			return 1;
		}
	}
	return 0;
}

object GN_DetermineAttackTarget(object objectParam1) {
	GN_MyPrintString("GENERIC DEBUG *************** Starting: Determine Attack Target");
	int nStyle = GetPartyAIStyle();
	int nNPCStyle = GetNPCAIStyle(OBJECT_SELF);
	object object1;
	object oLastTarget = GetLastHostileTarget(OBJECT_SELF);
	GN_MyPrintString(((("GENERIC DEBUG *************** Intruder = " + IntToString(GetIsObjectValid(objectParam1))) + " Last Target = ") + IntToString(GetIsObjectValid(oLastTarget))));
	if (((GetIsObjectValid(objectParam1) && (!GetIsDead(objectParam1))) && (!GetIsDebilitated(objectParam1)))) {
		GN_MyPrintString(("GENERIC DEBUG *************** Intruder Target Returned = " + ObjectToString(objectParam1)));
		return objectParam1;
	}
	else {
		if (((GetIsObjectValid(oLastTarget) && (!GetIsDead(oLastTarget))) && (!GetIsDebilitated(oLastTarget)))) {
			GN_MyPrintString(("GENERIC DEBUG *************** Last Target Returned = " + ObjectToString(objectParam1)));
			return oLastTarget;
		}
		else {
			if ((nStyle == 0)) {
				int int13 = 1;
				GN_MyPrintString("GENERIC DEBUG *************** Getting nearest target - 249");
				object oNearest = GetNearestCreature(3, 1, OBJECT_SELF, int13, 7, 7, 0xFFFFFFFF, 0xFFFFFFFF);
				object1 = oNearest;
				while (((!GetIsDebilitated(object1)) && GetIsObjectValid(object1))) {
					(int13++);
					object1 = GetNearestCreature(3, 1, OBJECT_SELF, int13, 7, 7, 0xFFFFFFFF, 0xFFFFFFFF);
				}
				if (((!GetIsObjectValid(object1)) && GetIsObjectValid(oNearest))) {
					object1 = oNearest;
				}
			}
			else {
				if ((nStyle == 1)) {
					int int18 = 0;
					object oLastActor;
					while (((!GetIsObjectValid(oLastActor)) && (int18 < 3))) {
						oLastActor = GetLastHostileActor(GetPartyMemberByIndex(int18));
						(int18++);
					}
					if (GetIsObjectValid(oLastActor)) {
						GN_MyPrintString("GENERIC DEBUG *************** Getting nearest target - 262");
						object1 = GetNearestCreature(3, 1, OBJECT_SELF, 1, 7, 7, 0xFFFFFFFF, 0xFFFFFFFF);
					}
					else {
						oLastActor = GetLastHostileTarget(GetPartyMemberByIndex(0));
						if (GetIsObjectValid(oLastActor)) {
							GN_MyPrintString("GENERIC DEBUG *************** Getting nearest target - 269");
							object1 = GetNearestCreature(3, 1, OBJECT_SELF, 1, 7, 7, 0xFFFFFFFF, 0xFFFFFFFF);
						}
					}
				}
				else {
					if ((nStyle != 2)) {
						GN_MyPrintString("GENERIC DEBUG *************** Getting nearest target - 275");
						object1 = GetNearestCreature(3, 1, OBJECT_SELF, 1, 7, 7, 0xFFFFFFFF, 0xFFFFFFFF);
					}
					else {
						GN_MyPrintString("GENERIC DEBUG *************** Getting nearest target - 279");
						object1 = GetNearestCreature(3, 1, OBJECT_SELF, 1, 7, 7, 0xFFFFFFFF, 0xFFFFFFFF);
					}
				}
			}
		}
	}
	if (GetIsObjectValid(object1)) {
		GN_MyPrintString(("GENERIC DEBUG *************** Attack Target From Determine Attack Target = " + GN_ReturnDebugName(object1)));
		return object1;
	}
	GN_MyPrintString("GENERIC DEBUG *************** No Attack Targets Found");
	return OBJECT_INVALID;
}

int GN_RunJediSupportAIRoutine(object objectParam1) {
	object object1 = GN_CheckIfPoisoned();
	talent talent1;
	object object3;
	if ((GetRacialType(OBJECT_SELF) == 5)) {
		return GN_RunDefaultAIRoutine(OBJECT_INVALID);
	}
	if (GN_TalentMasterRoutine(GEN_TALENT_BUFF, OBJECT_SELF)) {
		return 1;
	}
	if (GetIsObjectValid(object1)) {
		if (GN_TalentMasterRoutine(GEN_TALENT_REMOVE_POISON, object1)) {
			return 1;
		}
	}
	object object4 = GN_CheckIfInjured();
	if (GetIsObjectValid(object4)) {
		if (GN_TalentMasterRoutine(GEN_TALENT_HEALING, object4)) {
			return 1;
		}
	}
	object3 = GN_FindAOETarget();
	GN_MyPrintString(("GENERIC DEBUG *************** Jedi Support AI: AOE Target = " + GN_ITS(GetIsObjectValid(object3))));
	if (GetIsObjectValid(object3)) {
		if ((GetRacialType(object3) == 5)) {
			talent1 = GN_GetBossCombatMove(SW_BOSS_ATTACK_TYPE_FORCE_POWER, 1);
		}
		else {
			talent1 = GN_GetBossCombatMove(SW_BOSS_ATTACK_TYPE_FORCE_POWER, 0);
		}
	}
	else {
		GN_MyPrintString("GENERIC DEBUG *************** Jedi Support AI: Inside the Party AI Section");
		object3 = GN_DetermineAttackTarget(OBJECT_INVALID);
		GN_MyPrintString(("GENERIC DEBUG *************** Boss AI: Initial oFind Search = " + GN_ReturnDebugName(object3)));
		if (GetIsObjectValid(object3)) {
			GN_MyPrintString(("GENERIC DEBUG *************** Jedi Support AI: Valid oTarget Set As = " + GN_ReturnDebugName(object3)));
			if ((GetRacialType(object3) == 5)) {
				talent1 = GN_GetBossCombatMove(SW_BOSS_ATTACK_TYPE_NPC, 1);
			}
			else {
				talent1 = GN_GetBossCombatMove(SW_BOSS_ATTACK_TYPE_NPC, 0);
			}
		}
	}
	talent1 = GN_CheckThrowLightSaberUsage(object3, talent1);
	talent1 = GN_CheckNonDroidForcePower(object3, talent1);
	if ((GetIsObjectValid(object3) && GetIsTalentValid(talent1))) {
		GN_MyPrintString("GENERIC DEBUG *************** Clear 1450");
		ClearAllActions();
		ActionUseTalentOnObject(talent1, object3);
		return 1;
	}
	GN_MyPrintString("GENERIC DEBUG *************** Jedi Support AI: Fall Through");
	return GN_RunDefaultAIRoutine(OBJECT_INVALID);
}

int GN_RunGrenadeAIRoutine(object objectParam1) {
	if ((IsObjectPartyMember(OBJECT_SELF) || (d100(1) > 50))) {
		int int3 = 0;
		talent talent1;
		object object1 = GN_FindGrenadeTarget();
		if ((GetRacialType(object1) == 5)) {
			int3 = 1;
		}
		talent1 = GN_GetGrenadeTalent(int3);
		if (((GetIsObjectValid(object1) && GetIsTalentValid(talent1)) && GetCreatureHasTalent(talent1, OBJECT_SELF))) {
			GN_MyPrintString("GENERIC DEBUG *************** Clear 1400");
			ClearAllActions();
			ActionUseTalentOnObject(talent1, object1);
			return 1;
		}
		GN_MyPrintString("GENERIC DEBUG *************** Grenade AI Failure");
		return GN_RunDefaultAIRoutine(objectParam1);
	}
	return 0;
}

talent GN_CheckDroidUtilityUsage(object objectParam1, talent talentParam2) {
	int int1;
	GN_MyPrintString("GENERIC DEBUG *************** Starting Droid Talent Double Check");
	if ((GetTypeFromTalent(talentParam2) == 0)) {
		GN_MyPrintString("GENERIC DEBUG *************** Droid Talent is a Spell");
		if (((GetIdFromTalent(talentParam2) == 116) || (GetIdFromTalent(talentParam2) == 117))) {
			if ((GetRacialType(objectParam1) == 6)) {
				return talentParam2;
			}
			else {
				int1 = 1;
			}
		}
		if (((GetIdFromTalent(talentParam2) == 118) || (GetIdFromTalent(talentParam2) == 119))) {
			if (((((((((((((((GetHasSpellEffect(99, objectParam1) || GetHasSpellEffect(100, objectParam1)) || GetHasSpellEffect(101, objectParam1)) || GetHasSpellEffect(102, objectParam1)) || GetHasSpellEffect(103, objectParam1)) || GetHasSpellEffect(104, objectParam1)) || GetHasSpellEffect(105, objectParam1)) || GetHasSpellEffect(106, objectParam1)) || GetHasSpellEffect(107, objectParam1)) || GetHasSpellEffect(110, objectParam1)) || GetHasSpellEffect(111, objectParam1)) || GetHasSpellEffect(112, objectParam1)) || GetHasSpellEffect(113, objectParam1)) || GetHasSpellEffect(114, objectParam1)) || GetHasSpellEffect(115, objectParam1))) {
				return talentParam2;
			}
			else {
				int1 = 1;
			}
		}
	}
	if ((int1 == 1)) {
		talent talBest = GetCreatureTalentBest(4481, 20, OBJECT_SELF, 0, 0xFFFFFFFF, 0xFFFFFFFF);
		if ((GetIsTalentValid(talentParam2) && GetCreatureHasTalent(talentParam2, OBJECT_SELF))) {
			return talBest;
		}
		else {
			talent talent3;
			return talent3;
		}
	}
	return talentParam2;
}

int GN_GetStandardNPCCombo(int intParam1) {
	int int1;
	int nRandom = d4(1);
	if ((GN_GetWeaponType(OBJECT_SELF) != 0)) {
		while ((int1 == 0)) {
			if ((GN_GetWeaponType(OBJECT_SELF) == 1)) {
				if ((nRandom == 1)) {
					nRandom = SW_COMBO_MELEE_AGGRESSIVE;
				}
				else {
					if ((nRandom == 2)) {
						nRandom = SW_COMBO_MELEE_CAUTIOUS;
					}
					else {
						if ((nRandom == 3)) {
							nRandom = SW_COMBO_MELEE_DISCIPLINED;
						}
						else {
							if ((nRandom == 4)) {
								nRandom = SW_COMBO_MELEE_FEROCIOUS;
							}
						}
					}
				}
			}
			else {
				if ((GN_GetWeaponType(OBJECT_SELF) == 2)) {
					if ((nRandom == 1)) {
						nRandom = SW_COMBO_RANGED_AGGRESSIVE;
					}
					else {
						if ((nRandom == 2)) {
							nRandom = SW_COMBO_RANGED_CAUTIOUS;
						}
						else {
							if ((nRandom == 3)) {
								nRandom = SW_COMBO_RANGED_DISCIPLINED;
							}
							else {
								if ((nRandom == 4)) {
									nRandom = SW_COMBO_RANGED_FEROCIOUS;
								}
							}
						}
					}
				}
			}
			int1 = GN_GetIsComboValid(nRandom);
			if ((int1 == 0)) {
				nRandom = d6(1);
			}
		}
	}
	else {
		nRandom = 2;
	}
	return nRandom;
}

int GN_GetStandardDroidCombo(int intParam1) {
	int int1 = 0;
	int nRandom = d6(1);
	while ((int1 == 0)) {
		if ((nRandom == 1)) {
			nRandom = SW_COMBO_RANGED_AGGRESSIVE;
		}
		else {
			if ((nRandom == 2)) {
				nRandom = SW_COMBO_RANGED_CAUTIOUS;
			}
			else {
				if ((nRandom == 3)) {
					nRandom = SW_COMBO_RANGED_DISCIPLINED;
				}
				else {
					if ((nRandom == 4)) {
						nRandom = SW_COMBO_RANGED_FEROCIOUS;
					}
					else {
						if (((nRandom == 5) || (nRandom == 6))) {
							if (((IsObjectPartyMember(OBJECT_SELF) && (GetNPCAIStyle(OBJECT_SELF) == 5)) || (!IsObjectPartyMember(OBJECT_SELF)))) {
								if ((nRandom == 5)) {
									nRandom = SW_COMBO_DROID_UTILITIES;
								}
								else {
									if ((nRandom == 6)) {
										nRandom = SW_COMBO_DROID_UTILITIES_2;
									}
								}
							}
							else {
								nRandom = SW_COMBO_INVALID;
							}
						}
					}
				}
			}
		}
		int1 = GN_GetIsComboValid(nRandom);
		if ((int1 == 0)) {
			nRandom = d6(1);
		}
	}
	return nRandom;
}

int GN_GetSeriesRangedFeat() {
	talent talBest = GetCreatureTalentBest(4481, 20, OBJECT_SELF, 0, 0xFFFFFFFF, 0xFFFFFFFF);
	if ((GetIsTalentValid(talBest) && GetCreatureHasTalent(talBest, OBJECT_SELF))) {
		int nTalent = GetIdFromTalent(talBest);
		return nTalent;
	}
	return (-1);
}

int GN_GetSeriesBreach() {
	if (GetHasSpell(19, OBJECT_SELF)) {
		return 19;
	}
	else {
		if (GetHasSpell(48, OBJECT_SELF)) {
			return 48;
		}
	}
	return (-1);
}

int GN_GetSeriesDrainLife() {
	if (GetHasSpell(11, OBJECT_SELF)) {
		return 11;
	}
	else {
		if (GetHasSpell(15, OBJECT_SELF)) {
			return 15;
		}
	}
	return (-1);
}

int GN_GetSeriesSaberThrow() {
	if (GetHasSpell(4, OBJECT_SELF)) {
		return 4;
	}
	else {
		if (GetHasSpell(49, OBJECT_SELF)) {
			return 49;
		}
	}
	return (-1);
}

int GN_GetSeriesAfflict() {
	if (GetHasSpell(38, OBJECT_SELF)) {
		return 38;
	}
	else {
		if (GetHasSpell(7, OBJECT_SELF)) {
			return 7;
		}
		else {
			if (GetHasSpell(45, OBJECT_SELF)) {
				return 45;
			}
		}
	}
	return (-1);
}

int GN_GetSeriesHold() {
	if (GetHasSpell(44, OBJECT_SELF)) {
		return 44;
	}
	else {
		if (GetHasSpell(29, OBJECT_SELF)) {
			return 29;
		}
		else {
			if (GetHasSpell(46, OBJECT_SELF)) {
				return 46;
			}
		}
	}
	return (-1);
}

int GN_GetSeriesLightning() {
	if (GetHasSpell(25, OBJECT_SELF)) {
		return 25;
	}
	else {
		if (GetHasSpell(35, OBJECT_SELF)) {
			return 35;
		}
		else {
			if (GetHasSpell(43, OBJECT_SELF)) {
				return 43;
			}
		}
	}
	return (-1);
}

int GN_GetSeriesMeleeFeat() {
	talent talBest = GetCreatureTalentBest(4356, 20, OBJECT_SELF, 0, 0xFFFFFFFF, 0xFFFFFFFF);
	if ((GetIsTalentValid(talBest) && GetCreatureHasTalent(talBest, OBJECT_SELF))) {
		int nTalent = GetIdFromTalent(talBest);
		return nTalent;
	}
	return (-1);
}

int GN_GetSeriesSpeed() {
	if (GetHasSpell(37, OBJECT_SELF)) {
		return 37;
	}
	else {
		if (GetHasSpell(34, OBJECT_SELF)) {
			return 34;
		}
		else {
			if (GetHasSpell(8, OBJECT_SELF)) {
				return 8;
			}
		}
	}
	return (-1);
}

int GN_GetSeriesForceArmor() {
	if (GetHasSpell(17, OBJECT_SELF)) {
		return 17;
	}
	else {
		if (GetHasSpell(24, OBJECT_SELF)) {
			return 24;
		}
		else {
			if (GetHasSpell(18, OBJECT_SELF)) {
				return 18;
			}
		}
	}
	return (-1);
}

int GN_GetSeriesJump() {
	if (GetHasSpell(3, OBJECT_SELF)) {
		return 3;
	}
	else {
		if (GetHasSpell(21, OBJECT_SELF)) {
			return 21;
		}
	}
	return (-1);
}

int GN_GetSeriesForcePush() {
	if (GetHasSpell(26, OBJECT_SELF)) {
		return 26;
	}
	else {
		if (GetHasSpell(27, OBJECT_SELF)) {
			return 27;
		}
		else {
			if (GetHasSpell(23, OBJECT_SELF)) {
				return 23;
			}
		}
	}
	return (-1);
}

int GN_GetSeriesChoke() {
	if (GetHasSpell(32, OBJECT_SELF)) {
		return 32;
	}
	else {
		if (GetHasSpell(9, OBJECT_SELF)) {
			return 9;
		}
		else {
			if (GetHasSpell(50, OBJECT_SELF)) {
				return 50;
			}
		}
	}
	return (-1);
}

talent GN_GetNextTalentInCombo(int intParam1) {
	SetLocalBoolean(OBJECT_SELF, SW_FLAG_TARGET_FRIEND, 0);
	int nLocal = GetLocalNumber(OBJECT_SELF, SW_NUMBER_COMBO_INDEX);
	talent talFeat;
	talent talent2;
	int nTalent = (-1);
	int int4 = 0;
	int int5 = 0;
	if ((intParam1 == SW_COMBO_SITH_ATTACK)) {
		if ((nLocal == 1)) {
			nTalent = GN_GetSeriesChoke();
		}
		else {
			if ((nLocal == 2)) {
				nTalent = GN_GetSeriesForcePush();
			}
			else {
				nTalent = GN_GetSeriesJump();
			}
		}
	}
	else {
		if ((intParam1 == SW_COMBO_BUFF_ATTACK)) {
			if ((nLocal == 1)) {
				nTalent = GN_GetSeriesForceArmor();
				int5 = 1;
			}
			else {
				if ((nLocal == 2)) {
					nTalent = GN_GetSeriesSpeed();
					int5 = 1;
				}
				else {
					nTalent = GN_GetSeriesMeleeFeat();
					int4 = 1;
				}
			}
		}
		else {
			if ((intParam1 == SW_COMBO_SITH_CONFOUND)) {
				if ((nLocal == 1)) {
					nTalent = GN_GetSeriesLightning();
				}
				else {
					if ((nLocal == 2)) {
						nTalent = GN_GetSeriesMeleeFeat();
						int4 = 1;
					}
					else {
						nTalent = GN_GetSeriesMeleeFeat();
						int4 = 1;
					}
				}
			}
			else {
				if ((intParam1 == SW_COMBO_JEDI_SMITE)) {
					if ((nLocal == 1)) {
						nTalent = GN_GetSeriesHold();
					}
					else {
						if ((nLocal == 2)) {
							nTalent = GN_GetSeriesMeleeFeat();
							int4 = 1;
						}
						else {
							nTalent = GN_GetSeriesMeleeFeat();
							int4 = 1;
						}
					}
				}
				else {
					if ((intParam1 == SW_COMBO_SITH_TAUNT)) {
						if ((nLocal == 1)) {
							nTalent = GN_GetSeriesChoke();
						}
						else {
							if ((nLocal == 2)) {
								nTalent = GN_GetSeriesAfflict();
							}
							else {
								nTalent = GN_GetSeriesMeleeFeat();
								int4 = 1;
							}
						}
					}
					else {
						if ((intParam1 == SW_COMBO_SITH_BLADE)) {
							if ((nLocal == 1)) {
								nTalent = GN_GetSeriesAfflict();
							}
							else {
								if ((nLocal == 2)) {
									nTalent = GN_GetSeriesForcePush();
								}
								else {
									nTalent = GN_GetSeriesSaberThrow();
								}
							}
						}
						else {
							if ((intParam1 == SW_COMBO_SITH_CRUSH)) {
								if ((nLocal == 1)) {
									nTalent = GN_GetSeriesLightning();
								}
								else {
									if ((nLocal == 2)) {
										nTalent = GN_GetSeriesForcePush();
									}
									else {
										nTalent = GN_GetSeriesJump();
									}
								}
							}
							else {
								if ((intParam1 == SW_COMBO_JEDI_CRUSH)) {
									if ((nLocal == 1)) {
										nTalent = GN_GetSeriesHold();
									}
									else {
										if ((nLocal == 2)) {
											nTalent = GN_GetSeriesForcePush();
										}
										else {
											nTalent = GN_GetSeriesJump();
										}
									}
								}
								else {
									if ((intParam1 == SW_COMBO_SITH_BRUTALIZE)) {
										if ((nLocal == 1)) {
											nTalent = GN_GetSeriesChoke();
										}
										else {
											if ((nLocal == 2)) {
												nTalent = GN_GetSeriesDrainLife();
											}
											else {
												nTalent = GN_GetSeriesForcePush();
											}
										}
									}
									else {
										if ((intParam1 == SW_COMBO_SITH_DRAIN)) {
											if ((nLocal == 1)) {
												nTalent = GN_GetSeriesMeleeFeat();
												int4 = 1;
											}
											else {
												if ((nLocal == 2)) {
													nTalent = GN_GetSeriesDrainLife();
												}
												else {
													nTalent = GN_GetSeriesMeleeFeat();
													int4 = 1;
												}
											}
										}
										else {
											if ((intParam1 == SW_COMBO_SITH_ESCAPE)) {
												if ((nLocal == 1)) {
													nTalent = GN_GetSeriesDrainLife();
												}
												else {
													if ((nLocal == 2)) {
														nTalent = GN_GetSeriesForcePush();
													}
													else {
														nTalent = GN_GetSeriesSaberThrow();
													}
												}
											}
											else {
												if ((intParam1 == SW_COMBO_JEDI_BLITZ)) {
													if ((nLocal == 1)) {
														nTalent = GN_GetSeriesMeleeFeat();
														int4 = 1;
													}
													else {
														if ((nLocal == 2)) {
															nTalent = GN_GetSeriesMeleeFeat();
															int4 = 1;
														}
														else {
															nTalent = GN_GetSeriesForcePush();
														}
													}
												}
												else {
													if ((intParam1 == SW_COMBO_SITH_SPIKE)) {
														if ((nLocal == 1)) {
															nTalent = GN_GetSeriesAfflict();
														}
														else {
															if ((nLocal == 2)) {
																nTalent = GN_GetSeriesMeleeFeat();
																int4 = 1;
															}
															else {
																nTalent = GN_GetSeriesForcePush();
															}
														}
													}
													else {
														if ((intParam1 == SW_COMBO_SITH_SCYTHE)) {
															if ((nLocal == 1)) {
																nTalent = GN_GetSeriesDrainLife();
															}
															else {
																if ((nLocal == 2)) {
																	nTalent = GN_GetSeriesBreach();
																}
																else {
																	nTalent = GN_GetSeriesMeleeFeat();
																	int4 = 1;
																}
															}
														}
														else {
															if ((intParam1 == SW_COMBO_MELEE_FEROCIOUS)) {
																nTalent = GN_GetSeriesMeleeFeat();
																int4 = 1;
															}
															else {
																if ((intParam1 == SW_COMBO_MELEE_AGGRESSIVE)) {
																	if (((nLocal == 1) || (nLocal == 2))) {
																		nTalent = GN_GetSeriesMeleeFeat();
																		int4 = 1;
																	}
																}
																else {
																	if ((intParam1 == SW_COMBO_MELEE_DISCIPLINED)) {
																		if (((nLocal == 1) || (nLocal == 2))) {
																			nTalent = GN_GetSeriesMeleeFeat();
																			int4 = 1;
																		}
																	}
																	else {
																		if (((intParam1 == SW_COMBO_MELEE_CAUTIOUS) || (intParam1 == SW_COMBO_RANGED_CAUTIOUS))) {
																			GN_MyPrintString("GENERIC DEBUG *************** Melee/Ranged Breather");
																		}
																		else {
																			if ((intParam1 == SW_COMBO_RANGED_FEROCIOUS)) {
																				nTalent = GN_GetSeriesRangedFeat();
																				int4 = 1;
																			}
																			else {
																				if ((intParam1 == SW_COMBO_RANGED_AGGRESSIVE)) {
																					if (((nLocal == 1) || (nLocal == 2))) {
																						nTalent = GN_GetSeriesRangedFeat();
																						int4 = 1;
																					}
																				}
																				else {
																					if ((intParam1 == SW_COMBO_RANGED_DISCIPLINED)) {
																						if (((nLocal == 1) || (nLocal == 2))) {
																							nTalent = GN_GetSeriesRangedFeat();
																							int4 = 1;
																						}
																					}
																					else {
																						if ((intParam1 == SW_COMBO_BUFF_PARTY)) {
																							talFeat = GetCreatureTalentRandom(63743, OBJECT_SELF, 0);
																						}
																						else {
																							if ((intParam1 == SW_COMBO_BUFF_DEBILITATE)) {
																								if ((nLocal == 1)) {
																									talFeat = GetCreatureTalentRandom(63743, OBJECT_SELF, 0);
																								}
																								else {
																									talFeat = GetCreatureTalentRandom(62207, OBJECT_SELF, 0);
																								}
																							}
																							else {
																								if ((intParam1 == SW_COMBO_BUFF_DAMAGE)) {
																									if ((nLocal == 1)) {
																										talFeat = GetCreatureTalentRandom(63743, OBJECT_SELF, 0);
																									}
																									else {
																										talFeat = GetCreatureTalentRandom(61951, OBJECT_SELF, 0);
																									}
																								}
																								else {
																									if ((intParam1 == SW_COMBO_BUFF_DEBILITATE_DESTROY)) {
																										if ((nLocal == 1)) {
																											talFeat = GetCreatureTalentRandom(63743, OBJECT_SELF, 0);
																										}
																										if ((nLocal == 2)) {
																											talFeat = GetCreatureTalentRandom(62207, OBJECT_SELF, 0);
																										}
																										if ((nLocal == 3)) {
																											talFeat = GetCreatureTalentRandom(4353, OBJECT_SELF, 0);
																										}
																									}
																									else {
																										if ((intParam1 == SW_COMBO_SUPRESS_DEBILITATE_DESTROY)) {
																											if ((nLocal == 1)) {
																												talFeat = GetCreatureTalentRandom(61951, OBJECT_SELF, 0);
																											}
																											if ((nLocal == 2)) {
																												talFeat = GetCreatureTalentRandom(62207, OBJECT_SELF, 0);
																											}
																											if ((nLocal == 3)) {
																												talFeat = GetCreatureTalentRandom(4353, OBJECT_SELF, 0);
																											}
																										}
																										else {
																											if ((intParam1 == SW_COMBO_DROID_UTILITIES)) {
																												if ((nLocal == 1)) {
																													nTalent = GN_GetSeriesRangedFeat();
																													int4 = 1;
																												}
																												if ((nLocal == 2)) {
																													nTalent = GN_GetSeriesRangedFeat();
																													int4 = 1;
																												}
																												if ((nLocal == 3)) {
																													talFeat = GetCreatureTalentRandom(32768, OBJECT_SELF, 0);
																												}
																											}
																											else {
																												if ((intParam1 == SW_COMBO_DROID_UTILITIES_2)) {
																													if ((nLocal == 1)) {
																														talFeat = GetCreatureTalentRandom(32768, OBJECT_SELF, 0);
																													}
																													if ((nLocal == 2)) {
																														nTalent = GN_GetSeriesRangedFeat();
																														int4 = 1;
																													}
																													if ((nLocal == 3)) {
																														talFeat = GetCreatureTalentRandom(32768, OBJECT_SELF, 0);
																													}
																												}
																											}
																										}
																									}
																								}
																							}
																						}
																					}
																				}
																			}
																		}
																	}
																}
															}
														}
													}
												}
											}
										}
									}
								}
							}
						}
					}
				}
			}
		}
	}
	(nLocal++);
	SetLocalNumber(OBJECT_SELF, SW_NUMBER_COMBO_INDEX, nLocal);
	if (((!GetIsTalentValid(talFeat)) || (!GetCreatureHasTalent(talFeat, OBJECT_SELF)))) {
		if (((nTalent != (-1)) && (int4 == 0))) {
			talFeat = TalentSpell(nTalent);
		}
		else {
			if (((nTalent != (-1)) && (int4 == 1))) {
				talFeat = TalentFeat(nTalent);
			}
		}
	}
	else {
		nTalent = GetIdFromTalent(talFeat);
	}
	if ((GetIsTalentValid(talFeat) && GetCreatureHasTalent(talFeat, OBJECT_SELF))) {
		return talFeat;
	}
	return talent2;
}

string GN_FetchComboString(int intParam1) {
	if ((intParam1 == SW_COMBO_RANGED_FEROCIOUS)) {
		return "SW_COMBO_RANGED_FEROCIOUS";
	}
	else {
		if ((intParam1 == SW_COMBO_RANGED_AGGRESSIVE)) {
			return "SW_COMBO_RANGED_AGGRESSIVE";
		}
		else {
			if ((intParam1 == SW_COMBO_RANGED_DISCIPLINED)) {
				return "SW_COMBO_RANGED_DISCIPLINED";
			}
			else {
				if ((intParam1 == SW_COMBO_RANGED_CAUTIOUS)) {
					return "SW_COMBO_RANGED_CAUTIOUS";
				}
				else {
					if ((intParam1 == SW_COMBO_MELEE_FEROCIOUS)) {
						return "SW_COMBO_MELEE_FEROCIOUS";
					}
					else {
						if ((intParam1 == SW_COMBO_MELEE_AGGRESSIVE)) {
							return "SW_COMBO_MELEE_AGGRESSIVE";
						}
						else {
							if ((intParam1 == SW_COMBO_MELEE_DISCIPLINED)) {
								return "SW_COMBO_MELEE_DISCIPLINED";
							}
							else {
								if ((intParam1 == SW_COMBO_MELEE_CAUTIOUS)) {
									return "SW_COMBO_MELEE_CAUTIOUS";
								}
								else {
									if ((intParam1 == SW_COMBO_BUFF_PARTY)) {
										return "SW_COMBO_BUFF_PARTY";
									}
									else {
										if ((intParam1 == SW_COMBO_BUFF_DEBILITATE)) {
											return "SW_COMBO_BUFF_DEBILITATE";
										}
										else {
											if ((intParam1 == SW_COMBO_BUFF_DAMAGE)) {
												return "SW_COMBO_BUFF_DAMAGE";
											}
											else {
												if ((intParam1 == SW_COMBO_BUFF_DEBILITATE_DESTROY)) {
													return "SW_COMBO_BUFF_DEBILITATE_DESTROY";
												}
												else {
													if ((intParam1 == SW_COMBO_SUPRESS_DEBILITATE_DESTROY)) {
														return "SW_COMBO_SUPRESS_DEBILITATE_DESTROY";
													}
													else {
														if ((intParam1 == SW_COMBO_SITH_ATTACK)) {
															return "SW_COMBO_SITH_ATTACK";
														}
														else {
															if ((intParam1 == SW_COMBO_BUFF_ATTACK)) {
																return "SW_COMBO_BUFF_ATTACK";
															}
															else {
																if ((intParam1 == SW_COMBO_SITH_CONFOUND)) {
																	return "SW_COMBO_SITH_CONFOUND";
																}
																else {
																	if ((intParam1 == SW_COMBO_JEDI_SMITE)) {
																		return "SW_COMBO_JEDI_SMITE";
																	}
																	else {
																		if ((intParam1 == SW_COMBO_SITH_TAUNT)) {
																			return "SW_COMBO_SITH_TAUNT";
																		}
																		else {
																			if ((intParam1 == SW_COMBO_SITH_BLADE)) {
																				return "SW_COMBO_SITH_BLADE";
																			}
																			else {
																				if ((intParam1 == SW_COMBO_SITH_CRUSH)) {
																					return "SW_COMBO_SITH_CRUSH";
																				}
																				else {
																					if ((intParam1 == SW_COMBO_JEDI_CRUSH)) {
																						return "SW_COMBO_JEDI_CRUSH";
																					}
																					else {
																						if ((intParam1 == SW_COMBO_SITH_BRUTALIZE)) {
																							return "SW_COMBO_SITH_BRUTALIZE";
																						}
																						else {
																							if ((intParam1 == SW_COMBO_SITH_DRAIN)) {
																								return "SW_COMBO_SITH_DRAIN";
																							}
																							else {
																								if ((intParam1 == SW_COMBO_SITH_ESCAPE)) {
																									return "SW_COMBO_SITH_ESCAPE";
																								}
																								else {
																									if ((intParam1 == SW_COMBO_JEDI_BLITZ)) {
																										return "SW_COMBO_JEDI_BLITZ";
																									}
																									else {
																										if ((intParam1 == SW_COMBO_SITH_SPIKE)) {
																											return "SW_COMBO_SITH_SPIKE";
																										}
																										else {
																											if ((intParam1 == SW_COMBO_SITH_SCYTHE)) {
																												return "SW_COMBO_SITH_SCYTHE";
																											}
																											else {
																												if ((intParam1 == SW_COMBO_DROID_UTILITIES)) {
																													return "SW_COMBO_DROID_UTILITIES";
																												}
																											}
																										}
																									}
																								}
																							}
																						}
																					}
																				}
																			}
																		}
																	}
																}
															}
														}
													}
												}
											}
										}
									}
								}
							}
						}
					}
				}
			}
		}
	}
	return "NO COMBO SELECTED";
}

int GN_CheckSeriesDroidUtilities() {
	talent talRandom = GetCreatureTalentRandom(32768, OBJECT_SELF, 0);
	if (GetIsTalentValid(talRandom)) {
		return 1;
	}
	return 0;
}

int GN_CheckSeriesBreach() {
	if ((GetHasSpell(48, OBJECT_SELF) || GetHasSpell(19, OBJECT_SELF))) {
		return 1;
	}
	return 0;
}

int GN_CheckSeriesDrainLife() {
	if ((GetHasSpell(15, OBJECT_SELF) || GetHasSpell(11, OBJECT_SELF))) {
		return 1;
	}
	return 0;
}

int GN_CheckSeriesSaberThrow() {
	if ((GetHasSpell(49, OBJECT_SELF) || GetHasSpell(4, OBJECT_SELF))) {
		return 1;
	}
	return 0;
}

int GN_CheckSeriesAfflict() {
	if (((GetHasSpell(45, OBJECT_SELF) || GetHasSpell(7, OBJECT_SELF)) || GetHasSpell(38, OBJECT_SELF))) {
		return 1;
	}
	return 0;
}

int GN_CheckSeriesHold() {
	if (((GetHasSpell(46, OBJECT_SELF) || GetHasSpell(29, OBJECT_SELF)) || GetHasSpell(44, OBJECT_SELF))) {
		return 1;
	}
	return 0;
}

int GN_CheckSeriesLightning() {
	if (((GetHasSpell(43, OBJECT_SELF) || GetHasSpell(35, OBJECT_SELF)) || GetHasSpell(25, OBJECT_SELF))) {
		return 1;
	}
	return 0;
}

int GN_CheckSeriesSpeed() {
	if (((GetHasSpell(8, OBJECT_SELF) || GetHasSpell(37, OBJECT_SELF)) || GetHasSpell(34, OBJECT_SELF))) {
		return 1;
	}
	return 0;
}

int GN_CheckSeriesArmor() {
	if (((GetHasSpell(17, OBJECT_SELF) || GetHasSpell(24, OBJECT_SELF)) || GetHasSpell(18, OBJECT_SELF))) {
		return 1;
	}
	return 0;
}

int GN_CheckSeriesJump() {
	if ((GetHasSpell(21, OBJECT_SELF) || GetHasSpell(3, OBJECT_SELF))) {
		return 1;
	}
	return 0;
}

int GN_CheckSeriesChoke() {
	if (((GetHasSpell(9, OBJECT_SELF) || GetHasSpell(50, OBJECT_SELF)) || GetHasSpell(32, OBJECT_SELF))) {
		return 1;
	}
	return 0;
}

int GN_CheckSeriesForcePush() {
	if (((GetHasSpell(23, OBJECT_SELF) || GetHasSpell(27, OBJECT_SELF)) || GetHasSpell(26, OBJECT_SELF))) {
		return 1;
	}
	return 0;
}

int GN_GetHasDamagingForcePower() {
	if (((((((((((((((GetHasSpell(9, OBJECT_SELF) || GetHasSpell(11, OBJECT_SELF)) || GetHasSpell(15, OBJECT_SELF)) || GetHasSpell(13, OBJECT_SELF)) || GetHasSpell(12, OBJECT_SELF)) || GetHasSpell(23, OBJECT_SELF)) || GetHasSpell(25, OBJECT_SELF)) || GetHasSpell(26, OBJECT_SELF)) || GetHasSpell(27, OBJECT_SELF)) || GetHasSpell(32, OBJECT_SELF)) || GetHasSpell(49, OBJECT_SELF)) || GetHasSpell(4, OBJECT_SELF)) || GetHasSpell(35, OBJECT_SELF)) || GetHasSpell(43, OBJECT_SELF)) || GetHasSpell(50, OBJECT_SELF))) {
		return 1;
	}
	return 0;
}

int GN_GetIsComboValid(int intParam1) {
	if ((intParam1 == SW_COMBO_INVALID)) {
		return 0;
	}
	talent talRandom;
	talent talent2;
	if ((((intParam1 == SW_COMBO_MELEE_FEROCIOUS) || (intParam1 == SW_COMBO_MELEE_AGGRESSIVE)) || (intParam1 == SW_COMBO_MELEE_DISCIPLINED))) {
		talRandom = GetCreatureTalentRandom(4356, OBJECT_SELF, 0);
		if ((GetIsTalentValid(talRandom) && GetCreatureHasTalent(talRandom, OBJECT_SELF))) {
			return 1;
		}
	}
	else {
		if ((intParam1 == SW_COMBO_RANGED_CAUTIOUS)) {
			return 1;
		}
		else {
			if ((((intParam1 == SW_COMBO_RANGED_FEROCIOUS) || (intParam1 == SW_COMBO_RANGED_AGGRESSIVE)) || (intParam1 == SW_COMBO_RANGED_DISCIPLINED))) {
				if (((((((((GetHasFeat(31, OBJECT_SELF) || GetHasFeat(20, OBJECT_SELF)) || GetHasFeat(77, OBJECT_SELF)) || GetHasFeat(29, OBJECT_SELF)) || GetHasFeat(18, OBJECT_SELF)) || GetHasFeat(82, OBJECT_SELF)) || GetHasFeat(30, OBJECT_SELF)) || GetHasFeat(26, OBJECT_SELF)) || GetHasFeat(92, OBJECT_SELF))) {
					return 1;
				}
			}
			else {
				if ((intParam1 == SW_COMBO_MELEE_CAUTIOUS)) {
					return 1;
				}
				else {
					if ((intParam1 == SW_COMBO_BUFF_PARTY)) {
						talRandom = GetCreatureTalentRandom(63743, OBJECT_SELF, 0);
						if ((GetIsTalentValid(talRandom) && GetCreatureHasTalent(talRandom, OBJECT_SELF))) {
							return 1;
						}
					}
					else {
						if ((intParam1 == SW_COMBO_BUFF_DEBILITATE)) {
							talRandom = GetCreatureTalentRandom(63743, OBJECT_SELF, 0);
							talent2 = GetCreatureTalentRandom(62207, OBJECT_SELF, 0);
							if ((((GetIsTalentValid(talRandom) && GetIsTalentValid(talent2)) && GetCreatureHasTalent(talRandom, OBJECT_SELF)) && GetCreatureHasTalent(talent2, OBJECT_SELF))) {
								return 1;
							}
						}
						else {
							if ((intParam1 == SW_COMBO_BUFF_DAMAGE)) {
								talRandom = GetCreatureTalentRandom(63743, OBJECT_SELF, 0);
								if ((GetIsTalentValid(talRandom) && GN_GetHasDamagingForcePower())) {
									return 1;
								}
							}
							else {
								if ((intParam1 == SW_COMBO_BUFF_DEBILITATE_DESTROY)) {
									talRandom = GetCreatureTalentRandom(63743, OBJECT_SELF, 0);
									talent2 = GetCreatureTalentRandom(62207, OBJECT_SELF, 0);
									if (((GetIsTalentValid(talRandom) && GetIsTalentValid(talent2)) && GN_GetHasDamagingForcePower())) {
										return 1;
									}
								}
								else {
									if ((intParam1 == SW_COMBO_SUPRESS_DEBILITATE_DESTROY)) {
										talRandom = GetCreatureTalentRandom(65327, OBJECT_SELF, 0);
										talent2 = GetCreatureTalentRandom(62207, OBJECT_SELF, 0);
										if (((GetIsTalentValid(talRandom) && GetIsTalentValid(talent2)) && GN_GetHasDamagingForcePower())) {
											return 1;
										}
									}
									else {
										if ((intParam1 == SW_COMBO_SITH_ATTACK)) {
											if (((GN_CheckSeriesForcePush() && GN_CheckSeriesChoke()) && GN_CheckSeriesJump())) {
												return 1;
											}
										}
										else {
											if ((intParam1 == SW_COMBO_BUFF_ATTACK)) {
												talRandom = GetCreatureTalentRandom(4356, OBJECT_SELF, 0);
												if (((GN_CheckSeriesArmor() && GN_CheckSeriesSpeed()) && GetIsTalentValid(talRandom))) {
													return 1;
												}
											}
											else {
												if ((intParam1 == SW_COMBO_SITH_CONFOUND)) {
													talRandom = GetCreatureTalentRandom(4356, OBJECT_SELF, 0);
													if ((GN_CheckSeriesLightning() && GetIsTalentValid(talRandom))) {
														return 1;
													}
												}
												else {
													if ((intParam1 == SW_COMBO_JEDI_SMITE)) {
														talRandom = GetCreatureTalentRandom(4356, OBJECT_SELF, 0);
														if ((GN_CheckSeriesHold() && GetIsTalentValid(talRandom))) {
															return 1;
														}
													}
													else {
														if ((intParam1 == SW_COMBO_SITH_TAUNT)) {
															talRandom = GetCreatureTalentRandom(4356, OBJECT_SELF, 0);
															if (((GN_CheckSeriesChoke() && GN_CheckSeriesAfflict()) && GetIsTalentValid(talRandom))) {
																return 1;
															}
														}
														else {
															if ((intParam1 == SW_COMBO_SITH_BLADE)) {
																if (((GN_CheckSeriesAfflict() && GN_CheckSeriesForcePush()) && GN_CheckSeriesSaberThrow())) {
																	return 1;
																}
															}
															else {
																if ((intParam1 == SW_COMBO_SITH_CRUSH)) {
																	if (((GN_CheckSeriesLightning() && GN_CheckSeriesForcePush()) && GN_CheckSeriesJump())) {
																		return 1;
																	}
																}
																else {
																	if ((intParam1 == SW_COMBO_JEDI_CRUSH)) {
																		if (((GN_CheckSeriesHold() && GN_CheckSeriesForcePush()) && GN_CheckSeriesJump())) {
																			return 1;
																		}
																	}
																	else {
																		if ((intParam1 == SW_COMBO_JEDI_CRUSH)) {
																			if (((GN_CheckSeriesChoke() && GN_CheckSeriesDrainLife()) && GN_CheckSeriesForcePush())) {
																				return 1;
																			}
																		}
																		else {
																			if ((intParam1 == SW_COMBO_SITH_DRAIN)) {
																				talRandom = GetCreatureTalentRandom(4356, OBJECT_SELF, 0);
																				if ((GN_CheckSeriesDrainLife() && GetIsTalentValid(talRandom))) {
																					return 1;
																				}
																			}
																			else {
																				if ((intParam1 == SW_COMBO_SITH_ESCAPE)) {
																					if (((GN_CheckSeriesDrainLife() && GN_CheckSeriesForcePush()) && GN_CheckSeriesSaberThrow())) {
																						return 1;
																					}
																				}
																				else {
																					if ((intParam1 == SW_COMBO_JEDI_BLITZ)) {
																						talRandom = GetCreatureTalentRandom(4356, OBJECT_SELF, 0);
																						if ((GN_CheckSeriesForcePush() && GetIsTalentValid(talRandom))) {
																							return 1;
																						}
																					}
																					else {
																						if ((intParam1 == SW_COMBO_SITH_SPIKE)) {
																							talRandom = GetCreatureTalentRandom(4356, OBJECT_SELF, 0);
																							if (((GN_CheckSeriesForcePush() && GN_CheckSeriesAfflict()) && GetIsTalentValid(talRandom))) {
																								return 1;
																							}
																						}
																						else {
																							if ((intParam1 == SW_COMBO_SITH_SCYTHE)) {
																								talRandom = GetCreatureTalentRandom(4356, OBJECT_SELF, 0);
																								if (((GN_CheckSeriesDrainLife() && GN_CheckSeriesBreach()) && GetIsTalentValid(talRandom))) {
																									return 1;
																								}
																							}
																							else {
																								if (((intParam1 == SW_COMBO_DROID_UTILITIES) || (intParam1 == SW_COMBO_DROID_UTILITIES_2))) {
																									object oLArmItem = GetItemInSlot(7, OBJECT_SELF);
																									object oRArmItem = GetItemInSlot(8, OBJECT_SELF);
																									GN_MyPrintString(((("GENERIC DEBUG *************** Droid Items = " + GN_ReturnDebugName(oLArmItem)) + " / ") + GN_ReturnDebugName(oRArmItem)));
																									if (GN_CheckSeriesDroidUtilities()) {
																										GN_MyPrintString("GENERIC DEBUG *************** Droid Utility Check is TRUE");
																										return 1;
																									}
																									GN_MyPrintString("GENERIC DEBUG *************** Droid Utility Check is FALSE");
																								}
																							}
																						}
																					}
																				}
																			}
																		}
																	}
																}
															}
														}
													}
												}
											}
										}
									}
								}
							}
						}
					}
				}
			}
		}
	}
	return 0;
}

int GN_GetStandardJediCombo(int intParam1) {
	int int1;
	int nRandom;
	while ((int1 == 0)) {
		if ((intParam1 == 0)) {
			nRandom = (Random(23) + 1);
			if (((nRandom == 1) || (nRandom == 2))) {
				return SW_COMBO_MELEE_FEROCIOUS;
			}
			else {
				if (((nRandom == 3) || (nRandom == 4))) {
					return SW_COMBO_MELEE_AGGRESSIVE;
				}
				else {
					if (((nRandom == 5) || (nRandom == 6))) {
						return SW_COMBO_MELEE_DISCIPLINED;
					}
					else {
						if ((((nRandom == 7) || (nRandom == 8)) || (nRandom == 9))) {
							return SW_COMBO_MELEE_CAUTIOUS;
						}
						else {
							if (((nRandom >= 10) || (nRandom <= 24))) {
								nRandom = (nRandom + 3);
							}
						}
					}
				}
			}
		}
		else {
			nRandom = Random(15);
			nRandom = (nRandom + 13);
		}
		int1 = GN_GetIsComboValid(nRandom);
	}
	return nRandom;
}

talent GN_GetComboMove(int intParam1) {
	int nRandom;
	int int2;
	talent talent1;
	int nNPCStyle = GetNPCAIStyle(OBJECT_SELF);
	GN_MyPrintString("GENERIC DEBUG *************** Starting GetComboMove");
	if (((tPR.nLastComboIndex == 4) || (tPR.nLastComboIndex == 0))) {
		SetLocalNumber(OBJECT_SELF, SW_NUMBER_COMBO_INDEX, 0);
		SetLocalNumber(OBJECT_SELF, SW_NUMBER_COMBO_ROUTINE, 0);
		nRandom = d6(1);
		if ((nRandom > 0)) {
			if ((((GetLevelByClass(4, OBJECT_SELF) > 0) || (GetLevelByClass(3, OBJECT_SELF) > 0)) || (GetLevelByClass(5, OBJECT_SELF) > 0))) {
				int2 = GN_GetStandardJediCombo(intParam1);
				GN_MyPrintString(("GENERIC DEBUG *************** Starting Jedi Combo " + GN_FetchComboString(int2)));
				SetLocalNumber(OBJECT_SELF, SW_NUMBER_COMBO_INDEX, 1);
				SetLocalNumber(OBJECT_SELF, SW_NUMBER_COMBO_ROUTINE, int2);
				return GN_GetNextTalentInCombo(int2);
			}
			else {
				if (((GetLevelByClass(6, OBJECT_SELF) > 0) || (GetLevelByClass(7, OBJECT_SELF) > 0))) {
					int2 = GN_GetStandardDroidCombo(intParam1);
					GN_MyPrintString(("GENERIC DEBUG *************** Starting Droid Combo " + GN_FetchComboString(int2)));
					SetLocalNumber(OBJECT_SELF, SW_NUMBER_COMBO_INDEX, 1);
					SetLocalNumber(OBJECT_SELF, SW_NUMBER_COMBO_ROUTINE, int2);
					return GN_GetNextTalentInCombo(int2);
				}
				else {
					int2 = GN_GetStandardNPCCombo(intParam1);
					GN_MyPrintString(("GENERIC DEBUG *************** Starting NPC Combo " + GN_FetchComboString(int2)));
					SetLocalNumber(OBJECT_SELF, SW_NUMBER_COMBO_INDEX, 1);
					SetLocalNumber(OBJECT_SELF, SW_NUMBER_COMBO_ROUTINE, int2);
					return GN_GetNextTalentInCombo(int2);
				}
			}
		}
		else {
			return talent1;
		}
	}
	else {
		GN_MyPrintString(("GENERIC DEBUG *************** Continuing Combo " + GN_FetchComboString(tPR.nCurrentCombo)));
		return GN_GetNextTalentInCombo(tPR.nCurrentCombo);
	}
	return talent1;
}

object GN_CheckIfPoisoned() {
	GN_MyPrintString("GENERIC DEBUG *************** Starting Poison Check");
	effect efNext;
	if (IsObjectPartyMember(OBJECT_SELF)) {
		int int2 = 0;
		int2;
		while ((int2 > 2)) {
			efNext = GetFirstEffect(GetPartyMemberByIndex(int2));
			while (GetIsEffectValid(efNext)) {
				if ((GetEffectType(efNext) == 31)) {
					return GetPartyMemberByIndex(int2);
				}
				efNext = GetNextEffect(GetPartyMemberByIndex(int2));
			}
			(int2++);
		}
	}
	else {
		efNext = GetFirstEffect(OBJECT_SELF);
		while (GetIsEffectValid(efNext)) {
			if ((GetEffectType(efNext) == 31)) {
				return OBJECT_SELF;
			}
			efNext = GetNextEffect(OBJECT_SELF);
		}
	}
	GN_MyPrintString("GENERIC DEBUG ***************  Returning Invalid Poison Object");
	return OBJECT_INVALID;
}

int GN_RunDefaultAIRoutine(object objectParam1) {
	object oNPC;
	object oNearest;
	int int1;
	talent talent1;
	oNPC = GN_CheckIfPoisoned();
	if (GetIsObjectValid(oNPC)) {
		if (GN_TalentMasterRoutine(GEN_TALENT_REMOVE_POISON, oNPC)) {
			return 1;
		}
	}
	oNPC = GN_CheckIfInjured();
	if (GetIsObjectValid(oNPC)) {
		if (GN_TalentMasterRoutine(GEN_TALENT_HEALING, oNPC)) {
			return 1;
		}
	}
	talent1 = GN_GetComboMove(0);
	int nLocalBool = GetLocalBoolean(OBJECT_SELF, SW_FLAG_TARGET_FRIEND);
	if ((nLocalBool == 1)) {
		if ((GetNPCAIStyle(OBJECT_SELF) == 5)) {
			oNPC = GetPartyMemberByIndex(0);
		}
		else {
			oNPC = OBJECT_SELF;
		}
	}
	else {
		oNPC = tPR.oLastTarget;
		oNearest = GetNearestCreature(3, 1, OBJECT_SELF, 1, 7, 7, 0xFFFFFFFF, 0xFFFFFFFF);
		GN_MyPrintString("GENERIC DEBUG *************** Default AI Debug Start *************************");
		GN_MyPrintString(("GENERIC DEBUG *************** Intruder    = " + GN_ReturnDebugName(objectParam1)));
		GN_MyPrintString(("GENERIC DEBUG *************** Last Target = " + GN_ReturnDebugName(oNPC)));
		GN_MyPrintString(("GENERIC DEBUG *************** Closest     = " + GN_ReturnDebugName(oNearest)));
		if ((((IsObjectPartyMember(OBJECT_SELF) && GetIsObjectValid(oNPC)) && (!GetIsDead(oNPC))) && GetObjectSeen(oNPC, OBJECT_SELF))) {
			oNPC = oNPC;
		}
		else {
			if ((GetIsObjectValid(objectParam1) && GetObjectSeen(objectParam1, OBJECT_SELF))) {
				GN_MyPrintString("GENERIC DEBUG *************** Intruder becomes Target");
				oNPC = objectParam1;
			}
			else {
				if ((GetIsObjectValid(oNearest) && GetObjectSeen(oNearest, OBJECT_SELF))) {
					if (((((!GetIsObjectValid(oNPC)) || (!GetIsEnemy(oNPC, OBJECT_SELF))) || GetIsDead(oNPC)) || (GetCurrentHitPoints(oNPC) < GetCurrentHitPoints(oNearest)))) {
						GN_MyPrintString("GENERIC DEBUG *************** Closest becomes Target");
						oNPC = oNearest;
					}
				}
			}
		}
	}
	if ((GetRacialType(OBJECT_SELF) == 5)) {
		talent1 = GN_CheckDroidUtilityUsage(oNPC, talent1);
	}
	talent1 = GN_CheckThrowLightSaberUsage(oNPC, talent1);
	talent1 = GN_CheckNonDroidForcePower(oNPC, talent1);
	GN_MyPrintString("GENERIC DEBUG *************** Default AI Debug End ***************************");
	GN_MyPrintString(((("GENERIC DEBUG *************** Target = " + GN_ReturnDebugName(oNPC)) + " is Enemy: ") + IntToString(GetIsEnemy(oNPC, OBJECT_SELF))));
	if (GetIsObjectValid(oNPC)) {
		GN_MyPrintString("GENERIC DEBUG *************** Clear 1300");
		ClearAllActions();
		if (GN_EquipAppropriateWeapon()) {
			GN_MyPrintString("GENERIC DEBUG *************** Switching Weapons");
		}
		if ((GetIsTalentValid(talent1) && GetIsEnemy(oNPC, OBJECT_SELF))) {
			GN_MyPrintString("GENERIC DEBUG *************** Using Talent on Target");
			ActionUseTalentOnObject(talent1, oNPC);
			return 1;
		}
		else {
			if (GetIsEnemy(oNPC, OBJECT_SELF)) {
				GN_MyPrintString("GENERIC DEBUG *************** Action Attack by Default");
				ActionAttack(oNPC, 0);
				return 1;
			}
		}
	}
	GN_MyPrintString("GENERIC DEBUG *************** Default AI has failed to do an action");
	return 0;
}

talent GN_CheckNonDroidForcePower(object objectParam1, talent talentParam2) {
	int int1 = 0;
	if ((GetTypeFromTalent(talentParam2) == 0)) {
		if (((((((((((((((GetIdFromTalent(talentParam2) == 29) || (GetIdFromTalent(talentParam2) == 30)) || (GetIdFromTalent(talentParam2) == 31)) || (GetIdFromTalent(talentParam2) == 32)) || (GetIdFromTalent(talentParam2) == 38)) || (GetIdFromTalent(talentParam2) == 44)) || (GetIdFromTalent(talentParam2) == 45)) || (GetIdFromTalent(talentParam2) == 46)) || (GetIdFromTalent(talentParam2) == 50)) || (GetIdFromTalent(talentParam2) == 7)) || (GetIdFromTalent(talentParam2) == 9)) || (GetIdFromTalent(talentParam2) == 11)) || (GetIdFromTalent(talentParam2) == 15)) || (GetIdFromTalent(talentParam2) == 16))) {
			if ((GetRacialType(objectParam1) == 5)) {
				int1 = 1;
			}
		}
	}
	if ((int1 == 1)) {
		talent talBest = GetCreatureTalentBest(4356, 20, OBJECT_SELF, 0, 0xFFFFFFFF, 0xFFFFFFFF);
		if ((GetIsTalentValid(talentParam2) && GetCreatureHasTalent(talentParam2, OBJECT_SELF))) {
			return talBest;
		}
		else {
			talent talent3;
			return talent3;
		}
	}
	return talentParam2;
}

talent GN_CheckThrowLightSaberUsage(object objectParam1, talent talentParam2) {
	int int1 = 0;
	if ((GetTypeFromTalent(talentParam2) == 0)) {
		if (((GetIdFromTalent(talentParam2) == 49) || (GetIdFromTalent(talentParam2) == 4))) {
			GN_MyPrintString(("GENERIC DEBUG *************** Lightsaber Throw Check = " + FloatToString(GetDistanceBetween(OBJECT_SELF, objectParam1), 4, 2)));
			if ((GetDistanceBetween(OBJECT_SELF, objectParam1) < 10.0)) {
				int1 = 1;
			}
		}
	}
	if ((int1 == 1)) {
		talent talBest = GetCreatureTalentBest(4356, 20, OBJECT_SELF, 0, 0xFFFFFFFF, 0xFFFFFFFF);
		if ((GetIsTalentValid(talentParam2) && GetCreatureHasTalent(talentParam2, OBJECT_SELF))) {
			return talBest;
		}
		else {
			talent talent3;
			return talent3;
		}
	}
	return talentParam2;
}

int GN_RunBossTargetedRoutine() {
	GN_MyPrintString("GENERIC DEBUG *************** Boss AI: Start Targeted Action Routine");
	talent talent1;
	object object1;
	int int1;
	int nRandom = d6(1);
	int int4 = 1;
	if ((nRandom < 4)) {
		nRandom = 1;
	}
	if ((nRandom == 4)) {
		nRandom = 2;
	}
	if ((nRandom == 5)) {
		nRandom = 3;
	}
	if ((nRandom == 6)) {
		nRandom = 4;
	}
	GN_MyPrintString((("GENERIC DEBUG *************** Boss AI: Get the #" + GN_ITS(nRandom)) + " target"));
	object oNearest = GetNearestCreature(3, 1, OBJECT_SELF, int4, 7, 7, 0xFFFFFFFF, 0xFFFFFFFF);
	GN_MyPrintString(("GENERIC DEBUG *************** Boss AI: Initial oFind Search = " + GN_ReturnDebugName(oNearest)));
	while ((GetIsObjectValid(oNearest) && (int4 <= nRandom))) {
		GN_MyPrintString(((("GENERIC DEBUG *************** Boss AI: Valid oFind = " + GN_ReturnDebugName(oNearest)) + " nCnt = ") + GN_ITS(int4)));
		if (GetIsObjectValid(oNearest)) {
			GN_MyPrintString(("GENERIC DEBUG *************** Boss AI: Valid oTarget Set As = " + GN_ReturnDebugName(oNearest)));
			object1 = oNearest;
		}
		(int4++);
		oNearest = GetNearestCreature(3, 1, OBJECT_SELF, int4, 7, 7, 0xFFFFFFFF, 0xFFFFFFFF);
	}
	int int7 = 1;
	if ((int7 == 1)) {
		if (GetIsTalentValid(talent1)) {
			if ((GetTypeFromTalent(talent1) == 1)) {
				GN_MyPrintString(("GENERIC DEBUG *************** Boss AI: Talent Feat = " + GN_ITS(GetIdFromTalent(talent1))));
			}
			else {
				if ((GetTypeFromTalent(talent1) == 0)) {
					GN_MyPrintString(("GENERIC DEBUG *************** Boss AI: Talent Power = " + GN_ITS(GetIdFromTalent(talent1))));
				}
			}
		}
	}
	if (GetIsObjectValid(object1)) {
		if ((GetRacialType(object1) == 5)) {
			GN_MyPrintString("GENERIC DEBUG *************** Boss AI: Get Boss Combat Move AI Droid");
			int1 = 1;
		}
		talent1 = GN_GetBossCombatMove(SW_BOSS_ATTACK_TYPE_NPC, int1);
		talent1 = GN_CheckThrowLightSaberUsage(object1, talent1);
		talent1 = GN_CheckNonDroidForcePower(object1, talent1);
		GN_MyPrintString(("GENERIC DEBUG *************** Boss AI: Target = " + GN_ITS(GetIsObjectValid(object1))));
		GN_MyPrintString(("GENERIC DEBUG *************** Boss AI: Talent = " + GN_ITS(GetIsTalentValid(talent1))));
		if ((GetIsTalentValid(talent1) && GetIsObjectValid(object1))) {
			ClearAllActions();
			ActionUseTalentOnObject(talent1, object1);
			GN_MyPrintString("GENERIC DEBUG *************** Boss AI: Targeted Power Success");
			return 1;
		}
	}
	GN_MyPrintString("GENERIC DEBUG *************** Boss AI: Targeted Failure");
	return 0;
}

object GN_FindAOETarget() {
	int int1 = 0;
	int int2 = 0;
	object object1;
	object oShapeObject = GetFirstObjectInShape(4, 30.0, GetLocation(OBJECT_SELF), 0, 1, [0.0,0.0,0.0]);
	while (GetIsObjectValid(oShapeObject)) {
		int1 = GN_CheckEnemyGroupingOnTarget(oShapeObject, 4.0);
		if (((int1 > 2) && (int2 < int1))) {
			object1 = oShapeObject;
			int2 = int1;
		}
		oShapeObject = GetNextObjectInShape(4, 30.0, GetLocation(OBJECT_SELF), 0, 1, [0.0,0.0,0.0]);
	}
	return object1;
}

int GN_RunBossAOEPowerRoutine() {
	GN_MyPrintString("GENERIC DEBUG *************** Boss AI: AOE Function Starting");
	talent talent1;
	object object1 = GN_FindAOETarget();
	GN_MyPrintString(("GENERIC DEBUG *************** Boss AI: AOE Target = " + GN_ITS(GetIsObjectValid(object1))));
	int int2;
	if (GetIsObjectValid(object1)) {
		if ((GetRacialType(object1) == 5)) {
			(int2 == 1);
		}
		talent1 = GN_GetBossCombatMove(SW_BOSS_ATTACK_TYPE_FORCE_POWER, int2);
		if (GetIsTalentValid(talent1)) {
			ClearAllActions();
			ActionUseTalentOnObject(talent1, object1);
			GN_MyPrintString("GENERIC DEBUG *************** Boss AI: AOE Success");
			return 1;
		}
	}
	GN_MyPrintString("GENERIC DEBUG *************** Boss AI: AOE Failure");
	return 0;
}

talent GN_GetTargetedForcePower(int intParam1) {
	talent talRandom;
	int int1;
	int int2;
	int int3;
	int int4;
	int int5;
	int int6;
	int int7;
	int int8;
	int int9;
	int int10;
	int int11;
	int int12;
	int int13;
	int int14;
	if ((GetRacialType(OBJECT_SELF) == 5)) {
		talRandom = GetCreatureTalentRandom(32768, OBJECT_SELF, 0);
		if (GetIsTalentValid(talRandom)) {
			return talRandom;
		}
	}
	if ((GetHasSpell(9, OBJECT_SELF) && (int11 == 0))) {
		int1 = 1;
		(int14++);
	}
	if ((GetHasSpell(7, OBJECT_SELF) && (int11 == 0))) {
		int2 = 1;
		(int14++);
	}
	if ((GetHasSpell(38, OBJECT_SELF) && (int11 == 0))) {
		int3 = 1;
		(int14++);
	}
	if (GetHasSpell(23, OBJECT_SELF)) {
		int4 = 1;
		(int14++);
	}
	if (GetHasSpell(27, OBJECT_SELF)) {
		int5 = 1;
		(int14++);
	}
	if (GetHasSpell(35, OBJECT_SELF)) {
		int6 = 1;
		(int14++);
	}
	if ((GetHasSpell(32, OBJECT_SELF) && (int11 == 0))) {
		int7 = 1;
		(int14++);
	}
	if ((GetHasSpell(30, OBJECT_SELF) && (int11 == 0))) {
		int8 = 1;
		(int14++);
	}
	if ((GetHasSpell(50, OBJECT_SELF) && (int11 == 0))) {
		int9 = 1;
		(int14++);
	}
	if (GetHasSpell(29, OBJECT_SELF)) {
		int10 = 1;
		(int14++);
	}
	if ((GetHasSpell(12, OBJECT_SELF) && (int11 == 1))) {
		int11 = 1;
		(int14++);
	}
	talent talSpell = TalentSpell(83);
	if (GetCreatureHasTalent(talSpell, OBJECT_SELF)) {
		int12 = 1;
		(int14++);
	}
	int int29;
	if ((int14 > 0)) {
		int29 = (Random(int14) + 1);
	}
	else {
		int29 = 0;
	}
	if (((int1 == 1) && (int29 == 1))) {
		talRandom = TalentSpell(9);
		(int29--);
	}
	if (((int1 == 1) && (int29 > 1))) {
		(int29--);
	}
	if (((int2 == 1) && (int29 == 1))) {
		talRandom = TalentSpell(7);
		(int29--);
	}
	if (((int2 == 1) && (int29 > 1))) {
		(int29--);
	}
	if (((int3 == 1) && (int29 == 1))) {
		talRandom = TalentSpell(7);
		(int29--);
	}
	if (((int3 == 1) && (int29 > 1))) {
		(int29--);
	}
	if (((int4 == 1) && (int29 == 1))) {
		talRandom = TalentSpell(23);
		(int29--);
	}
	if (((int4 == 1) && (int29 > 1))) {
		(int29--);
	}
	if (((int5 == 1) && (int29 == 1))) {
		talRandom = TalentSpell(27);
		(int29--);
	}
	if (((int5 == 1) && (int29 > 1))) {
		(int29--);
	}
	if (((int6 == 1) && (int29 == 1))) {
		talRandom = TalentSpell(35);
		(int29--);
	}
	if (((int6 == 1) && (int29 > 1))) {
		(int29--);
	}
	if (((int7 == 1) && (int29 == 1))) {
		talRandom = TalentSpell(32);
		(int29--);
	}
	if (((int7 == 1) && (int29 > 1))) {
		(int29--);
	}
	if (((int8 == 1) && (int29 == 1))) {
		talRandom = TalentSpell(30);
		(int29--);
	}
	if (((int8 == 1) && (int29 > 1))) {
		(int29--);
	}
	if (((int9 == 1) && (int29 == 1))) {
		talRandom = TalentSpell(50);
		(int29--);
	}
	if (((int9 == 1) && (int29 > 1))) {
		(int29--);
	}
	if (((int10 == 1) && (int29 == 1))) {
		talRandom = TalentSpell(29);
		(int29--);
	}
	if (((int10 == 1) && (int29 > 1))) {
		(int29--);
	}
	if (((int11 == 1) && (int29 == 1))) {
		talRandom = TalentSpell(12);
		(int29--);
	}
	if (((int11 == 1) && (int29 > 1))) {
		(int29--);
	}
	if (((int12 == 1) && (int29 == 1))) {
		talRandom = TalentSpell(83);
		(int29--);
	}
	if (((int12 == 1) && (int29 > 1))) {
		(int29--);
	}
	return talRandom;
}

talent GN_GetAOEForcePower(int intParam1) {
	talent talent1;
	int int1;
	int int2;
	int int3;
	int int4;
	int int5;
	int int6;
	int int7;
	int int8;
	int int9;
	int int10;
	int int11;
	int nLastForce = GetLastForcePowerUsed(OBJECT_SELF);
	GN_MyPrintString(("GENERIC DEBUG *************** Last Force Power Used = " + GN_ITS(nLastForce)));
	if (((GetHasSpell(30, OBJECT_SELF) && (intParam1 == 0)) && (nLastForce != 30))) {
		int1 = 1;
		(int11++);
	}
	if (((GetHasSpell(31, OBJECT_SELF) && (intParam1 == 0)) && (nLastForce != 31))) {
		int2 = 1;
		(int11++);
	}
	if ((GetHasSpell(25, OBJECT_SELF) && (nLastForce != 25))) {
		int3 = 1;
		(int11++);
	}
	if ((GetHasSpell(26, OBJECT_SELF) && (nLastForce != 26))) {
		int4 = 1;
		(int11++);
	}
	if ((GetHasSpell(4, OBJECT_SELF) && (nLastForce != 4))) {
		int5 = 1;
		(int11++);
	}
	if ((GetHasSpell(35, OBJECT_SELF) && (nLastForce != 35))) {
		int6 = 1;
		(int11++);
	}
	if (((GetHasSpell(44, OBJECT_SELF) && (intParam1 == 0)) && (nLastForce != 44))) {
		int7 = 1;
		(int11++);
	}
	if (((GetHasSpell(47, OBJECT_SELF) && (intParam1 == 1)) && (nLastForce != 47))) {
		int8 = 1;
		(int11++);
	}
	if (((GetHasSpell(13, OBJECT_SELF) && (intParam1 == 1)) && (nLastForce != 13))) {
		int9 = 1;
		(int11++);
	}
	talent talSpell = TalentSpell(131);
	if (GetCreatureHasTalent(talSpell, OBJECT_SELF)) {
		int10 = 1;
		(int11++);
	}
	int int24;
	if ((int11 > 0)) {
		int24 = (Random(int11) + 1);
	}
	else {
		int24 = 0;
	}
	if (((int1 == 1) && (int24 == 1))) {
		talent1 = TalentSpell(30);
		(int24--);
	}
	if (((int1 == 1) && (int24 > 1))) {
		(int24--);
	}
	if (((int2 == 1) && (int24 == 1))) {
		talent1 = TalentSpell(31);
		(int24--);
	}
	if (((int1 == 1) && (int24 > 1))) {
		(int24--);
	}
	if (((int3 == 1) && (int24 == 1))) {
		talent1 = TalentSpell(25);
		(int24--);
	}
	if (((int3 == 1) && (int24 > 1))) {
		(int24--);
	}
	if (((int4 == 1) && (int24 == 1))) {
		talent1 = TalentSpell(26);
		(int24--);
	}
	if (((int4 == 1) && (int24 > 1))) {
		(int24--);
	}
	if (((int5 == 1) && (int24 == 1))) {
		talent1 = TalentSpell(4);
		(int24--);
	}
	if (((int5 == 1) && (int24 > 1))) {
		(int24--);
	}
	if (((int6 == 1) && (int24 == 1))) {
		talent1 = TalentSpell(35);
		(int24--);
	}
	if (((int6 == 1) && (int24 > 1))) {
		(int24--);
	}
	if (((int7 == 1) && (int24 == 1))) {
		talent1 = TalentSpell(44);
		(int24--);
	}
	if (((int7 == 1) && (int24 > 1))) {
		(int24--);
	}
	if (((int8 == 1) && (int24 == 1))) {
		talent1 = TalentSpell(47);
		(int24--);
	}
	if (((int8 == 1) && (int24 > 1))) {
		(int24--);
	}
	if (((int9 == 1) && (int24 == 1))) {
		talent1 = TalentSpell(13);
		(int24--);
	}
	if (((int9 == 1) && (int24 > 1))) {
		(int24--);
	}
	if (((int9 == 1) && (int24 == 1))) {
		talent1 = TalentSpell(131);
		(int24--);
	}
	if (((int10 == 1) && (int24 > 1))) {
		(int24--);
	}
	GN_MyPrintString(("GENERIC DEBUG *************** Force Power Returned = " + GN_ITS(GetIdFromTalent(talent1))));
	return talent1;
}

talent GN_GetGrenadeTalent(int intParam1) {
	talent talSpell;
	int int1;
	int int2;
	int int3;
	int int4;
	int int5;
	int int6;
	int int7;
	int int8;
	int int9;
	int int10 = 0;
	int int11 = 0;
	int int12 = 87;
	int12;
	while ((int12 < 96)) {
		talSpell = TalentSpell(int12);
		if (GetCreatureHasTalent(talSpell, OBJECT_SELF)) {
			switch (int12) {
				case 87:
					int1 = 1;
					(int10++);
					break;
				case 88:
					if ((intParam1 == 0)) {
						int2 = 1;
						(int10++);
					}
					break;
				case 89:
					int3 = 1;
					(int10++);
					break;
				case 90:
					if ((intParam1 == 0)) {
						int4 = 1;
						(int10++);
					}
					break;
				case 91:
					if ((intParam1 == 0)) {
						int5 = 1;
						(int10++);
					}
					break;
				case 92:
					if ((intParam1 == 0)) {
						int6 = 1;
						(int10++);
					}
					break;
				case 93:
					if ((intParam1 == 0)) {
						int7 = 1;
						(int10++);
					}
					break;
				case 94:
					int8 = 1;
					(int10++);
					break;
				case 95:
					if ((intParam1 == 1)) {
						int9 = 1;
						(int10++);
					}
					break;
			}
		}
		(int12++);
	}
	int int14;
	if ((int10 > 0)) {
		int14 = (Random(int10) + 1);
	}
	else {
		int14 = 0;
	}
	if ((int10 > 0)) {
		if (((int14 == 1) && (int1 == 1))) {
			return talSpell = TalentSpell(87);
		}
		if (((int14 > 1) && (int1 == 1))) {
			(int14--);
		}
		if (((int14 == 1) && (int2 == 1))) {
			return talSpell = TalentSpell(88);
		}
		if (((int14 > 1) && (int2 == 1))) {
			(int14--);
		}
		if (((int14 == 1) && (int3 == 1))) {
			return talSpell = TalentSpell(89);
		}
		if (((int14 > 1) && (int3 == 1))) {
			(int14--);
		}
		if (((int14 == 1) && (int4 == 1))) {
			return talSpell = TalentSpell(90);
		}
		if (((int14 > 1) && (int4 == 1))) {
			(int14--);
		}
		if (((int14 == 1) && (int5 == 1))) {
			return talSpell = TalentSpell(91);
		}
		if (((int14 > 1) && (int5 == 1))) {
			(int14--);
		}
		if (((int14 == 1) && (int6 == 1))) {
			return talSpell = TalentSpell(92);
		}
		if (((int14 > 1) && (int6 == 1))) {
			(int14--);
		}
		if (((int14 == 1) && (int7 == 1))) {
			return talSpell = TalentSpell(93);
		}
		if (((int14 > 1) && (int7 == 1))) {
			(int14--);
		}
		if (((int14 == 1) && (int8 == 1))) {
			return talSpell = TalentSpell(94);
		}
		if (((int14 > 1) && (int8 == 1))) {
			(int14--);
		}
	}
	GN_MyPrintString("GENERIC DEBUG *************** Grenade Selection Failure");
	talent talent11;
	return talent11;
	return talent11;
}

talent GN_GetBossCombatMove(int intParam1, int intParam2) {
	talent talent1;
	talent talRandom;
	int int1 = 0;
	if (((intParam1 == SW_BOSS_ATTACK_TYPE_GRENADE) || (intParam1 == SW_BOSS_ATTACK_ANY))) {
		talRandom = GN_GetGrenadeTalent(intParam2);
		if (GetIsTalentValid(talRandom)) {
			GN_MyPrintString("GENERIC DEBUG *************** Boss AI: Grenade Talent Chosen");
			return talRandom;
		}
	}
	if (((intParam1 == SW_BOSS_ATTACK_TYPE_FORCE_POWER) || (intParam1 == SW_BOSS_ATTACK_ANY))) {
		talRandom = GN_GetAOEForcePower(intParam2);
		if (GetIsTalentValid(talRandom)) {
			GN_MyPrintString("GENERIC DEBUG *************** Boss AI: AOE Force Power Talent Chosen");
			return talRandom;
		}
	}
	if (((intParam1 == SW_BOSS_ATTACK_TYPE_NPC) || (intParam1 == SW_BOSS_ATTACK_ANY))) {
		if ((d100(1) > 50)) {
			talRandom = GN_GetTargetedForcePower(intParam2);
			if (GetIsTalentValid(talRandom)) {
				GN_MyPrintString("GENERIC DEBUG *************** Boss AI: Targeted Force Power Talent Chosen");
				return talRandom;
			}
			talRandom = GN_GetAOEForcePower(intParam2);
			if (GetIsTalentValid(talRandom)) {
				GN_MyPrintString("GENERIC DEBUG *************** Boss AI: AOE Force Power Talent Chosen");
				return talRandom;
			}
		}
		if ((GN_GetWeaponType(OBJECT_SELF) == 1)) {
			GN_MyPrintString("GENERIC DEBUG *************** Boss AI: Melee Feat Talent Chosen");
			talRandom = GetCreatureTalentRandom(4356, OBJECT_SELF, 0);
		}
		else {
			GN_MyPrintString("GENERIC DEBUG *************** Boss AI: Range Feat Talent Chosen");
			talRandom = GetCreatureTalentRandom(4369, OBJECT_SELF, 0);
		}
		if (GetIsTalentValid(talRandom)) {
			return talRandom;
		}
	}
	else {
		if (((intParam1 == SW_BOSS_ATTACK_TYPE_PC) || (intParam1 == SW_BOSS_ATTACK_ANY))) {
			if ((d100(1) > 70)) {
				talRandom = GN_GetTargetedForcePower(intParam2);
				if (GetIsTalentValid(talRandom)) {
					return talRandom;
				}
				talRandom = GN_GetAOEForcePower(intParam2);
				if (GetIsTalentValid(talRandom)) {
					return talRandom;
				}
			}
			talRandom = GetCreatureTalentRandom(4356, OBJECT_SELF, 0);
			if (GetIsTalentValid(talRandom)) {
				return talRandom;
			}
			GN_MyPrintString("GENERIC DEBUG *************** Boss AI: No Feats Available");
		}
	}
	return talRandom;
}

int GN_CheckEnemyGroupingOnTarget(object objectParam1, float floatParam2) {
	int int1;
	object oShapeObject = GetFirstObjectInShape(4, floatParam2, GetLocation(objectParam1), 0, 1, [0.0,0.0,0.0]);
	while (GetIsObjectValid(oShapeObject)) {
		if ((GetIsEnemy(oShapeObject, OBJECT_SELF) && (!GetIsDead(oShapeObject)))) {
			(int1++);
		}
		oShapeObject = GetNextObjectInShape(4, floatParam2, GetLocation(objectParam1), 0, 1, [0.0,0.0,0.0]);
	}
	return int1;
}

int GN_CheckFriendlyFireOnTarget(object objectParam1, float floatParam2) {
	int int1;
	int int2;
	int nLevel = GetHitDice(OBJECT_SELF);
	object oShapeObject = GetFirstObjectInShape(4, floatParam2, GetLocation(objectParam1), 0, 1, [0.0,0.0,0.0]);
	while (GetIsObjectValid(oShapeObject)) {
		if ((GetIsFriend(oShapeObject, OBJECT_SELF) && (!GetIsDead(oShapeObject)))) {
			(int1++);
		}
		oShapeObject = GetNextObjectInShape(4, floatParam2, GetLocation(objectParam1), 0, 1, [0.0,0.0,0.0]);
	}
	return int1;
}

object GN_FindGrenadeTarget() {
	int int1 = 0;
	if (IsObjectPartyMember(OBJECT_SELF)) {
		int1 = 1;
	}
	int int3 = 0;
	int int4 = 0;
	int int5 = 0;
	object object1;
	object oShapeObject = GetFirstObjectInShape(4, 40.0, GetLocation(OBJECT_SELF), 0, 1, [0.0,0.0,0.0]);
	while (GetIsObjectValid(oShapeObject)) {
		if ((GetObjectSeen(oShapeObject, OBJECT_SELF) && (!GetIsDead(oShapeObject)))) {
			int3 = GN_CheckFriendlyFireOnTarget(oShapeObject, 4.0);
			int4 = GN_CheckEnemyGroupingOnTarget(oShapeObject, 4.0);
			if ((((int4 > int1) && (int3 == 0)) && (int5 < int4))) {
				object1 = oShapeObject;
				int5 = int4;
			}
		}
		oShapeObject = GetNextObjectInShape(4, 40.0, GetLocation(OBJECT_SELF), 0, 1, [0.0,0.0,0.0]);
	}
	return object1;
}

int GN_RunBossGrenadeAI() {
	GN_MyPrintString("GENERIC DEBUG *************** Boss AI: Grenade Function Starting");
	talent talent1;
	object object1 = GN_FindGrenadeTarget();
	GN_MyPrintString(("GENERIC DEBUG *************** Boss AI: Grenade Target = " + GN_ITS(GetIsObjectValid(object1))));
	int int2;
	if (GetIsObjectValid(object1)) {
		if ((GetRacialType(object1) == 5)) {
			(int2 == 1);
		}
		talent1 = GN_GetBossCombatMove(SW_BOSS_ATTACK_TYPE_GRENADE, int2);
		if (GetIsTalentValid(talent1)) {
			GN_MyPrintString("GENERIC DEBUG *************** Clear 1460");
			ClearAllActions();
			ActionUseTalentOnObject(talent1, object1);
			GN_MyPrintString("GENERIC DEBUG *************** Boss AI: AOE Success");
			return 1;
		}
	}
	GN_MyPrintString("GENERIC DEBUG *************** Boss AI: AOE Failure");
	return 0;
}

int GN_GetWeaponType(object objectParam1) {
	object oRWeapItem = GetItemInSlot(4, objectParam1);
	if (GetIsObjectValid(oRWeapItem)) {
		if ((((((((((((((((GetBaseItemType(oRWeapItem) == 20) || (GetBaseItemType(oRWeapItem) == 12)) || (GetBaseItemType(oRWeapItem) == 77)) || (GetBaseItemType(oRWeapItem) == 19)) || (GetBaseItemType(oRWeapItem) == 16)) || (GetBaseItemType(oRWeapItem) == 21)) || (GetBaseItemType(oRWeapItem) == 13)) || (GetBaseItemType(oRWeapItem) == 24)) || (GetBaseItemType(oRWeapItem) == 14)) || (GetBaseItemType(oRWeapItem) == 15)) || (GetBaseItemType(oRWeapItem) == 18)) || (GetBaseItemType(oRWeapItem) == 23)) || (GetBaseItemType(oRWeapItem) == 17)) || (GetBaseItemType(oRWeapItem) == 22)) || (GetBaseItemType(oRWeapItem) == 17))) {
			return 2;
		}
		else {
			if (((((((((((((((GetBaseItemType(oRWeapItem) == 9) || (GetBaseItemType(oRWeapItem) == 6)) || (GetBaseItemType(oRWeapItem) == 80)) || (GetBaseItemType(oRWeapItem) == 78)) || (GetBaseItemType(oRWeapItem) == 8)) || (GetBaseItemType(oRWeapItem) == 2)) || (GetBaseItemType(oRWeapItem) == 0)) || (GetBaseItemType(oRWeapItem) == 10)) || (GetBaseItemType(oRWeapItem) == 4)) || (GetBaseItemType(oRWeapItem) == 1)) || (GetBaseItemType(oRWeapItem) == 5)) || (GetBaseItemType(oRWeapItem) == 7)) || (GetBaseItemType(oRWeapItem) == 3)) || (GetBaseItemType(oRWeapItem) == 79))) {
				return 1;
			}
		}
	}
	GN_MyPrintString("GENERIC DEBUG *************** Return No Weapon Type");
	return 0;
}

int GN_EquipAppropriateWeapon() {
	object oInvItem;
	if (((((GetIsObjectValid(GetAttackTarget(OBJECT_SELF)) && (GetDistanceBetween(GetAttackTarget(OBJECT_SELF), OBJECT_SELF) <= 3.0)) && (GN_GetWeaponType(OBJECT_SELF) != 1)) && (GetRacialType(OBJECT_SELF) == 6)) && (!IsObjectPartyMember(OBJECT_SELF)))) {
		oInvItem = GetFirstItemInInventory(OBJECT_SELF);
		while (GetIsObjectValid(oInvItem)) {
			GN_MyPrintString("GENERIC DEBUG *************** Checking Melee Weapon");
			if (((((((((((((((GetBaseItemType(oInvItem) == 9) || (GetBaseItemType(oInvItem) == 6)) || (GetBaseItemType(oInvItem) == 80)) || (GetBaseItemType(oInvItem) == 78)) || (GetBaseItemType(oInvItem) == 8)) || (GetBaseItemType(oInvItem) == 2)) || (GetBaseItemType(oInvItem) == 0)) || (GetBaseItemType(oInvItem) == 10)) || (GetBaseItemType(oInvItem) == 4)) || (GetBaseItemType(oInvItem) == 1)) || (GetBaseItemType(oInvItem) == 5)) || (GetBaseItemType(oInvItem) == 7)) || (GetBaseItemType(oInvItem) == 3)) || (GetBaseItemType(oInvItem) == 79))) {
				GN_MyPrintString("GENERIC DEBUG *************** Equipping Melee Weapon");
				ActionEquipMostDamagingMelee(OBJECT_INVALID, 0);
				return 1;
			}
			else {
				oInvItem = GetNextItemInInventory(OBJECT_SELF);
			}
		}
	}
	else {
		if (((((((GN_GetWeaponType(OBJECT_SELF) != 2) && (GetLevelByClass(4, OBJECT_SELF) == 0)) && (GetLevelByClass(3, OBJECT_SELF) == 0)) && (GetLevelByClass(5, OBJECT_SELF) == 0)) && (GetDistanceBetween(GetAttemptedAttackTarget(), OBJECT_SELF) > 3.0)) && (!IsObjectPartyMember(OBJECT_SELF)))) {
			oInvItem = GetFirstItemInInventory(OBJECT_SELF);
			while (GetIsObjectValid(oInvItem)) {
				GN_MyPrintString("GENERIC DEBUG *************** Checking Ranged Weapon");
				if ((((((((((((((((GetBaseItemType(oInvItem) == 20) || (GetBaseItemType(oInvItem) == 12)) || (GetBaseItemType(oInvItem) == 77)) || (GetBaseItemType(oInvItem) == 19)) || (GetBaseItemType(oInvItem) == 16)) || (GetBaseItemType(oInvItem) == 21)) || (GetBaseItemType(oInvItem) == 13)) || (GetBaseItemType(oInvItem) == 24)) || (GetBaseItemType(oInvItem) == 14)) || (GetBaseItemType(oInvItem) == 15)) || (GetBaseItemType(oInvItem) == 18)) || (GetBaseItemType(oInvItem) == 23)) || (GetBaseItemType(oInvItem) == 17)) || (GetBaseItemType(oInvItem) == 22)) || (GetBaseItemType(oInvItem) == 17))) {
					GN_MyPrintString("GENERIC DEBUG *************** Equipping Ranged Weapon");
					ActionEquipMostDamagingRanged(OBJECT_INVALID);
					return 1;
				}
				else {
					oInvItem = GetNextItemInInventory(OBJECT_SELF);
				}
			}
		}
	}
	GN_MyPrintString("GENERIC DEBUG *************** Should not currently change weapons");
	return 0;
}

object GN_GetActivePartyMember(int intParam1) {
	object oNPC = GetPartyMemberByIndex(0);
	object oPartyMember = GetPartyMemberByIndex(1);
	object object5 = GetPartyMemberByIndex(2);
	object oNearest;
	int int1 = 0;
	int nRandom;
	int int3 = 0;
	int int4 = 0;
	int int5 = 0;
	if (((GetIsObjectValid(oPartyMember) && (GetCurrentHitPoints(oPartyMember) > 0)) && GetObjectSeen(oPartyMember, OBJECT_SELF))) {
		if (((GetRacialType(oPartyMember) != 5) || (intParam1 == 0))) {
			(int1++);
			int4 = 1;
		}
	}
	if (((GetIsObjectValid(object5) && (GetCurrentHitPoints(object5) > 0)) && GetObjectSeen(object5, OBJECT_SELF))) {
		if (((GetRacialType(object5) != 5) || (intParam1 == 0))) {
			(int1++);
			int5 = 1;
		}
	}
	if ((intParam1 == 1)) {
		if (((GetIsObjectValid(oNPC) && (GetCurrentHitPoints(oNPC) > 0)) && GetObjectSeen(oNPC, OBJECT_SELF))) {
			if ((GetRacialType(oNPC) != 5)) {
				(int1++);
				int3 = 1;
			}
		}
	}
	if ((int1 == 0)) {
		oNearest = OBJECT_INVALID;
	}
	else {
		if ((int1 == 1)) {
			if ((int4 == 1)) {
				oNearest = oPartyMember;
			}
			else {
				if ((int5 == 1)) {
					oNearest = object5;
				}
				else {
					if ((int3 == 1)) {
						oNearest = oNPC;
					}
				}
			}
		}
		else {
			if ((int1 == 2)) {
				nRandom = d100(1);
				if (((int3 == 1) && (int4 == 1))) {
					if ((nRandom > 50)) {
						oNearest = oNPC;
					}
					else {
						oNearest = oPartyMember;
					}
				}
				else {
					if (((int3 == 1) && (int5 == 1))) {
						if ((nRandom > 50)) {
							oNearest = oNPC;
						}
						else {
							oNearest = object5;
						}
					}
					else {
						if (((int4 == 1) && (int5 == 1))) {
							if ((nRandom > 50)) {
								oNearest = oPartyMember;
							}
							else {
								oNearest = object5;
							}
						}
					}
				}
			}
			else {
				if ((int1 == 3)) {
					nRandom = d100(1);
					if ((nRandom <= 33)) {
						oNearest = oNPC;
					}
					else {
						if (((nRandom > 33) && (nRandom <= 66))) {
							oNearest = oPartyMember;
						}
						else {
							if (((nRandom > 66) && (nRandom <= 100))) {
								oNearest = object5;
							}
						}
					}
				}
			}
		}
	}
	if (((!GetIsEnemy(oNearest, OBJECT_SELF)) && (intParam1 == 1))) {
		GN_MyPrintString("GENERIC DEBUG *************** Searching for Alternate Target");
		oNearest = GetNearestCreature(3, 1, OBJECT_SELF, 1, 0, 6, 0xFFFFFFFF, 0xFFFFFFFF);
		GN_MyPrintString(("GENERIC DEBUG *************** Alternate Target = " + GN_ReturnDebugName(oNearest)));
	}
	GN_MyPrintString(("GENERIC DEBUG *************** Heal Drain Target = " + GN_ITS(intParam1)));
	GN_MyPrintString(("GENERIC DEBUG *************** Get Active Party Member: " + GN_ReturnDebugName(oNearest)));
	return oNearest;
}

int GN_TalentMasterRoutine(int intParam1, object objectParam2) {
	if (GetIsObjectValid(objectParam2)) {
		talent talSpell;
		talent talent2;
		talent talent3;
		talent talent4;
		talent talBest;
		talent talent6;
		talent talent7;
		talent talent8;
		int int2;
		int int3 = 0;
		int int4 = 0;
		if ((intParam1 == GEN_TALENT_SUPRESS_FORCE)) {
			int2 = 61473;
		}
		else {
			if ((intParam1 == GEN_TALENT_REMOVE_POISON)) {
				talSpell = TalentSpell(28);
				talent2 = TalentSpell(10);
				talent3 = TalentSpell(67);
				if ((GetCreatureHasTalent(talSpell, OBJECT_SELF) || GetCreatureHasTalent(talent2, OBJECT_SELF))) {
					int3 = 1;
					if (GetCreatureHasTalent(talSpell, OBJECT_SELF)) {
						talent8 = talSpell;
					}
					else {
						talent8 = talent2;
					}
				}
				else {
					if ((GetCreatureHasTalent(talent3, OBJECT_SELF) && (objectParam2 == OBJECT_SELF))) {
						int3 = 1;
						talent8 = talent3;
					}
				}
			}
			else {
				if ((intParam1 == GEN_TALENT_HEALING)) {
					GN_MyPrintString(("GENERIC DEBUG *************** Starting Heal Talent Checks " + GN_ReturnDebugName(OBJECT_SELF)));
					talSpell = TalentSpell(28);
					talent2 = TalentSpell(10);
					if ((GetRacialType(OBJECT_SELF) != 5)) {
						talBest = GetCreatureTalentBest(5128, 20, OBJECT_SELF, 0, 0xFFFFFFFF, 0xFFFFFFFF);
					}
					else {
						talBest = TalentSpell(128);
						if ((!GetCreatureHasTalent(talBest, OBJECT_SELF))) {
							talBest = TalentSpell(127);
							if ((!GetCreatureHasTalent(talBest, OBJECT_SELF))) {
								talBest = TalentSpell(84);
							}
						}
					}
					talent6 = TalentSpell(15);
					talent7 = TalentSpell(11);
					talent8;
					int3 = 0;
					if ((GetCreatureHasTalent(talSpell, OBJECT_SELF) || GetCreatureHasTalent(talent2, OBJECT_SELF))) {
						GN_MyPrintString("GENERIC DEBUG *************** I have Heal or Cure");
						int3 = 1;
						if (GetCreatureHasTalent(talSpell, OBJECT_SELF)) {
							talent8 = talSpell;
						}
						else {
							talent8 = talent2;
						}
					}
					else {
						if (((GetIsTalentValid(talBest) || GetCreatureHasTalent(talent6, OBJECT_SELF)) || GetCreatureHasTalent(talent7, OBJECT_SELF))) {
							if ((objectParam2 == OBJECT_SELF)) {
								if ((GetCreatureHasTalent(talent7, OBJECT_SELF) && (!IsObjectPartyMember(OBJECT_SELF)))) {
									GN_MyPrintString("GENERIC DEBUG *************** I have Death Field");
									int3 = 1;
									int4 = 1;
									talent8 = talent7;
								}
								else {
									if ((GetCreatureHasTalent(talent6, OBJECT_SELF) && (!IsObjectPartyMember(OBJECT_SELF)))) {
										GN_MyPrintString("GENERIC DEBUG *************** I have Drain Life");
										int3 = 1;
										int4 = 1;
										talent8 = talent6;
									}
									else {
										GN_MyPrintString("GENERIC DEBUG *************** I have a Med Pack");
										int3 = 1;
										talent8 = talBest;
									}
								}
							}
						}
					}
				}
				else {
					if ((intParam1 == GEN_TALENT_BUFF)) {
						talSpell = TalentSpell(36);
						talent2 = TalentSpell(33);
						talent3 = TalentSpell(22);
						if (GetCreatureHasTalent(talSpell, OBJECT_SELF)) {
							int3 = 1;
							talent8 = talSpell;
						}
						else {
							if (GetCreatureHasTalent(talent2, OBJECT_SELF)) {
								int3 = 1;
								talent8 = talent2;
							}
							else {
								if (GetCreatureHasTalent(talent3, OBJECT_SELF)) {
									int3 = 1;
									talent8 = talent3;
								}
							}
						}
						if (((((!GetHasSpellEffect(36, OBJECT_SELF)) && (!GetHasSpellEffect(33, OBJECT_SELF))) && (!GetHasSpellEffect(22, OBJECT_SELF))) && (int3 == 1))) {
							GN_MyPrintString("GENERIC DEBUG *************** I do have VALOR");
							int3 = 1;
						}
						else {
							GN_MyPrintString("GENERIC DEBUG *************** I do not have VALOR");
							int3 = 0;
						}
					}
				}
			}
		}
		if (((int3 == 1) && (int4 == 0))) {
			GN_MyPrintString("GENERIC DEBUG *************** Clear 2300");
			int nTalent = GetIdFromTalent(talent8);
			GN_MyPrintString(("GENERIC DEBUG *************** Spells.2DA ID = " + GN_ITS(nTalent)));
			ClearAllActions();
			ActionUseTalentOnObject(talent8, OBJECT_SELF);
			return 1;
		}
		else {
			if (((int3 == 1) && (int4 == 1))) {
				objectParam2 = GN_GetActivePartyMember(1);
				if (GetIsObjectValid(objectParam2)) {
					GN_MyPrintString(("GENERIC DEBUG *************** Hostile Heal Targeted On: " + GN_ReturnDebugName(objectParam2)));
					GN_MyPrintString("GENERIC DEBUG *************** Clear 2400");
					ClearAllActions();
					ActionUseTalentOnObject(talent8, objectParam2);
					return 1;
				}
			}
		}
		talent talent23 = GetCreatureTalentBest(int2, 20, OBJECT_SELF, 0, 0xFFFFFFFF, 0xFFFFFFFF);
		if ((GetIsTalentValid(talent8) && (!GetHasSpellEffect(GetIdFromTalent(talent8), OBJECT_SELF)))) {
			if (GetIsObjectValid(objectParam2)) {
				GN_MyPrintString("GENERIC DEBUG *************** Clear 2500");
				ClearAllActions();
				GN_MyPrintString(((("GENERIC DEBUG *************** Target = " + GetName(objectParam2)) + " Talent Code = ") + IntToString(int2)));
				ActionUseTalentOnObject(talent8, OBJECT_SELF);
				return 1;
			}
		}
	}
	GN_MyPrintString(((((("GENERIC DEBUG *************** " + GN_ReturnDebugName(OBJECT_SELF)) + " VP = ") + GN_ITS(GetCurrentHitPoints(OBJECT_SELF))) + "/") + GN_ITS(GetMaxHitPoints(OBJECT_SELF))));
	GN_MyPrintString("GENERIC DEBUG *************** Healing Not Used");
	return 0;
}

object GN_CheckIfInjured() {
	GN_MyPrintString("GENERIC DEBUG ***************  Starting Injury Check Function");
	if ((IsObjectPartyMember(OBJECT_SELF) || (GetRacialType(OBJECT_SELF) == 5))) {
		object oNPC = GetPartyMemberByIndex(0);
		object oPartyMember = GetPartyMemberByIndex(1);
		object object5 = GetPartyMemberByIndex(2);
		float float1 = 10.0;
		float float2 = 10.0;
		float float3 = 10.0;
		if ((GetIsObjectValid(oNPC) && (GetRacialType(oNPC) != 5))) {
			float1 = (IntToFloat(GetCurrentHitPoints(oNPC)) / IntToFloat(GetMaxHitPoints(oNPC)));
		}
		if ((GetIsObjectValid(oPartyMember) && (GetRacialType(oNPC) != 5))) {
			float2 = (IntToFloat(GetCurrentHitPoints(oPartyMember)) / IntToFloat(GetMaxHitPoints(oPartyMember)));
		}
		if ((GetIsObjectValid(object5) && (GetRacialType(oNPC) != 5))) {
			float3 = (IntToFloat(GetCurrentHitPoints(object5)) / IntToFloat(GetMaxHitPoints(object5)));
		}
		if (((GetIsObjectValid(oNPC) && (!GetIsDead(oNPC))) && ((float1 < 0.5) && (float1 > 0.0)))) {
			GN_MyPrintString("GENERIC DEBUG ***************  Return oP0");
			return oNPC;
		}
		else {
			if (((GetIsObjectValid(oPartyMember) && (!GetIsDead(oPartyMember))) && ((float1 < 0.5) && (float1 > 0.0)))) {
				GN_MyPrintString("GENERIC DEBUG ***************  Return oP1");
				return oPartyMember;
			}
			else {
				if (((GetIsObjectValid(object5) && (!GetIsDead(object5))) && ((float1 < 0.5) && (float1 > 0.0)))) {
					GN_MyPrintString("GENERIC DEBUG ***************  Return oP2");
					return object5;
				}
			}
		}
	}
	else {
		float float10 = (IntToFloat(GetCurrentHitPoints(OBJECT_SELF)) / IntToFloat(GetMaxHitPoints(OBJECT_SELF)));
		if ((float10 < 0.5)) {
			return OBJECT_SELF;
		}
	}
	return OBJECT_INVALID;
}

int GN_RunBossAIRoutine(object objectParam1) {
	GN_MyPrintString("GENERIC DEBUG *************** Boss AI Start");
	object object1 = GN_CheckIfInjured();
	if (GetIsObjectValid(object1)) {
		if (GN_TalentMasterRoutine(GEN_TALENT_HEALING, object1)) {
			return 1;
		}
	}
	if (GN_EquipAppropriateWeapon()) {
		GN_MyPrintString("GENERIC DEBUG *************** Switching Weapons");
	}
	if ((GN_RunBossGrenadeAI() == 1)) {
		return 1;
	}
	else {
		if ((GN_RunBossAOEPowerRoutine() == 1)) {
			return 1;
		}
		else {
			if ((GN_RunBossTargetedRoutine() == 1)) {
				return 1;
			}
		}
	}
	GN_MyPrintString("GENERIC DEBUG *************** Boss AI: Fall Through");
	return GN_RunDefaultAIRoutine(OBJECT_INVALID);
}

int GN_RunMalakAIRoutine() {
	GN_MyPrintString("GENERIC DEBUG *************** Malak AI Start");
	int nGlobal = GetGlobalNumber("K_END_JEDI_LEFT");
	int int3 = GetGlobalNumber("K_END_MALAK_JEDI_USED");
	object oPC = GetFirstPC();
	int int5;
	int int6;
	int int7;
	float fDistance = GetDistanceBetween(OBJECT_SELF, oPC);
	if (((8 - nGlobal) < int3)) {
		int5 = 1;
	}
	GN_MyPrintString(("GENERIC DEBUG *************** Malak Distance to PC = " + FloatToString(GetDistanceBetween(OBJECT_SELF, oPC), 4, 4)));
	if ((fDistance > 10.0)) {
		int6 = 1;
	}
	if ((int6 == 1)) {
		GN_MyPrintString("GENERIC DEBUG *************** Clear 1480");
		ClearAllActions();
		if (((GetHasSpellEffect(8, oPC) || GetHasSpellEffect(34, oPC)) || GetHasSpellEffect(37, oPC))) {
			talent talSpell = TalentSpell(19);
			if (GetIsTalentValid(talSpell)) {
				GN_MyPrintString("GENERIC DEBUG *************** Using Breach");
				ActionUseTalentOnObject(talSpell, oPC);
			}
			int7 = 1;
		}
		else {
			if ((fDistance > 10.0)) {
				int nRandom = d3(1);
				int int14 = (-1);
				if ((nRandom == 1)) {
					int14 = 35;
				}
				else {
					if ((nRandom == 2)) {
						int14 = 49;
					}
					else {
						if ((nRandom > 2)) {
							int7 = 1;
						}
					}
				}
				if ((int14 != (-1))) {
					talent talent3 = TalentSpell(int14);
					if (GetIsTalentValid(talent3)) {
						GN_MyPrintString("GENERIC DEBUG *************** Malak Using Force Power");
						ActionUseTalentOnObject(talent3, oPC);
						return 1;
					}
				}
			}
			int7 = 1;
		}
	}
	if ((int7 == 1)) {
		GN_MyPrintString("GENERIC DEBUG *************** Malak Attacking");
		ActionAttack(oPC, 0);
		return 1;
	}
	GN_MyPrintString("GENERIC DEBUG *************** Malak AI Drop Out");
	return 0;
}

int GN_ActivateResistances() {
	int int1 = 0;
	if (((GN_GetSpawnInCondition(SW_FLAG_RESISTANCES_APPLIED) == 0) && (!IsObjectPartyMember(OBJECT_SELF)))) {
		if (((GetHitDice(GetFirstPC()) >= 15) || GN_GetSpawnInCondition(SW_FLAG_BOSS_AI))) {
			talent talSpell = TalentSpell(41);
			talent talent3 = TalentSpell(20);
			talent talent5;
			if (GetCreatureHasTalent(talent3, OBJECT_SELF)) {
				talent5 = talent3;
				int1 = 1;
			}
			else {
				if (GetCreatureHasTalent(talSpell, OBJECT_SELF)) {
					talent5 = talSpell;
					int1 = 1;
				}
			}
			if ((int1 == 1)) {
				GN_MyPrintString("GENERIC DEBUG *************** Clear 1710");
				ClearAllActions();
				ActionUseTalentOnObject(talent5, OBJECT_SELF);
			}
			GN_SetSpawnInCondition(SW_FLAG_RESISTANCES_APPLIED, 1);
		}
	}
	return int1;
}

void GN_SetSpawnInCondition(int intParam1, int intParam2) {
	SetLocalBoolean(OBJECT_SELF, intParam1, intParam2);
}

string GN_ITS(int intParam1) {
	return IntToString(intParam1);
}

int GN_ActivateForceField() {
	GN_MyPrintString("GENERIC DEBUG *************** Starting Forcefield Search");
	GN_MyPrintString(((("GENERIC DEBUG *************** Shield Boolean (" + GN_ITS(SW_FLAG_SHIELD_USED)) + ") = ") + GN_ITS(GN_GetSpawnInCondition(SW_FLAG_SHIELD_USED))));
	if (((GN_GetSpawnInCondition(SW_FLAG_SHIELD_USED) == 0) && (!IsObjectPartyMember(OBJECT_SELF)))) {
		int int4;
		int int5;
		int int6 = 0;
		talent talSpell;
		if ((GetRacialType(OBJECT_SELF) == 5)) {
			int4 = 110;
			int5 = 115;
		}
		else {
			int4 = 99;
			int5 = 107;
		}
		while (((int6 == 0) && (int4 <= int5))) {
			talSpell = TalentSpell(int4);
			if (GetCreatureHasTalent(talSpell, OBJECT_SELF)) {
				int6 = 1;
			}
			else {
				(int4++);
			}
		}
		if (GetCreatureHasTalent(talSpell, OBJECT_SELF)) {
			GN_MyPrintString("GENERIC DEBUG *************** Clear 1700");
			ClearAllActions();
			ActionUseTalentOnObject(talSpell, OBJECT_SELF);
			GN_SetSpawnInCondition(SW_FLAG_SHIELD_USED, 1);
			return 1;
		}
		else {
			GN_SetSpawnInCondition(SW_FLAG_SHIELD_USED, 1);
			return 0;
		}
	}
	return 0;
}

int GN_GetSpawnInCondition(int intParam1) {
	int nLocalBool = GetLocalBoolean(OBJECT_SELF, intParam1);
	if ((nLocalBool > 0)) {
		return 1;
	}
	return 0;
}

string GN_ReturnAIStyle(object objectParam1) {
	if ((GetNPCAIStyle(objectParam1) == 3)) {
		return "NPC_AISTYLE_AID";
	}
	else {
		if ((GetNPCAIStyle(objectParam1) == 4)) {
			return "NPC_AISTYLE_GRENADE_THROWER";
		}
		else {
			if ((GetNPCAIStyle(objectParam1) == 5)) {
				return "NPC_AISTYLE_JEDI_SUPPORT";
			}
			else {
				if ((GetNPCAIStyle(objectParam1) == 0)) {
					return "NPC_AISTYLE_DEFAULT_ATTACK";
				}
			}
		}
	}
	int nNPCStyle = GetNPCAIStyle(objectParam1);
	string string1 = IntToString(nNPCStyle);
	string1 = ("No Valid AI Set, state = " + string1);
	return string1;
}

void GN_SetLastRoundData() {
	talent talFeat;
	tPR.oLastTarget = GetLastHostileTarget(OBJECT_SELF);
	tPR.nIsLastTargetDebil = GetIsDebilitated(tPR.oLastTarget);
	tPR.nLastAction = GetLastAttackAction(OBJECT_SELF);
	if ((tPR.nLastAction == 4)) {
		tPR.nLastActionID = GetLastForcePowerUsed(OBJECT_SELF);
		tPR.nTalentSuccessCode = GetWasForcePowerSuccessful(OBJECT_SELF);
		talFeat = TalentSpell(tPR.nLastActionID);
		tPR.nLastTalentCode = GetCategoryFromTalent(talFeat);
	}
	else {
		if ((tPR.nLastAction == 3)) {
			tPR.nLastActionID = GetLastCombatFeatUsed(OBJECT_SELF);
			tPR.nTalentSuccessCode = GetLastAttackResult(OBJECT_SELF);
			talFeat = TalentFeat(tPR.nLastActionID);
			tPR.nLastTalentCode = GetCategoryFromTalent(talFeat);
		}
	}
	tPR.nLastComboIndex = GetLocalNumber(OBJECT_SELF, SW_NUMBER_COMBO_INDEX);
	tPR.nCurrentCombo = GetLocalNumber(OBJECT_SELF, SW_NUMBER_COMBO_ROUTINE);
}

string GN_ReturnDebugName(object objectParam1) {
	string string1 = ((GetName(objectParam1) + "_") + ObjectToString(objectParam1));
	return string1;
}

void GN_MyPrintString(string stringParam1) {
	if ((!ShipBuild())) {
		PrintString(stringParam1);
	}
}

void GN_DetermineCombatRound(object oIntruder) {
	GN_MyPrintString("");
	GN_MyPrintString(("GENERIC DEBUG *************** START DETERMINE COMBAT ROUND " + GN_ReturnDebugName(OBJECT_SELF)));
	GN_SetLastRoundData();
	{
		int nStyle = GetPartyAIStyle();
		int nNPCStyle = GetNPCAIStyle(OBJECT_SELF);
		GN_MyPrintString(("GENERIC DEBUG *************** AI STYLE = " + GN_ReturnAIStyle(OBJECT_SELF)));
		if (((((!GN_GetSpawnInCondition(SW_FLAG_COMMONER_BEHAVIOR)) && (!GN_GetSpawnInCondition(SW_FLAG_SPECTATOR_STATE))) && (!GN_GetSpawnInCondition(SW_FLAG_AI_OFF))) && (!GetUserActionsPending()))) {
		if (((GetPartyMemberByIndex(0) != OBJECT_SELF) && (!GetPlayerRestrictMode(OBJECT_SELF)))) {
			if (((IsObjectPartyMember(OBJECT_SELF) && (!GetPlayerRestrictMode(OBJECT_SELF))) || (!IsObjectPartyMember(OBJECT_SELF)))) {
				if ((nNPCStyle == 2)) {
					if (GetIsObjectValid(oIntruder)) {
						ClearAllActions();
						ActionAttack(oIntruder, 0);
						return;
					}
					else {
						object oNearest = GetNearestCreature(3, 1, OBJECT_SELF, 1, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF);
						if (GetIsObjectValid(oNearest)) {
							ClearAllActions();
							ActionAttack(oNearest, 0);
							return;
						}
					}
					return;
				}
				if ((GN_ActivateForceField() == 1)) {
					return;
				}
				if ((GN_ActivateResistances() == 1)) {
					return;
				}
				if ((GN_GetSpawnInCondition(SW_FLAG_MALAK_AI_ON) == 1)) {
					if ((GN_RunMalakAIRoutine() == 1)) {
						return;
					}
				}
				if ((GN_GetSpawnInCondition(SW_FLAG_BOSS_AI) == 1)) {
					if ((GN_RunBossAIRoutine(oIntruder) == 1)) {
						return;
					}
				}
				if ((nNPCStyle == 0)) {
					if ((GN_RunDefaultAIRoutine(oIntruder) == 1)) {
						return;
					}
				}
				else {
					if ((nNPCStyle == 4)) {
						if ((GN_RunGrenadeAIRoutine(oIntruder) == 1)) {
							return;
						}
					}
					else {
						if ((nNPCStyle == 5)) {
							if ((GN_RunJediSupportAIRoutine(oIntruder) == 1)) {
								return;
							}
						}
					}
				}
			}
		}
		}
		if (GN_DoPostDCRChecks()) {
			GN_MyPrintString("GENERIC DEBUG *************** DETERMINE COMBAT ROUND END");
		}
		GN_MyPrintString("GENERIC DEBUG *************** WARNING DETERMINE COMBAT ROUND FAILURE");
	}
}
