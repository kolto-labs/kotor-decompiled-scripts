#include "k_inc_generic"
#include "k_inc_glob_party"

void main() {
	int nParam1 = GetScriptParameter(1);
	object o202_rem;
	object oWP_batu_panel;
	object oD_Jail = GetObjectByTag("d_Jail", 0);
	if ((nParam1 == 1)) {
		SetLocked(oD_Jail, 0);
		AssignCommand(oD_Jail, ActionOpenDoor(oD_Jail));
		oWP_batu_panel = GetWaypointByTag("wp_202_gren_1");
		o202_rem = GetObjectByTag("202_gren", 0);
		DelayCommand(1.6, AssignCommand(o202_rem, ActionMoveToObject(oWP_batu_panel, 0, 1.0)));
		oWP_batu_panel = GetWaypointByTag("wp_202_tsf1_1");
		o202_rem = GetObjectByTag("202_tsf1", 0);
		DelayCommand(1.9, AssignCommand(o202_rem, ActionMoveToObject(oWP_batu_panel, 0, 1.0)));
		oWP_batu_panel = GetWaypointByTag("wp_202_tsf2_1");
		o202_rem = GetObjectByTag("202_tsf2", 0);
		DelayCommand(2.5, AssignCommand(o202_rem, ActionMoveToObject(oWP_batu_panel, 0, 1.0)));
		DelayCommand(6.0, AssignCommand(oD_Jail, ActionCloseDoor(oD_Jail)));
		SetLocked(oD_Jail, 1);
	}
	else {
		if ((nParam1 == 2)) {
			CreateObject(1, "n_202_rem", GetLocation(GetObjectByTag("wp_batu_rem", 0)), 0);
			oWP_batu_panel = GetWaypointByTag("wp_store1");
			o202_rem = GetObjectByTag("202_gren", 0);
			AssignCommand(o202_rem, ActionJumpToObject(oWP_batu_panel, 1));
			oWP_batu_panel = GetWaypointByTag("wp_store2");
			o202_rem = GetObjectByTag("202_tsf1", 0);
			AssignCommand(o202_rem, ActionJumpToObject(oWP_batu_panel, 1));
			oWP_batu_panel = GetWaypointByTag("wp_store3");
			o202_rem = GetObjectByTag("202_tsf2", 0);
			AssignCommand(o202_rem, ActionJumpToObject(oWP_batu_panel, 1));
		}
		else {
			if ((nParam1 == 3)) {
				o202_rem = GetObjectByTag("202_rem", 0);
				SetLocked(oD_Jail, 0);
				DelayCommand(0.5, AssignCommand(oD_Jail, ActionOpenDoor(oD_Jail)));
			}
			else {
				if ((nParam1 == 4)) {
					oWP_batu_panel = GetWaypointByTag("wp_batu_rem_1");
					o202_rem = GetObjectByTag("202_rem", 0);
					AssignCommand(o202_rem, ActionMoveToObject(oWP_batu_panel, 0, 1.0));
					DelayCommand(4.0, AssignCommand(oD_Jail, ActionCloseDoor(oD_Jail)));
					SetLocked(oD_Jail, 1);
					object oKreia = GetObjectByTag("kreia", 0);
					vector struct2 = GetPositionFromLocation(GetLocation(GetFirstPC()));
					AssignCommand(oKreia, SetFacingPoint(struct2));
					SetLockOrientationInDialog(oKreia, 1);
				}
				else {
					if ((nParam1 == 5)) {
						o202_rem = GetObjectByTag("202_rem", 0);
						oWP_batu_panel = GetWaypointByTag("wp_202_gren_1");
						o202_rem = GetObjectByTag("202_gren", 0);
						AssignCommand(o202_rem, ActionJumpToObject(oWP_batu_panel, 1));
						oWP_batu_panel = GetWaypointByTag("wp_202_tsf1_1");
						o202_rem = GetObjectByTag("202_tsf1", 0);
						AssignCommand(o202_rem, ActionJumpToObject(oWP_batu_panel, 1));
						oWP_batu_panel = GetWaypointByTag("wp_202_tsf2_1");
						o202_rem = GetObjectByTag("202_tsf2", 0);
						AssignCommand(o202_rem, ActionJumpToObject(oWP_batu_panel, 1));
						DestroyObject(GetObjectByTag("forcecage_kreia", 0), 0.0, 1, 0.0, 0);
						DestroyObject(GetObjectByTag("forcecage_atton", 0), 0.0, 1, 0.0, 0);
						DestroyObject(GetObjectByTag("forcecage_player", 0), 0.0, 1, 0.0, 0);
						DelayCommand(0.2, AssignCommand(GetObjectByTag("cage_player", 0), ActionPlayAnimation(202, 1.0, 0.0)));
						DelayCommand(0.2, AssignCommand(GetObjectByTag("cage_party", 0), ActionPlayAnimation(202, 1.0, 0.0)));
						DelayCommand(0.2, AssignCommand(GetObjectByTag("cage_party", 1), ActionPlayAnimation(202, 1.0, 0.0)));
						AddPartyMember(0, GetObjectByTag("atton", 0));
						AddPartyMember(6, GetObjectByTag("kreia", 0));
						DelayCommand(0.4, ChangeToStandardFaction(GetObjectByTag("202_rem", 0), 1));
						DelayCommand(0.5, AssignCommand(GetObjectByTag("202_rem", 0), ActionAttack(GetFirstPC(), 0)));
					}
					else {
						if ((nParam1 == 6)) {
							SetLocked(oD_Jail, 0);
							AssignCommand(oD_Jail, ActionOpenDoor(oD_Jail));
							oWP_batu_panel = GetWaypointByTag("wp_202_gren_2");
							o202_rem = GetObjectByTag("202_gren", 0);
							AssignCommand(o202_rem, ClearAllActions());
							DelayCommand(0.8, AssignCommand(o202_rem, ActionMoveToObject(oWP_batu_panel, 1, 1.0)));
							oWP_batu_panel = GetWaypointByTag("wp_202_tsf1_2");
							o202_rem = GetObjectByTag("202_tsf1", 0);
							DelayCommand(1.2, AssignCommand(o202_rem, ActionMoveToObject(oWP_batu_panel, 1, 1.0)));
							oWP_batu_panel = GetWaypointByTag("wp_202_tsf2_2");
							o202_rem = GetObjectByTag("202_tsf2", 0);
							DelayCommand(1.4, AssignCommand(o202_rem, ActionMoveToObject(oWP_batu_panel, 1, 1.0)));
						}
						else {
							if ((nParam1 == 7)) {
								SetGlobalNumber("202TEL_Spawn_Killers", 1);
								ClearPlayerParty();
								DestroyObject(GetObjectByTag("202_tsf1", 0), 0.0, 0, 0.0, 0);
								DestroyObject(GetObjectByTag("202_tsf2", 0), 0.0, 0, 0.0, 0);
								AssignCommand(GetObjectByTag("202_gren", 0), ActionJumpToObject(GetObjectByTag("wp_grenn", 0), 1));
								DelayCommand(3.0, StartNewModule("203TEL", "From_202TEL_intro", "", "", "", "", "", ""));
							}
							else {
								if ((nParam1 == 8)) {
									AssignCommand(GetObjectByTag("kreia", 0), ActionPlayAnimation(35, 1.0, (-1.0)));
								}
								else {
									if ((nParam1 == 9)) {
										object object54 = GetObjectByTag("202_rem", 0);
										if (GetIsObjectValid(object54)) {
											oWP_batu_panel = GetObjectByTag("WP_batu_panel", 0);
											if (GetIsObjectValid(oWP_batu_panel)) {
												AssignCommand(object54, ActionForceMoveToObject(oWP_batu_panel, 0, 1.0, 30.0));
												AssignCommand(object54, ActionForceMoveToObject(GetObjectByTag("computerpanel", 0), 0, 1.0, 30.0));
												vector struct4 = GetPositionFromLocation(GetLocation(GetObjectByTag("computerpanel", 0)));
												AssignCommand(object54, ActionDoCommand(SetFacingPoint(struct4)));
												AssignCommand(object54, ActionPlayAnimation(15, 1.0, 2.0));
												object object59 = GetObjectByTag("wp_batu_rem_1", 0);
												struct4 = GetPositionFromLocation(GetLocation(GetFirstPC()));
												AssignCommand(object54, ActionDoCommand(SetFacingPoint(struct4)));
												AssignCommand(object54, ActionForceMoveToObject(object59, 0, 1.0, 30.0));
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
