#include "k_inc_hawk"

// Prototypes
void sub2(string stringParam1);
object sub1(string stringParam1, int intParam2);

void sub2(string stringParam1) {
	object object1 = OBJECT_SELF;
	if (GetCommandable(object1)) {
		ClearAllActions();
		CancelCombat(object1);
		ActionMoveToObject(GetNearestObjectByTag("wp_homebase", OBJECT_SELF, 1), 1, 3.0);
		ActionDoCommand(SetCommandable(1, object1));
		SetCommandable(0, OBJECT_SELF);
	}
}

object sub1(string stringParam1, int intParam2) {
	string string1;
	if ((intParam2 == 0)) {
		string1 = ("sp_" + stringParam1);
	}
	else {
		string1 = (("sp_" + stringParam1) + IntToString(intParam2));
	}
	return CreateObject(1, stringParam1, GetLocation(GetObjectByTag(string1, 0)), 0);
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
								if ((((GetJournalEntry("matter_leader") > 10) || (GetGlobalNumber("502OND_Captain_Killer") > 0)) && (!GetLocalBoolean(GetObjectByTag("To_502", 0), 50)))) {
									object oCol_tobin = GetFirstObjectInArea(OBJECT_INVALID, 1);
									while (GetIsObjectValid(oCol_tobin)) {
										if ((GetStandardFaction(oCol_tobin) == 1)) {
											ChangeToStandardFaction(oCol_tobin, 5);
										}
										oCol_tobin = GetNextObjectInArea(OBJECT_INVALID, 1);
									}
									oCol_tobin = GetObjectByTag("col_tobin", 0);
									DestroyObject(oCol_tobin, 0.0, 0, 0.0, 0);
									oCol_tobin = sub1("npc_col_tobin", 2);
									DelayCommand(1.0, AssignCommand(oCol_tobin, ActionStartConversation(GetFirstPC(), "", 0, 0, 0, "", "", "", "", "", "", 0, 0xFFFFFFFF, 0xFFFFFFFF, 0)));
									SetLocalBoolean(GetObjectByTag("To_502", 0), 50, 1);
								}
							}
							else {
								if ((int1 == 1008)) {
								}
								else {
									if ((int1 == 1009)) {
									}
									else {
										if ((int1 == 1010)) {
										}
										else {
											if ((int1 == 1011)) {
											}
											else {
												if ((int1 == HOSTILE_RETREAT)) {
													sub2("wp_homebase");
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
