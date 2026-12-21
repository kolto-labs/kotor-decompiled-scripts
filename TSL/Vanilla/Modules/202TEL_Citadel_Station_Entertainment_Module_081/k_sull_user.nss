#include "k_inc_generic"
#include "k_inc_utility"

void main() {
	int nUser = GetUserDefinedEventNumber();
	if ((nUser == 1001)) {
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
								AurPostString("k_sull_user: I'm dead, run away..", 5, 5, 2.0);
								object oWp_merc_exit = GetObjectByTag("wp_merc_exit", 0);
								object oMerc01 = GetObjectByTag("merc01", 0);
								object object5 = GetObjectByTag("merc01", 1);
								SetCommandable(1, oMerc01);
								SetLocalBoolean(oMerc01, SW_FLAG_AI_OFF, 0);
								ChangeToStandardFaction(oMerc01, 5);
								SetCommandable(1, object5);
								SetLocalBoolean(object5, SW_FLAG_AI_OFF, 0);
								ChangeToStandardFaction(object5, 5);
								AssignCommand(oMerc01, ClearAllActions());
								AssignCommand(object5, ClearAllActions());
								AssignCommand(oMerc01, DelayCommand(1.3, ActionMoveToObject(oWp_merc_exit, 1, 1.0)));
								AssignCommand(object5, DelayCommand(0.7, ActionMoveToObject(oWp_merc_exit, 1, 1.0)));
								AssignCommand(oMerc01, DelayCommand(5.0, DestroyObject(oMerc01, 0.0, 1, 0.0, 0)));
								AssignCommand(object5, DelayCommand(5.0, DestroyObject(object5, 0.0, 1, 0.0, 0)));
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
