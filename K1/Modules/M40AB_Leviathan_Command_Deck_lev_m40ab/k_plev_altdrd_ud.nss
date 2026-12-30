#include "k_inc_generic_v1"
#include "k_inc_utility"

void sub1(object objectParam1) {
	ClearAllActions();
	ActionPlayAnimation(20, 1.0, (-1.0));
	GN_SetSpawnInCondition(SW_FLAG_EVENT_ON_HEARTBEAT, 0);
}

void main() {
	int int1 = GetUserDefinedEventNumber();
	if (int1 == 1001) {
		sub1(OBJECT_SELF);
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
											if (int1 == 2000) {
												GN_SetSpawnInCondition(SW_FLAG_EVENT_ON_HEARTBEAT, 0);
												ChangeToStandardFaction(OBJECT_SELF, 2);
												ClearAllActions();
												GN_DetermineCombatRound(OBJECT_INVALID);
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
