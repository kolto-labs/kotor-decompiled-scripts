// Shared routines from two early Lehon combat variants. The original include names are unknown.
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
int SW_BOSS_ATTACK_TYPE_NPC = 3;
int SW_BOSS_ATTACK_TYPE_PC = 4;
int SW_BOSS_ATTACK_ANY = 5;
int SW_BOSS_ATTACK_DROID = 6;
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
int SW_FLAG_AMBIENT_ANIMATIONS = 29;
int SW_FLAG_AMBIENT_ANIMATIONS_MOBILE = 30;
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
int GEN_TALENT_SUPRESS_FORCE = 1;
int GEN_TALENT_REMOVE_POISON = 2;
int GEN_TALENT_HEALING = 3;
int GEN_TALENT_BUFF = 4;

// Prototypes
void GN_PostString(string stringParam1, int intParam2, int intParam3, float floatParam4);
void GN_SetSpawnInCondition(int intParam1, int intParam2);
int GN_GetWayPointDirection(int intParam1, int intParam2);
void GN_WalkWayPoints();
int GN_CommonAI();
int GN_EquipAppropriateWeapon();
int GN_GetWeaponType();
int GN_GetStandardNPCCombo();
int GN_GetStandardDroidCombo();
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
int GN_CheckComboDamagingForcePower();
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
int GN_GetStandardJediCombo();
talent GN_GetComboMove();
object GN_CheckIfInjured();
int GN_TalentMasterRoutine(int intParam1, object objectParam2);
int GN_CheckNPCIsInParty(object objectParam1);
object GN_CheckIfPoisoned();
int GN_RunDefaultAIRoutine(object objectParam1);
int GN_GetSpawnInCondition(int intParam1);
void GN_SetLastRoundData();
string GN_ReturnDebugName(object objectParam1);
void GN_MyPrintString(string stringParam1);
void GN_DetermineCombatRound(object objectParam1);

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
		PrintString(("GENERIC DEBUG *************** Move to Post Marked as " + string9));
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
			ClearAllActions();
			object3 = GetWaypointByTag(string9);
			float float2 = (GetDistanceBetween2D(GetWaypointByTag(string9), OBJECT_SELF) / 1.5);
			if ((float2 < 30.0)) {
				float2 = 30.0;
			}
			ActionForceMoveToObject(object3, GN_GetSpawnInCondition(SW_FLAG_WAYPOINT_WALK_RUN), 2.5, 200.0);
			SetLocalNumber(OBJECT_SELF, WALKWAYS_CURRENT_POSITION, nLocal);
			int nRandom;
			if (GN_GetSpawnInCondition(SW_FLAG_WAYPOINT_WALK_STOP)) {
				nRandom = d3(1);
				ActionWait(IntToFloat(nRandom));
			}
			else {
				if (GN_GetSpawnInCondition(SW_FLAG_WAYPOINT_WALK_STOP_LONG)) {
					nRandom = (d6(1) + 6);
					ActionWait(IntToFloat(nRandom));
				}
				else {
					if (GN_GetSpawnInCondition(SW_FLAG_WAYPOINT_WALK_STOP_RANDOM)) {
						nRandom = d12(1);
						ActionWait(IntToFloat(nRandom));
					}
				}
			}
			if ((string2 != "UNKNOWN")) {
				ActionDoCommand(GN_WalkWayPoints());
			}
		}
	}
}

int GN_CommonAI() {
	object oNearest = GetNearestCreature(3, 1, OBJECT_SELF, 1, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF);
	object object3;
	int int1 = 1;
	int int2 = 1;
	object object4 = GetNearestCreature(3, 2, OBJECT_SELF, 1, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF);
	while ((GetIsObjectValid(object4) && (int1 == 1))) {
		if ((((GetStandardFaction(object4) == 1) || (GetStandardFaction(object4) == 3)) || (GetStandardFaction(object4) == 6))) {
			object3 = object4;
			int1 = 0;
		}
		else {
			(int2++);
			object4 = GetNearestCreature(3, 2, OBJECT_SELF, int2, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF);
		}
	}
	if (GetIsObjectValid(oNearest)) {
		ClearAllActions();
		ActionMoveAwayFromObject(oNearest, 1, 20.0);
		return 1;
	}
	else {
		if (GetIsObjectValid(object3)) {
			ClearAllActions();
			ActionMoveAwayFromObject(object3, 1, 20.0);
			return 1;
		}
	}
	return 0;
}

int GN_EquipAppropriateWeapon() {
	object oInvItem;
	if (((((GetIsObjectValid(GetAttackTarget(OBJECT_SELF)) && (GetDistanceBetween(GetAttackTarget(OBJECT_SELF), OBJECT_SELF) <= 4.0)) && (GN_GetWeaponType() != 1)) && (GetRacialType(OBJECT_SELF) == 6)) && (!IsObjectPartyMember(OBJECT_SELF)))) {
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
		if ((((((((GN_GetWeaponType() != 2) && (GetLevelByClass(4, OBJECT_SELF) == 0)) && (GetLevelByClass(3, OBJECT_SELF) == 0)) && (GetLevelByClass(5, OBJECT_SELF) == 0)) && GetIsObjectValid(GetAttackTarget(OBJECT_SELF))) && (GetDistanceBetween(GetAttemptedAttackTarget(), OBJECT_SELF) > 4.0)) && (!IsObjectPartyMember(OBJECT_SELF)))) {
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

int GN_GetWeaponType() {
	object oRWeapItem = GetItemInSlot(4, OBJECT_SELF);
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

int GN_GetStandardNPCCombo() {
	int int1;
	int nRandom = d4(1);
	if ((GN_GetWeaponType() != 0)) {
		while ((int1 == 0)) {
			if ((GN_GetWeaponType() == 1)) {
				if ((nRandom == 1)) {
					(nRandom == SW_COMBO_MELEE_AGGRESSIVE);
				}
				else {
					if ((nRandom == 2)) {
						(nRandom == SW_COMBO_MELEE_CAUTIOUS);
					}
					else {
						if ((nRandom == 3)) {
							(nRandom == SW_COMBO_MELEE_DISCIPLINED);
						}
						else {
							if ((nRandom == 4)) {
								(nRandom == SW_COMBO_MELEE_FEROCIOUS);
							}
						}
					}
				}
			}
			else {
				if ((GN_GetWeaponType() == 2)) {
					if ((nRandom == 1)) {
						(nRandom == SW_COMBO_RANGED_AGGRESSIVE);
					}
					else {
						if ((nRandom == 2)) {
							(nRandom == SW_COMBO_RANGED_CAUTIOUS);
						}
						else {
							if ((nRandom == 3)) {
								(nRandom == SW_COMBO_RANGED_DISCIPLINED);
							}
							else {
								if ((nRandom == 4)) {
									(nRandom == SW_COMBO_RANGED_FEROCIOUS);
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

int GN_GetStandardDroidCombo() {
	int int1;
	int nRandom = d6(1);
	while ((int1 == 0)) {
		if ((nRandom == 1)) {
			(nRandom == SW_COMBO_RANGED_AGGRESSIVE);
		}
		else {
			if ((nRandom == 2)) {
				(nRandom == SW_COMBO_RANGED_CAUTIOUS);
			}
			else {
				if ((nRandom == 3)) {
					(nRandom == SW_COMBO_RANGED_DISCIPLINED);
				}
				else {
					if ((nRandom == 4)) {
						(nRandom == SW_COMBO_RANGED_FEROCIOUS);
					}
					else {
						if ((nRandom == 5)) {
							(nRandom == SW_COMBO_DROID_UTILITIES);
						}
						else {
							if ((nRandom == 6)) {
								(nRandom == SW_COMBO_DROID_UTILITIES_2);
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
	if (GetIsTalentValid(talBest)) {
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
	if (GetIsTalentValid(talBest)) {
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
	int nLocal = GetLocalNumber(OBJECT_SELF, SW_BOSS_ATTACK_TYPE_PC);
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
																													talFeat = GetCreatureTalentRandom(65521, OBJECT_SELF, 0);
																												}
																											}
																											else {
																												if ((intParam1 == SW_COMBO_DROID_UTILITIES_2)) {
																													if ((nLocal == 1)) {
																														talFeat = GetCreatureTalentRandom(65521, OBJECT_SELF, 0);
																													}
																													if ((nLocal == 2)) {
																														nTalent = GN_GetSeriesRangedFeat();
																														int4 = 1;
																													}
																													if ((nLocal == 3)) {
																														talFeat = GetCreatureTalentRandom(65521, OBJECT_SELF, 0);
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
	SetLocalNumber(OBJECT_SELF, SW_BOSS_ATTACK_TYPE_PC, nLocal);
	if ((!GetIsTalentValid(talFeat))) {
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
	if (GetIsTalentValid(talFeat)) {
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

int GN_CheckComboDamagingForcePower() {
	if (((((((((((GetHasSpell(116, OBJECT_SELF) || GetHasSpell(117, OBJECT_SELF)) || GetHasSpell(118, OBJECT_SELF)) || GetHasSpell(119, OBJECT_SELF)) || GetHasSpell(120, OBJECT_SELF)) || GetHasSpell(121, OBJECT_SELF)) || GetHasSpell(121, OBJECT_SELF)) || GetHasSpell(122, OBJECT_SELF)) || GetHasSpell(123, OBJECT_SELF)) || GetHasSpell(124, OBJECT_SELF)) || GetHasSpell(125, OBJECT_SELF))) {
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
	talent talRandom;
	talent talent2;
	if ((((intParam1 == SW_COMBO_MELEE_FEROCIOUS) || (intParam1 == SW_COMBO_MELEE_AGGRESSIVE)) || (intParam1 == SW_COMBO_MELEE_DISCIPLINED))) {
		talRandom = GetCreatureTalentRandom(4356, OBJECT_SELF, 0);
		if (GetIsTalentValid(talRandom)) {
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
						if (GetIsTalentValid(talRandom)) {
							return 1;
						}
					}
					else {
						if ((intParam1 == SW_COMBO_BUFF_DEBILITATE)) {
							talRandom = GetCreatureTalentRandom(63743, OBJECT_SELF, 0);
							talent2 = GetCreatureTalentRandom(62207, OBJECT_SELF, 0);
							if ((GetIsTalentValid(talRandom) && GetIsTalentValid(talent2))) {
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
																								if ((intParam1 == SW_COMBO_DROID_UTILITIES)) {
																									if (GN_CheckComboDamagingForcePower()) {
																										return 1;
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
	return 0;
}

int GN_GetStandardJediCombo() {
	int int1;
	int int2 = (Random(23) + 1);
	while ((int1 == 0)) {
		if (((int2 == 1) || (int2 == 2))) {
			return SW_COMBO_MELEE_FEROCIOUS;
		}
		else {
			if (((int2 == 3) || (int2 == 4))) {
				return SW_COMBO_MELEE_AGGRESSIVE;
			}
			else {
				if (((int2 == 5) || (int2 == 6))) {
					return SW_COMBO_MELEE_DISCIPLINED;
				}
				else {
					if ((((int2 == 7) || (int2 == 8)) || (int2 == 9))) {
						return SW_COMBO_MELEE_CAUTIOUS;
					}
					else {
						if (((int2 >= 10) || (int2 <= 24))) {
							int2 = (int2 + 3);
						}
					}
				}
			}
		}
		int1 = GN_GetIsComboValid(int2);
		if ((int1 == 0)) {
			int2 = (Random(23) + 1);
		}
	}
	return int2;
}

talent GN_GetComboMove() {
	int nRandom;
	int int2;
	talent talent1;
	int nNPCStyle = GetNPCAIStyle(OBJECT_SELF);
	GN_MyPrintString("GENERIC DEBUG *************** Starting GetComboMove");
	if ((nNPCStyle == 0)) {
		if (((tPR.nLastComboIndex == 4) || (tPR.nLastComboIndex == 0))) {
			SetLocalNumber(OBJECT_SELF, SW_BOSS_ATTACK_TYPE_PC, 0);
			SetLocalNumber(OBJECT_SELF, SW_BOSS_ATTACK_TYPE_NPC, 0);
			nRandom = d6(1);
			if ((nRandom > 0)) {
				if ((((GetLevelByClass(4, OBJECT_SELF) > 0) || (GetLevelByClass(3, OBJECT_SELF) > 0)) || (GetLevelByClass(5, OBJECT_SELF) > 0))) {
					int2 = GN_GetStandardJediCombo();
					GN_MyPrintString(("GENERIC DEBUG *************** Starting Jedi Combo " + GN_FetchComboString(int2)));
					SetLocalNumber(OBJECT_SELF, SW_BOSS_ATTACK_TYPE_PC, 1);
					SetLocalNumber(OBJECT_SELF, SW_BOSS_ATTACK_TYPE_NPC, int2);
					return GN_GetNextTalentInCombo(int2);
				}
				else {
					if (((GetLevelByClass(6, OBJECT_SELF) > 0) || (GetLevelByClass(7, OBJECT_SELF) > 0))) {
						int2 = GN_GetStandardDroidCombo();
						GN_MyPrintString(("GENERIC DEBUG *************** Starting Droid Combo " + GN_FetchComboString(int2)));
						SetLocalNumber(OBJECT_SELF, SW_BOSS_ATTACK_TYPE_PC, 1);
						SetLocalNumber(OBJECT_SELF, SW_BOSS_ATTACK_TYPE_NPC, int2);
						return GN_GetNextTalentInCombo(int2);
					}
					else {
						int2 = GN_GetStandardNPCCombo();
						GN_MyPrintString(("GENERIC DEBUG *************** Starting NPC Combo " + GN_FetchComboString(int2)));
						SetLocalNumber(OBJECT_SELF, SW_BOSS_ATTACK_TYPE_PC, 1);
						SetLocalNumber(OBJECT_SELF, SW_BOSS_ATTACK_TYPE_NPC, int2);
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
	}
	else {
		if ((nNPCStyle == 4)) {
		}
		else {
			if ((nNPCStyle == 5)) {
			}
			else {
				if ((nNPCStyle == 2)) {
				}
				else {
					if ((nNPCStyle == 1)) {
					}
				}
			}
		}
	}
	GN_MyPrintString("GENERIC DEBUG *************** HOLY CRAP YOU ARE STUPID");
	return talent1;
}

object GN_CheckIfInjured() {
	if ((GN_CheckNPCIsInParty(OBJECT_SELF) > 0)) {
		float float1 = (IntToFloat(GetCurrentHitPoints(GetPartyMemberByIndex(0))) / IntToFloat(GetMaxHitPoints(GetPartyMemberByIndex(0))));
		float float4 = (IntToFloat(GetCurrentHitPoints(GetPartyMemberByIndex(1))) / IntToFloat(GetMaxHitPoints(GetPartyMemberByIndex(1))));
		float float7 = (IntToFloat(GetCurrentHitPoints(GetPartyMemberByIndex(2))) / IntToFloat(GetMaxHitPoints(GetPartyMemberByIndex(1))));
		if ((float1 > float4)) {
			if ((float1 > float7)) {
				if ((float1 < 0.5)) {
					return GetPartyMemberByIndex(0);
				}
			}
		}
		else {
			if ((float4 > float7)) {
				if ((float4 < 0.5)) {
					return GetPartyMemberByIndex(1);
				}
			}
			else {
				if ((float7 < 0.5)) {
					return GetPartyMemberByIndex(2);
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

int GN_TalentMasterRoutine(int intParam1, object objectParam2) {
	if (GetIsObjectValid(objectParam2)) {
		int int2;
		if ((intParam1 == GEN_TALENT_SUPRESS_FORCE)) {
			int2 = 61473;
		}
		else {
			if ((intParam1 == GEN_TALENT_REMOVE_POISON)) {
				int2 = 4175;
			}
			else {
				if ((intParam1 == GEN_TALENT_HEALING)) {
					int2 = 5135;
				}
				else {
					if ((intParam1 == GEN_TALENT_BUFF)) {
						int2 = 6159;
					}
				}
			}
		}
		talent talBest = GetCreatureTalentBest(int2, 20, OBJECT_SELF, 0, 0xFFFFFFFF, 0xFFFFFFFF);
		if ((GetIsTalentValid(talBest) && (!GetHasSpellEffect(GetIdFromTalent(talBest), OBJECT_SELF)))) {
			if (GetIsObjectValid(objectParam2)) {
				ClearAllActions();
				GN_MyPrintString("GENERIC DEBUG *************** Clear 739");
				GN_MyPrintString(((("GENERIC DEBUG *************** Target = " + GetName(objectParam2)) + " Talent Code = ") + IntToString(int2)));
				ActionUseTalentOnObject(talBest, objectParam2);
				return 1;
			}
		}
	}
	return 0;
}

int GN_CheckNPCIsInParty(object objectParam1) {
	if ((GetPartyMemberByIndex(0) == objectParam1)) {
		return 1;
	}
	else {
		if ((GetPartyMemberByIndex(1) == objectParam1)) {
			return 2;
		}
		else {
			if ((GetPartyMemberByIndex(2) == objectParam1)) {
				return 3;
			}
		}
	}
	return 0;
}

object GN_CheckIfPoisoned() {
	effect efNext;
	if ((GN_CheckNPCIsInParty(OBJECT_SELF) > 0)) {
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
	return OBJECT_INVALID;
}

int GN_GetSpawnInCondition(int intParam1) {
	int nLocalBool = GetLocalBoolean(OBJECT_SELF, intParam1);
	if ((nLocalBool > 0)) {
		return 1;
	}
	return 0;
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
	tPR.nLastCombo = GetLocalNumber(OBJECT_SELF, SW_BOSS_ATTACK_ANY);
	tPR.nLastComboIndex = GetLocalNumber(OBJECT_SELF, SW_BOSS_ATTACK_TYPE_PC);
	tPR.nCurrentCombo = GetLocalNumber(OBJECT_SELF, SW_BOSS_ATTACK_TYPE_NPC);
}

string GN_ReturnDebugName(object objectParam1) {
	string string1 = ((GetName(objectParam1) + "_") + ObjectToString(objectParam1));
	return string1;
}

void GN_MyPrintString(string stringParam1) {
	PrintString(stringParam1);
}
