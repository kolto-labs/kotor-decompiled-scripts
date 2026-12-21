#include "k_inc_utility"
#include "k_inc_262"

void main() {
	int nEvent = GetUserDefinedEventNumber();
	if ((nEvent == 1001)) {
	}
	else {
		if ((nEvent == 1002)) {
		}
		else {
			if ((nEvent == 1003)) {
				int nCurHP = GetCurrentHitPoints(GetFirstPC());
				if (((GetCurrentHitPoints(GetFirstPC()) == 1) && GetLocalBoolean(OBJECT_SELF, 45))) {
					SetLocalBoolean(OBJECT_SELF, 45, 0);
					SurrenderToEnemies();
					CancelCombat(GetFirstPC());
					NoClicksFor(1.2);
					AurPostString("PC Should be dead", 5, 5, 4.0);
					AssignCommand(GetFirstPC(), ActionPlayAnimation(26, 1.0, 2.0));
					Circle_Lose();
				}
			}
			else {
				if ((nEvent == 1004)) {
				}
				else {
					if ((nEvent == 1005)) {
					}
					else {
						if ((nEvent == 1006)) {
							if (((GetCurrentHitPoints(OBJECT_SELF) == 1) && GetLocalBoolean(OBJECT_SELF, 46))) {
								SetLocalBoolean(OBJECT_SELF, 46, 0);
								GiveXPToCreature(GetFirstPC(), ((GetLevelByPosition(1, OBJECT_SELF) - 1) * 50));
								SurrenderToEnemies();
								CancelCombat(GetFirstPC());
								NoClicksFor(1.2);
								ChangeToStandardFaction(OBJECT_SELF, 5);
								if ((GetGlobalNumber("262TEL_Echani_Fights") >= 4)) {
									object oWp_dojo_sister1_defeat;
									if ((GetTag(OBJECT_SELF) == "SisterDojo")) {
										oWp_dojo_sister1_defeat = GetObjectByTag("wp_dojo_sister1_defeat", 0);
									}
									else {
										oWp_dojo_sister1_defeat = GetObjectByTag(("wp_dojo_sister" + IntToString(GetLocalNumber(OBJECT_SELF, 15))), 0);
									}
									IncrementGlobalNumber("262TEL_Echani_Killed", 1);
									DelayCommand(5.0, AssignCommand(OBJECT_SELF, ClearAllActions()));
									DelayCommand(5.0, AssignCommand(OBJECT_SELF, ActionMoveToObject(oWp_dojo_sister1_defeat, 0, 1.0)));
									DelayCommand(5.0, AssignCommand(OBJECT_SELF, ActionDoCommand(SetFacing(GetFacing(oWp_dojo_sister1_defeat)))));
									int nGlobal = GetGlobalNumber("262TEL_Echani_Killed");
									if (((GetGlobalNumber("262TEL_Echani_Fights") == 4) && (nGlobal == 2))) {
										Circle_Win();
									}
									else {
										if (((GetGlobalNumber("262TEL_Echani_Fights") == 5) && (nGlobal == 5))) {
											Circle_Win();
										}
									}
								}
								else {
									Circle_Win();
								}
							}
						}
						else {
							if ((nEvent == 1007)) {
							}
							else {
								if ((nEvent == 1008)) {
								}
								else {
									if ((nEvent == 1009)) {
									}
									else {
										if ((nEvent == 1010)) {
										}
										else {
											if ((nEvent == 1011)) {
											}
											else {
												if ((nEvent == HOSTILE_RETREAT)) {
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
