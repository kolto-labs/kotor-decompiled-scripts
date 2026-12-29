#include "k_inc_hawk"

// Prototypes
void sub2(string stringParam1);
void sub1();

void sub2(string stringParam1) {
	object object1 = OBJECT_SELF;
	if (GetCommandable(object1)) {
		ClearAllActions();
		CancelCombat(object1);
		ActionMoveToObject(GetNearestObjectByTag("wp_homebase", OBJECT_SELF, 1), 1, 3.0);
		ActionDoCommand(SetCommandable(1, object1));
		SetCommandable(0, OBJECT_SELF);
	}
}

void sub1() {
	AssignCommand(GetFirstPC(), ClearAllActions());
	AssignCommand(GetFirstPC(), ActionJumpToObject(GetObjectByTag("sp_pc_end", 0), 1));
	object object4 = GetNextPC();
	object object6 = GetNextPC();
	AssignCommand(object4, ClearAllActions());
	AssignCommand(object6, ClearAllActions());
	AssignCommand(object4, ActionJumpToObject(GetObjectByTag("sp_cnpc1_end", 0), 1));
	AssignCommand(object6, ActionJumpToObject(GetObjectByTag("sp_cpc2_end", 0), 1));
	object oKreia = GetObjectByTag("Kreia", 0);
	if (GetIsObjectValid(oKreia)) {
		AssignCommand(oKreia, ClearAllActions());
		AssignCommand(oKreia, ActionJumpToObject(GetObjectByTag("sp_kreia_end", 0), 1));
	}
	else {
		SpawnAvailableNPC(6, GetLocation(GetObjectByTag("sp_kreia_end", 0)));
	}
	object oKadron = GetObjectByTag("kadron", 0);
	if (GetIsObjectValid(oKadron)) {
		AssignCommand(oKadron, ClearAllActions());
		AssignCommand(oKadron, ActionJumpToObject(GetObjectByTag("sp_kadron_end", 0), 1));
	}
	else {
		CreateObject(1, "kadron", GetLocation(GetObjectByTag("sp_kadron_end", 0)), 0);
	}
	int int3 = 0;
	int3 = 0;
	while ((int3 < 3)) {
		{
			object oRo_sold_gun001 = CreateObject(1, "ro_sold_gun001", GetLocation(GetObjectByTag(("sp_firingsquad" + IntToString((int3 + 1))), 0)), 0);
			SetCommandable(1, oRo_sold_gun001);
			SetLocalBoolean(oRo_sold_gun001, SW_FLAG_AI_OFF, 1);
			ChangeToStandardFaction(oRo_sold_gun001, 5);
		}
		(int3++);
	}
	object oVaklu = GetObjectByTag("vaklu", 0);
	AssignCommand(oVaklu, ClearAllActions());
	AssignCommand(oVaklu, ActionJumpToObject(GetObjectByTag("sp_vaklu_end", 0), 1));
	object oTalia = GetObjectByTag("talia", 0);
	AssignCommand(oTalia, ClearAllActions());
	AssignCommand(oTalia, ActionJumpToObject(GetObjectByTag("sp_talia_end", 0), 1));
	ChangeToStandardFaction(oTalia, 5);
	SetLockOrientationInDialog(oTalia, 1);
	SetLockOrientationInDialog(oVaklu, 1);
	object oKavar = GetObjectByTag("kavar", 0);
	ChangeToStandardFaction(oKavar, 5);
	AssignCommand(oKavar, ClearAllActions());
	AssignCommand(oKavar, ActionJumpToObject(GetObjectByTag("wp_kavar_end", 0), 1));
	SetGlobalFadeIn(0.0, 2.0, 0.0, 0.0, 0.0);
	DelayCommand(1.0, AssignCommand(GetObjectByTag("invis_vaklu", 0), ActionStartConversation(GetFirstPC(), "", 0, 0, 0, "", "", "", "", "", "", 0, 0xFFFFFFFF, 0xFFFFFFFF, 0)));
}

void main() {
	int int1 = GetUserDefinedEventNumber();
	if ((int1 == 1001)) {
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
							if (((((GetCurrentHitPoints(OBJECT_SELF) < 20) && GetLocalBoolean(OBJECT_SELF, 27)) && (!GetLocalBoolean(OBJECT_SELF, 40))) && (GetGlobalNumber("500OND_DarkSide_Iziz") == 0))) {
								SetLocalBoolean(OBJECT_SELF, 40, 1);
								SurrenderToEnemies();
								CancelCombat(GetFirstPC());
								NoClicksFor(1.2);
								DelayCommand(0.2, ChangeToStandardFaction(OBJECT_SELF, 5));
								DelayCommand(0.5, SurrenderToEnemies());
								int int7 = 0;
								int7 = 0;
								while ((int7 < 6)) {
									DestroyObject(GetObjectByTag("v_troop", int7), 0.0, 0, 0.0, 0);
									DestroyObject(GetObjectByTag("ro_sold_gunThrone", int7), 0.0, 0, 0.0, 0);
									DestroyObject(GetObjectByTag("va_sold_gunThrone", int7), 0.0, 0, 0.0, 0);
									DestroyObject(GetObjectByTag("ro_sold_hvyThrone", int7), 0.0, 0, 0.0, 0);
									DestroyObject(GetObjectByTag("va_sold_hvyThrone", int7), 0.0, 0, 0.0, 0);
									(int7++);
								}
								SetGlobalFadeOut(0.5, 2.0, 0.0, 0.0, 0.0);
								DelayCommand(2.5, sub1());
								DelayCommand(2.0, SetMinOneHP(OBJECT_SELF, 0));
								DelayCommand(2.0, ApplyEffectToObject(0, EffectDamage((GetCurrentHitPoints(OBJECT_SELF) - 1), 8, 0), OBJECT_SELF, 0.0));
							}
							else {
								if ((!GetLocalBoolean(OBJECT_SELF, 27))) {
									ApplyEffectToObject(0, EffectHeal(GetMaxHitPoints(OBJECT_SELF)), OBJECT_SELF, 0.0);
								}
							}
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
											}
											else {
												if ((int1 == HOSTILE_RETREAT)) {
													sub2("wp_homebase");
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
