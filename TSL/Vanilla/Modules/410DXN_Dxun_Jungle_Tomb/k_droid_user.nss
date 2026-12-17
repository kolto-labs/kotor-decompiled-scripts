#include "k_inc_generic"
#include "k_inc_utility"

void main() {
	int nUser = GetUserDefinedEventNumber();
	if ((nUser == 1001)) {
		if ((GetLocalBoolean(GetObjectByTag("power_gen", 0), 20) && (!GetLocalBoolean(OBJECT_SELF, 20)))) {
			SetLocalBoolean(OBJECT_SELF, 20, 1);
			ChangeToStandardFaction(OBJECT_SELF, 5);
			GN_SetSpawnInCondition(SW_FLAG_WAYPOINT_DEACTIVATE, 1);
			PlayAnimation(10270, 1.0, (-1.0));
		}
		if (((GetLocalBoolean(GetObjectByTag("sec_terminal", 0), 20) && (!GetLocalBoolean(OBJECT_SELF, 21))) && (!GetLocalBoolean(OBJECT_SELF, 20)))) {
			SetLocalBoolean(OBJECT_SELF, 21, 1);
			ChangeToStandardFaction(OBJECT_SELF, 3);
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
											if ((nUser == 1011)) {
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
}
