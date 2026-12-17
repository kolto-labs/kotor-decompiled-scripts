#include "k_inc_generic"
#include "k_inc_utility"

void main() {
	int nUser = GetUserDefinedEventNumber();
	if ((nUser == 1001)) {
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
		if ((nUser == 1002)) {
		}
		else {
			if ((nUser == 1003)) {
			}
			else {
				if ((nUser == 1004)) {
					ClearAllActions();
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
