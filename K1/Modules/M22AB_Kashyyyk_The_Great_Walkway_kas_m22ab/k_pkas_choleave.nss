#include "k_inc_kas"

void main() {
	int nUser = GetUserDefinedEventNumber();
	if ((nUser == 1001)) {
		object oKas22_wookf_trig = GetObjectByTag("kas22_wookf_trig", 0);
		if ((((GetChorrawlFightLocal(OBJECT_SELF) == 1) && (GetObjectSeen(GetNearestCreature(3, 1, OBJECT_SELF, 1, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF), OBJECT_SELF) == 0)) && (GetIsObjectValid(oKas22_wookf_trig) == 0))) {
			object oNearestKas24aa_kas22ab = GetNearestObjectByTag("kas24aa_kas22ab", OBJECT_SELF, 1);
			ClearAllActions();
			CancelCombat(OBJECT_SELF);
			ActionMoveToObject(oNearestKas24aa_kas22ab, 1, 1.0);
			ActionDoCommand(DestroyObject(OBJECT_SELF, 0.0, 0, 0.0));
			SetCommandable(0, OBJECT_SELF);
		}
	}
	else {
		if ((nUser == 1002)) {
		}
		else {
			if ((nUser == 1003)) {
			}
			else {
				if ((nUser == 1004)) {
				}
				else {
					if ((nUser == 1005)) {
					}
					else {
						if ((nUser == 1006)) {
						}
						else {
							if ((nUser == 1007)) {
							}
							else {
								if ((nUser == 1008)) {
								}
								else {
									if ((nUser == 1009)) {
									}
									else {
										if ((nUser == 1010)) {
										}
										else {
											if ((nUser == HOSTILE_RETREAT)) {
												UT_ReturnToBase("wp_homebase");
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
