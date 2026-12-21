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
							int nCurHP = GetCurrentHitPoints(OBJECT_SELF);
							int nMaxHP = GetMaxHitPoints(OBJECT_SELF);
							float float1 = ((IntToFloat(nCurHP) / IntToFloat(nMaxHP)) * 100.0);
							if (((float1 < 50.0) && (!GetLocalBoolean(OBJECT_SELF, 50)))) {
								SetLocalBoolean(OBJECT_SELF, 50, 1);
								CancelCombat(OBJECT_SELF);
								CancelCombat(GetFirstPC());
								SetGlobalFadeOut(0.1, 2.0, 0.0, 0.0, 0.0);
								AssignCommand(GetFirstPC(), NoClicksFor(4.0));
								CancelCombat(GetObjectByTag("VisasMarr", 0));
								CancelCombat(GetObjectByTag("Mand", 0));
								AssignCommand(GetObjectByTag("VisasMarr", 0), ClearAllActions());
								AssignCommand(GetObjectByTag("Mand", 0), ClearAllActions());
								DelayCommand(2.0, ClearAllEffects());
								DelayCommand(2.0, ClearAllActions());
								DelayCommand(2.0, ChangeToStandardFaction(OBJECT_SELF, 5));
								DelayCommand(2.0, ActionStartConversation(GetFirstPC(), "", 0, 0, 0, "", "", "", "", "", "", 0, 0xFFFFFFFF, 0xFFFFFFFF, 0));
								UT_RestorePartyToOneHealth();
							}
							else {
								if ((((nCurHP < 10) && GetLocalBoolean(OBJECT_SELF, 51)) && (!GetLocalBoolean(OBJECT_SELF, 52)))) {
									AurPostString("Nihilus Second Cutscene.", 5, 5, 5.0);
									SetLocalBoolean(OBJECT_SELF, SW_FLAG_AI_OFF, 1);
									SetLocalBoolean(OBJECT_SELF, 52, 1);
									if ((GetJournalEntry("destroyravager") > 59)) {
										AddJournalQuestEntry("destroyravager", 70, 0);
									}
									AddJournalQuestEntry("DefeatDarthNihilus", 99, 0);
									CancelCombat(OBJECT_SELF);
									CancelCombat(GetFirstPC());
									CancelCombat(GetObjectByTag("VisasMarr", 0));
									CancelCombat(GetObjectByTag("Mand", 0));
									AssignCommand(GetFirstPC(), NoClicksFor(4.0));
									DelayCommand(1.0, ClearAllEffects());
									DelayCommand(1.0, ClearAllActions());
									DelayCommand(1.0, ChangeToStandardFaction(OBJECT_SELF, 5));
									DelayCommand(1.0, UT_RestorePartyToOneHealth());
									AssignCommand(GetFirstPC(), ExecuteScript("a_start_ending", GetFirstPC(), 0xFFFFFFFF));
								}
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
