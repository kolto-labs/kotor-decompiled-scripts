#include "k_inc_ai_old"

void sub103(int intParam1) {
	object o203_Slusk = GetObjectByTag("203_Slusk", 0);
	object o203_Luxa = GetObjectByTag("203_Luxa", 0);
	object oHidden_turret = GetObjectByTag("hidden_turret", 0);
	object object7 = GetObjectByTag("hidden_turret", 1);
	if ((intParam1 == 1)) {
		SetMinOneHP(o203_Slusk, 0);
		DelayCommand(0.1, ChangeToStandardFaction(o203_Slusk, 1));
		DelayCommand(0.1, ChangeToStandardFaction(oHidden_turret, 1));
		DelayCommand(0.1, ChangeToStandardFaction(object7, 1));
		DelayCommand(0.1, AssignCommand(oHidden_turret, GN_OldDetermineCombatRound(OBJECT_INVALID)));
		DelayCommand(0.1, AssignCommand(object7, GN_OldDetermineCombatRound(OBJECT_INVALID)));
	}
	else {
		if ((intParam1 == 2)) {
			SetMinOneHP(o203_Slusk, 1);
			DelayCommand(0.1, ChangeToStandardFaction(o203_Slusk, 2));
			DelayCommand(0.1, ChangeToStandardFaction(GetObjectByTag("hidden_turret", 0), 2));
			DelayCommand(0.1, ChangeToStandardFaction(GetObjectByTag("hidden_turret", 1), 2));
			DelayCommand(0.1, AssignCommand(oHidden_turret, GN_OldDetermineCombatRound(OBJECT_INVALID)));
			DelayCommand(0.1, AssignCommand(object7, GN_OldDetermineCombatRound(OBJECT_INVALID)));
		}
	}
}

void sub1(int intParam1) {
	object o203_Luxa = GetObjectByTag("203_Luxa", 0);
	object oGamGuardLux = GetObjectByTag("GamGuardLux", 0);
	object object5 = GetObjectByTag("GamGuardLux", 1);
	object oGamGuardLuxB = GetObjectByTag("GamGuardLuxB", 0);
	object oPC = GetFirstPC();
	if ((intParam1 == 1)) {
		AssignCommand(oGamGuardLuxB, ClearAllActions());
		ChangeToStandardFaction(oGamGuardLuxB, 1);
		DelayCommand(0.1, AssignCommand(oGamGuardLuxB, GN_OldDetermineCombatRound(OBJECT_INVALID)));
		AssignCommand(oGamGuardLux, ClearAllActions());
		ChangeToStandardFaction(oGamGuardLux, 1);
		DelayCommand(0.1, AssignCommand(oGamGuardLux, GN_OldDetermineCombatRound(OBJECT_INVALID)));
		AssignCommand(object5, ClearAllActions());
		ChangeToStandardFaction(object5, 1);
		DelayCommand(0.1, AssignCommand(object5, GN_OldDetermineCombatRound(OBJECT_INVALID)));
		SetMinOneHP(o203_Luxa, 0);
		ChangeToStandardFaction(o203_Luxa, 1);
		DelayCommand(0.1, AssignCommand(o203_Luxa, GN_OldDetermineCombatRound(OBJECT_INVALID)));
	}
	else {
		if ((intParam1 == 2)) {
			object o203_Slusk = GetObjectByTag("203_Slusk", 0);
			SetMinOneHP(o203_Luxa, 1);
			DelayCommand(0.1, ChangeToStandardFaction(o203_Luxa, 2));
			DelayCommand(0.1, AssignCommand(o203_Luxa, GN_OldDetermineCombatRound(OBJECT_INVALID)));
			AssignCommand(oGamGuardLuxB, ClearAllActions());
			ChangeToStandardFaction(oGamGuardLuxB, 2);
			DelayCommand(0.1, AssignCommand(oGamGuardLuxB, GN_OldDetermineCombatRound(OBJECT_INVALID)));
			AssignCommand(oGamGuardLux, ClearAllActions());
			ChangeToStandardFaction(oGamGuardLux, 2);
			DelayCommand(0.1, AssignCommand(oGamGuardLux, GN_OldDetermineCombatRound(OBJECT_INVALID)));
			AssignCommand(object5, ClearAllActions());
			ChangeToStandardFaction(object5, 2);
			DelayCommand(0.1, AssignCommand(object5, GN_OldDetermineCombatRound(OBJECT_INVALID)));
		}
	}
}

void main() {
	int nParam1 = GetScriptParameter(1);
	int nParam2 = GetScriptParameter(2);
	if (((nParam1 == 1) && (nParam2 == 2))) {
		SetGlobalNumber("203TEL_ExchangeChoice", 2);
	}
	else {
		if (((nParam1 == 2) && (nParam2 == 1))) {
			SetGlobalNumber("203TEL_ExchangeChoice", 1);
		}
		else {
			if (((nParam1 == 1) && (nParam2 == 1))) {
				SetGlobalNumber("203TEL_ExchangeChoice", 3);
			}
			else {
				if (((nParam1 == 1) && (nParam2 == 0))) {
					SetGlobalNumber("203TEL_ExchangeChoice", 3);
				}
				else {
					if (((nParam1 == 0) && (nParam2 == 1))) {
						SetGlobalNumber("203TEL_ExchangeChoice", 3);
					}
				}
			}
		}
	}
	sub1(nParam1);
	sub103(nParam2);
}
