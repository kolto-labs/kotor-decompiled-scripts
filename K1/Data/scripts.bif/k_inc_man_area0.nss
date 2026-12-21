// Reconstructed early Hrakert Station helpers. The original include name is unknown.

int WALKWAYS_CURRENT_POSITION = 0;
int WALKWAYS_END_POINT = 1;
int WALKWAYS_SERIES_NUMBER = 2;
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
int SW_FLAG_WAYPOINT_WALK_ONCE = 34;
int SW_FLAG_WAYPOINT_WALK_CIRCULAR = 35;
int SW_FLAG_WAYPOINT_WALK_PATH = 36;
int SW_FLAG_WAYPOINT_WALK_STOP = 37;
int SW_FLAG_WAYPOINT_WALK_RANDOM = 38;
int SW_FLAG_WAYPOINT_WALK_RUN = 39;
int SW_FLAG_AMBIENT_DAY_ONLY = 40;
int SW_FLAG_WAYPOINT_DIRECTION = 41;
int SW_FLAG_WAYPOINT_DEACTIVATE = 42;
int SW_FLAG_AMBIENT_NIGHT_ONLY = 43;
int SW_FLAG_EVENT_ON_SPELL_CAST_AT = 44;
int SW_FLAG_EVENT_ON_BLOCKED = 45;
int SW_FLAG_WAYPOINT_WALK_STOP_LONG = 46;
int SW_FLAG_WAYPOINT_WALK_STOP_RANDOM = 47;
int SW_FLAG_ON_DIALOGUE_COMPUTER = 48;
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
int SHIP_TAKEOFF_CUTSCENE = 1;
int SHIP_LANDING_CUTSCENE = 2;

// Prototypes
void RemoveSuits();
void UT_SetPlotBooleanFlag(object oTarget, int nFlag, int nState);
int UT_GetPlotBooleanFlag(object oTarget, int nFlag);

void RemoveSuits() {
	int nDisguise = EFFECT_TYPE_DISGUISE;
	object oNPC;
	effect eEffect;
	int nPartyCount = GetPartyMemberCount();
	int nPartyIndex = 0;
	while ((nPartyIndex < nPartyCount)) {
		oNPC = GetPartyMemberByIndex(nPartyIndex);
		eEffect = GetFirstEffect(oNPC);
		while (GetIsEffectValid(eEffect)) {
			if ((GetEffectType(eEffect) == nDisguise)) {
				RemoveEffect(oNPC, eEffect);
			}
			eEffect = GetNextEffect(oNPC);
		}
		(nPartyIndex++);
	}
}

void UT_SetPlotBooleanFlag(object oTarget, int nFlag, int nState) {
	if ((((nFlag >= 0) && (nFlag <= 9)) && GetIsObjectValid(oTarget))) {
		if (((nState == 1) || (nState == 0))) {
			SetLocalBoolean(oTarget, nFlag, nState);
		}
	}
}

int UT_GetPlotBooleanFlag(object oTarget, int nFlag) {
	int nLocalBool;
	if ((((nFlag >= 0) && (nFlag <= 9)) && GetIsObjectValid(oTarget))) {
		nLocalBool = GetLocalBoolean(oTarget, nFlag);
		if ((nLocalBool > 0)) {
			return 1;
		}
	}
	return 0;
}
