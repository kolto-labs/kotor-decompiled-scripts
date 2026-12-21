#include "k_inc_utility"
#include "k_inc_circle"

void main() {
	int nUser = GetUserDefinedEventNumber();
	if ((nUser == 1001)) {
	}
	else {
		if ((nUser == 1002)) {
		}
		else {
			if ((nUser == 1003)) {
				if (((GetGlobalNumber("403DXN_Sith_Attack") > 0) && (GetGlobalNumber("501OND_Iziz_Visited") == 0))) {
					return;
				}
				int nCurHP = GetCurrentHitPoints(GetFirstPC());
				if (((GetCurrentHitPoints(GetFirstPC()) == 1) && (!GetLocalBoolean(OBJECT_SELF, 45)))) {
					SetLocalBoolean(OBJECT_SELF, 45, 1);
					SurrenderToEnemies();
					CancelCombat(GetFirstPC());
					NoClicksFor(1.2);
					AurPostString("PC Should be dead", 5, 5, 4.0);
					AssignCommand(GetFirstPC(), ActionPlayAnimation(26, 1.0, 60.0));
					LoseBattleCircleDuel();
					ResetCircleSpectators();
				}
			}
			else {
				if ((nUser == 1004)) {
				}
				else {
					if ((nUser == 1005)) {
					}
					else {
						if ((nUser == 1006)) {
							if (((GetGlobalNumber("403DXN_Sith_Attack") > 0) && (GetGlobalNumber("501OND_Iziz_Visited") == 0))) {
								return;
							}
							if (((GetCurrentHitPoints(OBJECT_SELF) == 1) && (!GetLocalBoolean(OBJECT_SELF, 46)))) {
								SetLocalBoolean(OBJECT_SELF, 46, 1);
								GiveXPToCreature(GetFirstPC(), ((GetLevelByPosition(1, OBJECT_SELF) - 1) * 50));
								SurrenderToEnemies();
								CancelCombat(GetFirstPC());
								NoClicksFor(1.2);
								ChangeToStandardFaction(OBJECT_SELF, 5);
								if ((GetTag(OBJECT_SELF) == "npc_davrel")) {
									SetGlobalNumber("402DXN_Davrel_Fate", 1);
								}
								WinBattleCircleDuel();
								ResetCircleSpectators();
							}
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
												if ((GetGlobalNumber("403DXN_Sith_Attack") != 0)) {
													return;
												}
												string sTag = GetTag(OBJECT_SELF);
												object oSp_npc_tagren;
												if ((sTag == "npc_davrel")) {
													oSp_npc_tagren = GetWaypointByTag("sp_npc_davrel");
												}
												else {
													if ((sTag == "npc_kex")) {
														oSp_npc_tagren = GetWaypointByTag("wp_kex");
														if ((GetDistanceToObject(oSp_npc_tagren) > 15.0)) {
															DelayCommand(2.1, AssignCommand(OBJECT_SELF, ActionJumpToLocation(GetLocation(oSp_npc_tagren))));
															DelayCommand(2.1, AssignCommand(OBJECT_SELF, ActionDoCommand(SetFacing(GetFacing(oSp_npc_tagren)))));
														}
														return;
													}
													else {
														if ((sTag == "npc_bralor")) {
															oSp_npc_tagren = GetWaypointByTag("sp_npc_bralor");
														}
														else {
															if ((sTag == "npc_kelborn")) {
																oSp_npc_tagren = GetWaypointByTag("sp_npc_kelborn");
															}
															else {
																if ((sTag == "npc_tagren")) {
																	oSp_npc_tagren = GetWaypointByTag("sp_npc_tagren");
																}
															}
														}
													}
												}
												DelayCommand(2.1, AssignCommand(OBJECT_SELF, ActionMoveToLocation(GetLocation(oSp_npc_tagren), 0)));
												DelayCommand(2.1, AssignCommand(OBJECT_SELF, ActionDoCommand(SetFacing(GetFacing(oSp_npc_tagren)))));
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
