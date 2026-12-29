#include "k_inc_hawk"

// Prototypes
void sub1(string stringParam1);

void sub1(string stringParam1) {
	object object1 = OBJECT_SELF;
	if (GetCommandable(object1)) {
		ClearAllActions();
		CancelCombat(object1);
		ActionMoveToObject(GetNearestObjectByTag("wp_homebase", OBJECT_SELF, 1), 1, 3.0);
		ActionDoCommand(SetCommandable(1, object1));
		SetCommandable(0, OBJECT_SELF);
	}
}

void main() {
	int int1 = GetUserDefinedEventNumber();
	if ((int1 == 1001)) {
		if (((GetLocalBoolean(OBJECT_SELF, 40) && (!GetLocalBoolean(OBJECT_SELF, 45))) && (!GetIsConversationActive()))) {
			if (((GetGlobalNumber("403DXN_Sith_Attack") > 0) && (GetGlobalNumber("403DXN_Sith_Attack") < 5))) {
				return;
			}
			ClearAllActions();
			SetLocalBoolean(OBJECT_SELF, 40, 0);
			if (((!GetIsConversationActive()) && (GetDistanceBetween(OBJECT_SELF, GetFirstPC()) < 15.0))) {
				DelayCommand(1.0, SetLocalBoolean(OBJECT_SELF, 60, 1));
				DelayCommand(1.0, ActionStartConversation(OBJECT_SELF, "zukabark", 0, 0, 1, "", "", "", "", "", "", 0, 0xFFFFFFFF, 0xFFFFFFFF, 0));
			}
			DelayCommand(5.0, ActionPlayAnimation(102, 1.0, 1.0));
			SetFacingPoint(GetPosition(GetObjectByTag("termzuka", 0)));
			DelayCommand(7.0, ActionPlayAnimation(15, 1.0, 10.0));
			DelayCommand(16.0, SetLocalBoolean(OBJECT_SELF, 40, 1));
		}
	}
	else {
		if ((int1 == 1002)) {
		}
		else {
			if ((int1 == 1003)) {
			}
			else {
				if ((int1 == 1004)) {
					ClearAllActions();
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
										}
										else {
											if ((int1 == 1011)) {
												ClearAllActions();
												if (GetLocalBoolean(OBJECT_SELF, 39)) {
													SetLocalBoolean(OBJECT_SELF, 39, 0);
													object oZuka = GetObjectByTag("zuka", 0);
													object oWp_zuka_start = GetObjectByTag("wp_zuka_start", 0);
													AssignCommand(oZuka, ClearAllActions());
													AssignCommand(oZuka, ActionJumpToObject(oWp_zuka_start, 1));
													ShowPartySelectionGUI("a_to_iziz2", 0xFFFFFFFF, 0xFFFFFFFF, 0);
												}
											}
											else {
												if ((int1 == HOSTILE_RETREAT)) {
													sub1("wp_homebase");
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
