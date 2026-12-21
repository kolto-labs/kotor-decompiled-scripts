// Reconstructed early generic declarations shared by Lehon and the mystery box.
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
int	SW_FLAG_WAYPOINT_WALK_ONCE	=	34;
int	SW_FLAG_WAYPOINT_WALK_CIRCULAR	=	35;
int	SW_FLAG_WAYPOINT_WALK_PATH	=	36;
int	SW_FLAG_WAYPOINT_WALK_STOP	=	37;
int	SW_FLAG_WAYPOINT_WALK_RANDOM	=	38;
int SW_FLAG_WAYPOINT_WALK_RUN    =   39;
int SW_FLAG_WAYPOINT_DIRECTION = 41;
int SW_FLAG_WAYPOINT_DEACTIVATE = 42;
int SW_FLAG_WAYPOINT_WALK_STOP_LONG = 46;
int SW_FLAG_WAYPOINT_WALK_STOP_RANDOM = 47;

struct tLastRound
{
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

struct tLastRound tPR;

int AMBIENT_PRESENCE_DAY_ONLY = 1;
int AMBIENT_PRESENCE_NIGHT_ONLY = 2;
int AMBIENT_PRESENCE_ALWAYS_PRESENT = 3;
int SW_FLAG_EVENT_ON_PERCEPTION =   20;
int SW_FLAG_EVENT_ON_ATTACKED   =   21;
int SW_FLAG_EVENT_ON_DAMAGED    =   22;
int SW_FLAG_EVENT_ON_FORCE_AFFECTED = 23;
int SW_FLAG_EVENT_ON_DISTURBED = 24;
int SW_FLAG_EVENT_ON_COMBAT_ROUND_END = 25;
int SW_FLAG_EVENT_ON_DIALOGUE    = 26;
int SW_FLAG_EVENT_ON_DEATH       = 27;
int SW_FLAG_EVENT_ON_HEARTBEAT   = 28;
int	SW_FLAG_AMBIENT_ANIMATIONS	=	29;
int	SW_FLAG_AMBIENT_ANIMATIONS_MOBILE =	30;
int SW_FLAG_FAST_BUFF            = 31;
int SW_FLAG_ASC_IS_BUSY          = 32;
int SW_FLAG_ASC_AGGRESSIVE_MODE  = 33;
int SW_FLAG_AMBIENT_DAY_ONLY     = 40;
int SW_FLAG_AMBIENT_NIGHT_ONLY   = 43;
int SW_FLAG_EVENT_ON_SPELL_CAST_AT = 44;
int SW_FLAG_EVENT_ON_BLOCKED     = 45;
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
int SW_FLAG_COMMONER_BEHAVIOR    = 60;
int SW_FLAG_SPECTATOR_STATE      = 61;
int SW_FLAG_AI_OFF               = 62;
int SW_CANDEROUS_COMBAT_REGEN    = 63;
int GEN_TALENT_SUPRESS_FORCE = 1;
int GEN_TALENT_REMOVE_POISON = 2;
int GEN_TALENT_HEALING       = 3;
int GEN_TALENT_BUFF          = 4;

void GN_SetSpawnInCondition(int nFlag, int nState = TRUE);
int GN_GetSpawnInCondition(int nFlag);
int GN_GetWayPointDirection(int nEndArray, int nCurrentPosition);
void GN_SetUpWayPoints();
void GN_SetWalkWayPointsSeries(int nSeriesNumber);
void GN_SetListeningPatterns();
void GN_SetDayNightPresence(int nPresenceSetting);

void GN_SetSpawnInCondition(int nFlag, int nState = TRUE)
{
    //WK_MyPrintString("GENERIC DEBUG *************** Setting Local Number (" + IntToString(nFlag) + ") = " + IntToString(nState));
    SetLocalBoolean(OBJECT_SELF, nFlag, nState);
}

int GN_GetSpawnInCondition(int nFlag)
{
    int nLocal = GetLocalBoolean(OBJECT_SELF, nFlag);
    if(nLocal > 0)
    {
        return TRUE;
    }
    return FALSE;
}

int GN_GetWayPointDirection(int nEndArray, int nCurrentPosition)
{
    int nDirection;
    int nFlag = GN_GetSpawnInCondition(SW_FLAG_WAYPOINT_DIRECTION);
    if(nEndArray == nCurrentPosition && nFlag == FALSE)
    {
        nDirection = -1;
        GN_SetSpawnInCondition(SW_FLAG_WAYPOINT_DIRECTION, TRUE);
    }
    else if(nCurrentPosition == 1 && nFlag == TRUE)
    {
        nDirection = 1;
        GN_SetSpawnInCondition(SW_FLAG_WAYPOINT_DIRECTION, FALSE);
    }
    else if(nFlag == FALSE)
    {
        nDirection = 1;
    }
    else if(nFlag == TRUE)
    {
        nDirection = -1;
    }

    return nDirection;
}

void GN_SetUpWayPoints()
{
	string sString;
	int nSeries = GetLocalNumber(OBJECT_SELF, WALKWAYS_SERIES_NUMBER);
	if ((nSeries > 0)) {
		string sSeriesWay;
		if ((nSeries < 10)) {
			sSeriesWay = ("0" + IntToString(nSeries));
		}
		else {
			sSeriesWay = IntToString(nSeries);
		}
		sString = ("WP_" + sSeriesWay);
	}
	else {
		sString = ("WP_" + GetTag(OBJECT_SELF));
	}
	int nCnt = 1;
	string sTest = (sString + "_01");
	object oWay = GetWaypointByTag(sTest);
	while (GetIsObjectValid(oWay)) {
		(nCnt++);
		if ((nCnt < 10)) {
			sTest = ((sString + "_0") + IntToString(nCnt));
		}
		else {
			sTest = ((sString + "_") + IntToString(nCnt));
		}
		oWay = GetWaypointByTag(sTest);
	}
	nCnt = (nCnt - 1);
	if ((nCnt > 0)) {
		SetLocalNumber(OBJECT_SELF, WALKWAYS_END_POINT, nCnt);
	}
}


void GN_SetWalkWayPointsSeries(int nSeriesNumber)
{
    SetLocalNumber(OBJECT_SELF, WALKWAYS_SERIES_NUMBER, nSeriesNumber);
}

void GN_SetListeningPatterns()
{
    SetListening(OBJECT_SELF, TRUE);
    SetListenPattern(OBJECT_SELF, "GEN_I_WAS_ATTACKED", 1);
    SetListenPattern(OBJECT_SELF, "GEN_I_AM_DEAD", 3);
    SetListenPattern(OBJECT_SELF, "GEN_CALL_TO_ARMS", 6);
    if(GetHasSpell(FORCE_POWER_SUPRESS_FORCE) || GetHasSpell(FORCE_POWER_FORCE_BREACH))
    {
        SetListenPattern(OBJECT_SELF, "GEN_SUPRESS_FORCE", 9);
    }
    SetListenPattern(OBJECT_SELF, "GEN_GRENADE_TOSSED", 12);
    SetListenPattern(OBJECT_SELF, "GEN_I_SEE_AN_ENEMY", 15);

    GN_SetUpWayPoints();
}

void GN_SetDayNightPresence(int nPresenceSetting)
{
    if (nPresenceSetting == 1)
    {
        GN_SetSpawnInCondition(SW_FLAG_AMBIENT_DAY_ONLY, TRUE);
        GN_SetSpawnInCondition(SW_FLAG_AMBIENT_NIGHT_ONLY, FALSE);
    }
    else if (nPresenceSetting == 2)
    {
        GN_SetSpawnInCondition(SW_FLAG_AMBIENT_DAY_ONLY, FALSE);
        GN_SetSpawnInCondition(SW_FLAG_AMBIENT_NIGHT_ONLY, TRUE);
    }
    else if (nPresenceSetting == 3)
    {
        GN_SetSpawnInCondition(SW_FLAG_AMBIENT_DAY_ONLY, TRUE);
        GN_SetSpawnInCondition(SW_FLAG_AMBIENT_NIGHT_ONLY, TRUE);
    }
}
