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
		if (((((!GetLocalBoolean(OBJECT_SELF, 59)) && (!GetLocalBoolean(OBJECT_SELF, 55))) && (!GetLocalBoolean(OBJECT_SELF, 60))) && (GetGlobalNumber("500OND_DarkSide_Iziz") == 0))) {
			AurPostString("k_drexl_ud: Heartbeating..", 5, 5, 1.0);
			SetLocalBoolean(OBJECT_SELF, 59, 1);
			object oDrexlHit = GetObjectByTag("DrexlHit", 0);
			object oDrexlZapped = GetObjectByTag("DrexlZapped", 0);
			object oDrexlHurt = GetObjectByTag("DrexlHurt", 0);
			AssignCommand(GetObjectByTag("sith_drexl", 0), PlayAnimation(10459, 1.0, 0.0));
			DelayCommand(1.0, SoundObjectPlay(oDrexlHit));
			DelayCommand(1.0, PlayAnimation(10282, 1.0, 0.0));
			effect efVisual = EffectVisualEffect(1021, 0);
			DelayCommand(1.5, SoundObjectPlay(oDrexlZapped));
			DelayCommand(1.6, ApplyEffectToObject(0, efVisual, OBJECT_SELF, 2.0));
			DelayCommand(1.6, PlayAnimation(10268, 1.0, 2.0));
			DelayCommand(2.1, SoundObjectPlay(oDrexlHurt));
			DelayCommand(4.0, PlayAnimation(10283, 1.0, 0.0));
			DelayCommand(5.0, SetLocalBoolean(OBJECT_SELF, 59, 0));
		}
		int nNPCStyle = GetNPCAIStyle(OBJECT_SELF);
		if (GetLocalBoolean(OBJECT_SELF, 55)) {
			int nLocal = GetLocalNumber(OBJECT_SELF, 18);
			(nLocal++);
			if ((nLocal > 50)) {
				SetNPCAIStyle(OBJECT_SELF, 7);
			}
			else {
				if ((nLocal > 55)) {
					nLocal = 0;
				}
				else {
					SetNPCAIStyle(OBJECT_SELF, 8);
				}
			}
			SetLocalNumber(OBJECT_SELF, 18, nLocal);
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
							if ((!GetLocalBoolean(OBJECT_SELF, 40))) {
								AurPostString("Drexl was hit for the first time.", 5, 5, 4.0);
								DestroyObject(GetItemInSlot(17, OBJECT_SELF), 0.0, 0, 0.0, 0);
								ActionEquipItem(CreateItemOnObject("drexlenergysh001", OBJECT_SELF, 1, 0), 17, 1);
								SetLocalBoolean(OBJECT_SELF, 40, 1);
								return;
							}
							int nCurHP = GetCurrentHitPoints(OBJECT_SELF);
							int nMaxHP = GetMaxHitPoints(OBJECT_SELF);
							int int17 = ((nCurHP * 100) / nMaxHP);
							int int18 = (GetLocalNumber(OBJECT_SELF, 16) + 100);
							SetLocalNumber(OBJECT_SELF, 16, (nCurHP - 100));
							int int20 = (int18 - nCurHP);
							AurPostString(((((("HPDX:" + IntToString(int20)) + " CHP:") + IntToString(nCurHP)) + " LHP:") + IntToString(int18)), 5, 6, 4.0);
							int int21 = 0;
							if ((int17 < 50)) {
								int21 = 1;
								SetNPCAIStyle(OBJECT_SELF, 8);
								if ((int20 > 0)) {
									if ((int20 > 100)) {
										int20 = 100;
									}
									SetLocalNumber(OBJECT_SELF, 15, (int20 + GetLocalNumber(OBJECT_SELF, 15)));
								}
							}
							else {
								SetNPCAIStyle(OBJECT_SELF, 2);
								SetLocalNumber(OBJECT_SELF, 15, 0);
							}
							if ((GetLocalBoolean(OBJECT_SELF, 55) != int21)) {
								if (int21) {
									DestroyObject(GetItemInSlot(17, OBJECT_SELF), 0.0, 0, 0.0, 0);
									ActionEquipItem(CreateItemOnObject("drexlenergysh002", OBJECT_SELF, 1, 0), 17, 1);
								}
								else {
									DestroyObject(GetItemInSlot(17, OBJECT_SELF), 0.0, 0, 0.0, 0);
									ActionEquipItem(CreateItemOnObject("drexlenergysh001", OBJECT_SELF, 1, 0), 17, 1);
								}
								SetLocalBoolean(OBJECT_SELF, 55, int21);
							}
						}
						else {
							if ((int1 == 1007)) {
								object oInvItem = GetFirstItemInInventory(OBJECT_SELF);
								while (GetIsObjectValid(oInvItem)) {
									DestroyObject(oInvItem, 0.0, 0, 0.0, 0);
									oInvItem = GetNextItemInInventory(OBJECT_SELF);
								}
								object oFf_inner = GetObjectByTag("ff_inner", 0);
								SetLocked(oFf_inner, 0);
								AssignCommand(oFf_inner, ActionOpenDoor(oFf_inner));
								SetLocalBoolean(GetObjectByTag("tr_no_exit", 0), 30, 0);
								DelayCommand(1.1, AssignCommand(GetObjectByTag("invis_throne", 0), ActionStartConversation(GetFirstPC(), "", 0, 0, 1, "", "", "", "", "", "", 0, 0xFFFFFFFF, 0xFFFFFFFF, 0)));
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
