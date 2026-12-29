#include "k_inc_generic"
#include "k_inc_utility"

void sub1(object objectParam1);

void sub1(object objectParam1) {
	object oNPC = GetPartyMemberByIndex(0);
	object oMember = GetPartyMemberByIndex(1);
	object oMember2 = GetPartyMemberByIndex(2);
	CancelCombat(oNPC);
	ApplyEffectToObject(0, EffectForcePushTargeted(GetLocation(objectParam1), 0), oNPC, 0.0);
	if (GetIsObjectValid(oMember)) {
		CancelCombat(oMember);
		ApplyEffectToObject(0, EffectForcePushTargeted(GetLocation(objectParam1), 0), oMember, 0.0);
	}
	if (GetIsObjectValid(oMember2)) {
		CancelCombat(oMember2);
		ApplyEffectToObject(0, EffectForcePushTargeted(GetLocation(objectParam1), 0), oMember2, 0.0);
	}
	CancelCombat(objectParam1);
}

void main() {
	int int1 = GetUserDefinedEventNumber();
	if (int1 == 1001) {
	}
	else {
		if (int1 == 1002) {
		}
		else {
			if (int1 == 1003) {
			}
			else {
				if (int1 == 1004) {
					object oInvis_rulan_conv = GetObjectByTag("invis_rulan_conv", 0);
					AssignCommand(oInvis_rulan_conv, ActionStartConversation(oInvis_rulan_conv, "", 0, 0, 0, "", "", "", "", "", ""));
				}
				else {
					if (int1 == 1005) {
					}
					else {
						if (int1 == 1006) {
							int int3 = (GetMaxHitPoints(OBJECT_SELF) / 2);
							object oInvis_tach_conv = GetObjectByTag("invis_tach_conv", 0);
							if (GetCurrentHitPoints(OBJECT_SELF) <= int3) {
								ChangeToStandardFaction(OBJECT_SELF, 4);
								sub1(OBJECT_SELF);
								DelayCommand(0.2, ActionSurrenderToEnemies());
								DelayCommand(0.4, ClearAllEffects());
								DelayCommand(1.0, AssignCommand(oInvis_tach_conv, ActionStartConversation(OBJECT_SELF, "", 0, 0, 0, "", "", "", "", "", "")));
							}
						}
						else {
							if (int1 == 1007) {
								SetGlobalNumber("K_Geno_Rulan", 50);
								AddJournalQuestEntry("Geno_Rulan", 50, 0);
							}
							else {
								if (int1 == 1008) {
								}
								else {
									if (int1 == 1009) {
									}
									else {
										if (int1 == 1010) {
										}
										else {
											if (int1 == 1011) {
											}
											else {
												if (int1 == HOSTILE_RETREAT) {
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
