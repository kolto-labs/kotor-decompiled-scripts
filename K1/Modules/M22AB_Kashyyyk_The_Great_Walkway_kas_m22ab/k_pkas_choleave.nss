#include "k_inc_utility"
#include "k_inc_generic"
#include "k_inc_kas"

void main() {
	int int1 = GetUserDefinedEventNumber();
	if (int1 == 1001) {
		object oKas22_wookf_trig = GetObjectByTag("kas22_wookf_trig", 0);
		if (((GetChorrawlFightLocal(OBJECT_SELF) == 1) && (GetObjectSeen(GetNearestCreature(3, 1, OBJECT_SELF, 1, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF), OBJECT_SELF) == 0)) && (GetIsObjectValid(oKas22_wookf_trig) == FALSE)) {
			object oNearestKas24aa_kas22ab = GetNearestObjectByTag("kas24aa_kas22ab", OBJECT_SELF, 1);
			ClearAllActions();
			CancelCombat(OBJECT_SELF);
			ActionMoveToObject(oNearestKas24aa_kas22ab, 1, 1.0);
			ActionDoCommand(DestroyObject(OBJECT_SELF, 0.0, 0, 0.0));
			SetCommandable(0, OBJECT_SELF);
		}
	}
	else {
		if (int1 == 1002) {
		}
		else {
			if (int1 == 1003) {
			}
			else {
				if (int1 == 1004) {
				}
				else {
					if (int1 == 1005) {
					}
					else {
						if (int1 == 1006) {
						}
						else {
							if (int1 == 1007) {
							}
							else {
								if (int1 == 1008) {
								}
								else {
									if (int1 == 1009) {
									}
									else {
										if (int1 == 1010) {
										}
										else {
											if (int1 == HOSTILE_RETREAT) {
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
