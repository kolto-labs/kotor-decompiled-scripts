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
		if ((GetLocalBoolean(OBJECT_SELF, 54) && (!GetIsConversationActive()))) {
			if (((GetGlobalNumber("403DXN_Sith_Attack") > 0) && (GetGlobalNumber("403DXN_Sith_Attack") < 5))) {
				return;
			}
			SetLocalBoolean(OBJECT_SELF, 54, 0);
			ClearAllActions();
			if (((!GetIsConversationActive()) && (GetDistanceBetween(OBJECT_SELF, GetFirstPC()) < 15.0))) {
				SetLocalBoolean(OBJECT_SELF, (60 + Random(3)), 1);
				ActionStartConversation(OBJECT_SELF, "", 0, 0, 1, "", "", "", "", "", "", 0, 0xFFFFFFFF, 0xFFFFFFFF, 0);
				ActionPlayAnimation(108, 1.0, 1.0);
			}
			object oTrainingMandalorian = GetObjectByTag("TrainingMandalorian", 0);
			object object4 = GetObjectByTag("TrainingMandalorian", 1);
			object object6 = GetObjectByTag("TrainingMandalorian", 2);
			object object8 = GetObjectByTag("TrainingMandalorian", 3);
			int int9;
			SetMinOneHP(oTrainingMandalorian, 1);
			SetMinOneHP(object4, 1);
			SetMinOneHP(object6, 1);
			SetMinOneHP(object8, 1);
			SetLockOrientationInDialog(oTrainingMandalorian, 1);
			SetLockOrientationInDialog(object4, 1);
			SetLockOrientationInDialog(object6, 1);
			SetLockOrientationInDialog(object8, 1);
			ChangeToStandardFaction(oTrainingMandalorian, 22);
			ChangeToStandardFaction(object4, 22);
			ChangeToStandardFaction(object6, 22);
			ChangeToStandardFaction(object8, 22);
			AssignCommand(oTrainingMandalorian, ActionAttack(object4, 0));
			DelayCommand(1.0, AssignCommand(object4, ActionAttack(oTrainingMandalorian, 0)));
			DelayCommand(2.0, AssignCommand(object8, ActionAttack(object6, 0)));
			DelayCommand(0.5, AssignCommand(object6, ActionAttack(object8, 0)));
			DelayCommand(5.0, ActionPlayAnimation(108, 1.0, 5.0));
			DelayCommand(10.0, ActionPlayAnimation(108, 1.0, 5.0));
			DelayCommand(12.1, AssignCommand(oTrainingMandalorian, ClearAllActions()));
			DelayCommand(12.1, AssignCommand(oTrainingMandalorian, ClearAllEffects()));
			DelayCommand(12.1, AssignCommand(object4, ClearAllActions()));
			DelayCommand(12.1, AssignCommand(object4, ClearAllEffects()));
			DelayCommand(12.1, AssignCommand(object6, ClearAllActions()));
			DelayCommand(12.1, AssignCommand(object6, ClearAllEffects()));
			DelayCommand(12.1, AssignCommand(object8, ClearAllActions()));
			DelayCommand(12.1, AssignCommand(object8, ClearAllEffects()));
			DelayCommand(12.1, AssignCommand(oTrainingMandalorian, SurrenderToEnemies()));
			DelayCommand(12.1, AssignCommand(object4, SurrenderToEnemies()));
			DelayCommand(14.1, AssignCommand(object6, SurrenderToEnemies()));
			DelayCommand(14.1, AssignCommand(object8, SurrenderToEnemies()));
			DelayCommand(14.5, AssignCommand(oTrainingMandalorian, ActionPlayAnimation(105, 0.75, 2.0)));
			DelayCommand(14.5, AssignCommand(object4, ActionPlayAnimation(105, 0.75, 2.0)));
			DelayCommand(14.5, AssignCommand(object6, ActionPlayAnimation(105, 0.75, 2.0)));
			DelayCommand(14.5, AssignCommand(object8, ActionPlayAnimation(105, 0.75, 2.0)));
			DelayCommand(15.0, ChangeToStandardFaction(oTrainingMandalorian, 5));
			DelayCommand(15.0, ChangeToStandardFaction(object4, 5));
			DelayCommand(15.0, ChangeToStandardFaction(object6, 5));
			DelayCommand(15.0, ChangeToStandardFaction(object8, 5));
			DelayCommand(15.0, SetMinOneHP(oTrainingMandalorian, 0));
			DelayCommand(15.0, SetMinOneHP(object4, 0));
			DelayCommand(15.0, SetMinOneHP(object6, 0));
			DelayCommand(15.0, SetMinOneHP(object8, 0));
			DelayCommand(15.0, SetLocalBoolean(OBJECT_SELF, 54, 1));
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
												if (((GetGlobalNumber("403DXN_Sith_Attack") > 0) && (GetGlobalNumber("403DXN_Sith_Attack") < 5))) {
													return;
												}
												ActionDoCommand(SetFacing(GetFacing(GetObjectByTag("wp_xarga", 0))));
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
