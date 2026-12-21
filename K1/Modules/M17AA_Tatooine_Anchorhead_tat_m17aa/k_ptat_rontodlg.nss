#include "k_inc_tat_dialog"

void main() {
	int nShoutIndex = GetListenPatternNumber();
	if ((!GN_GetSpawnInCondition(SW_FLAG_AI_OFF))) {
		object oSpeaker = GetLastSpeaker();
		object oNearest;
		object oLastActor = GetLastHostileActor(oSpeaker);
		if ((((!GetIsObjectValid(oLastActor)) || GetIsDead(oLastActor)) || (!GetObjectSeen(oLastActor, oSpeaker)))) {
			if (GetCommandable(OBJECT_SELF)) {
				if ((nShoutIndex == (-1))) {
					ClearAllActions();
					PlaySound("c_ronto_bat1");
					ActionPlayAnimation(108, 1.0, 0.0);
				}
				else {
					if (((((nShoutIndex != (-1)) && GetIsObjectValid(oSpeaker)) && (!GetIsPC(oSpeaker))) && GetIsFriend(oSpeaker, OBJECT_SELF))) {
						if ((nShoutIndex >= 1)) {
							oNearest = GetLastHostileActor(oSpeaker);
							if ((!GetIsObjectValid(oNearest))) {
								oNearest = GetAttemptedAttackTarget();
								if ((!GetIsObjectValid(oNearest))) {
									oNearest = GetAttemptedSpellTarget();
									if ((!GetIsObjectValid(oNearest))) {
										oNearest = GetNearestCreature(3, 1, OBJECT_SELF, 1, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF);
										if ((!GetIsObjectValid(oNearest))) {
											GN_MyPrintString("GENERIC DEBUG *************** No Intruder Object For Shout");
											oNearest = OBJECT_INVALID;
										}
									}
								}
							}
						}
						GN_RespondToShout(oSpeaker, nShoutIndex, oNearest);
					}
				}
			}
		}
	}
	if ((nShoutIndex == (-1))) {
		ExecuteScript("k_def_dialbool", OBJECT_SELF, nShoutIndex);
	}
	if (GN_GetSpawnInCondition(SW_FLAG_EVENT_ON_DIALOGUE)) {
		SignalEvent(OBJECT_SELF, EventUserDefined(1004));
	}
}
