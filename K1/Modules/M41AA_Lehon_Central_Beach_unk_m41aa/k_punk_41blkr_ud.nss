#include "k_inc_gen_leh"
#include "k_inc_util_old"

int sub2(int intParam1) {
	if ((intParam1 == 6)) {
		return 0;
	}
	if ((intParam1 == 7)) {
		return 1;
	}
	if ((intParam1 == 9)) {
		return 1;
	}
	if ((intParam1 == 10)) {
		return 0;
	}
	if ((intParam1 == 11)) {
		return 1;
	}
	if ((intParam1 == 14)) {
		return 1;
	}
	if ((intParam1 == 15)) {
		return 1;
	}
	if ((intParam1 == 13)) {
		return 0;
	}
	if ((intParam1 == 12)) {
		return 0;
	}
	if ((intParam1 == 47)) {
		return 0;
	}
	if ((intParam1 == 16)) {
		return 1;
	}
	if ((intParam1 == 17)) {
		return 0;
	}
	if ((intParam1 == 18)) {
		return 0;
	}
	if ((intParam1 == 19)) {
		return 0;
	}
	if ((intParam1 == 20)) {
		return 0;
	}
	if ((intParam1 == 21)) {
		return 0;
	}
	if ((intParam1 == 3)) {
		return 0;
	}
	if ((intParam1 == 22)) {
		return 1;
	}
	if ((intParam1 == 23)) {
		return 0;
	}
	if ((intParam1 == 24)) {
		return 0;
	}
	if ((intParam1 == 25)) {
		return 1;
	}
	if ((intParam1 == 26)) {
		return 0;
	}
	if ((intParam1 == 27)) {
		return 0;
	}
	if ((intParam1 == 29)) {
		return 0;
	}
	if ((intParam1 == 30)) {
		return 1;
	}
	if ((intParam1 == 31)) {
		return 1;
	}
	if ((intParam1 == 32)) {
		return 1;
	}
	if ((intParam1 == 34)) {
		return 0;
	}
	if ((intParam1 == 49)) {
		return 0;
	}
	if ((intParam1 == 4)) {
		return 0;
	}
	if ((intParam1 == 35)) {
		return 1;
	}
	if ((intParam1 == 1)) {
		return 0;
	}
	if ((intParam1 == 2)) {
		return 0;
	}
	if ((intParam1 == 36)) {
		return 0;
	}
	if ((intParam1 == 38)) {
		return 0;
	}
	if ((intParam1 == 39)) {
		return 0;
	}
	if ((intParam1 == 5)) {
		return 0;
	}
	if ((intParam1 == 40)) {
		return 0;
	}
	if ((intParam1 == 41)) {
		return 0;
	}
	if ((intParam1 == 42)) {
		return 0;
	}
	if ((intParam1 == 43)) {
		return 1;
	}
	if ((intParam1 == 44)) {
		return 0;
	}
	if ((intParam1 == 45)) {
		return 0;
	}
	if ((intParam1 == 8)) {
		return 0;
	}
	if ((intParam1 == 37)) {
		return 0;
	}
	if ((intParam1 == 46)) {
		return 0;
	}
	if ((intParam1 == 48)) {
		return 0;
	}
	if ((intParam1 == 50)) {
		return 1;
	}
	return 0;
}

void sub1(string stringParam1, int intParam2, int intParam3, float floatParam4) {
	AurPostString(stringParam1, intParam2, intParam3, floatParam4);
}

void main() {
	int int1 = GetUserDefinedEventNumber();
	if ((int1 == 1001)) {
	}
	else {
		if ((int1 == 1002)) {
		}
		else {
			if ((int1 == 1003)) {
			}
			else {
				if ((int1 == 1004)) {
				}
				else {
					if ((int1 == 1005)) {
					}
					else {
						if ((int1 == 1006)) {
						}
						else {
							if ((int1 == 1007)) {
							}
							else {
								if ((int1 == 1008)) {
								}
								else {
									if ((int1 == 1009)) {
									}
									else {
										if ((int1 == 1010)) {
											object oAreaObject;
											sub1("TESTING SPELL...", 5, 5, 1.0);
											if ((sub2(GetLastSpell()) && (!GetGlobalBoolean("UNK_USEDDARKSIDE")))) {
												SetGlobalBoolean("UNK_USEDDARKSIDE", 1);
												oAreaObject = GetFirstObjectInArea(OBJECT_INVALID, 1);
												while (GetIsObjectValid(oAreaObject)) {
													if ((GetTag(oAreaObject) == "blackrakata411")) {
														AssignCommand(oAreaObject, SurrenderToEnemies());
														ChangeToStandardFaction(oAreaObject, 5);
													}
													oAreaObject = GetNextObjectInArea(OBJECT_INVALID, 1);
												}
												AssignCommand(GetNearestObjectByTag("blackrakata411", OBJECT_SELF, 1), ActionStartConversation(GetFirstPC(), "", 0, 0, 0));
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
