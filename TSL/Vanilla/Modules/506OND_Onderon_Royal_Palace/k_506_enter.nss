#include "k_inc_utility"
#include "k_inc_fab"

void main() {
	object oEntering = GetEnteringObject();
	if ((oEntering != GetFirstPC())) {
		return;
	}
	if (GetLoadFromSaveGame()) {
		return;
	}
	object oDoor_gas = GetObjectByTag("ff_outer", 0);
	AurPostString(("500OND_DarkSide_Iziz = " + IntToString(GetGlobalNumber("500OND_DarkSide_Iziz"))), 5, 15, 5.0);
	object oTo_504 = GetObjectByTag("To_504", 0);
	object oVa_officer;
	if ((GetLocalBoolean(oTo_504, 50) || GetLocalBoolean(oTo_504, 43))) {
		return;
	}
	if ((!GetLocalBoolean(oDoor_gas, 40))) {
		if ((GetGlobalNumber("500OND_DarkSide_Iziz") == 0)) {
			SetLocked(oDoor_gas, 0);
			AssignCommand(oDoor_gas, ActionOpenDoor(oDoor_gas));
		}
		else {
			oDoor_gas = GetObjectByTag("ff_inner", 0);
			SetLocked(oDoor_gas, 0);
			AssignCommand(oDoor_gas, ActionOpenDoor(oDoor_gas));
		}
		oDoor_gas = GetObjectByTag("door_gas", 0);
		SetLocked(oDoor_gas, 0);
		oDoor_gas = GetObjectByTag("door_gas", 1);
		SetLocked(oDoor_gas, 0);
		SetLocalBoolean(oDoor_gas, 40, 1);
	}
	if (((GetGlobalNumber("500OND_DarkSide_Iziz") == 0) && (!GetLocalBoolean(oTo_504, 50)))) {
		SetLocalBoolean(oTo_504, 50, 1);
		FAB_Spawn("npc_bostuco", 0);
		FAB_Spawn("n_repsold002", 0);
		FAB_Spawn("va_speaker_002", 1);
		FAB_Spawn("va_speaker_002", 2);
		FAB_Spawn("va_speaker_002", 3);
		FAB_Spawn("si_jedi_appr", 0);
		FAB_Spawn("va_sold_gun", 1);
		FAB_Spawn("va_sold_gun", 2);
		FAB_Spawn("va_speaker_1", 0);
		FAB_Spawn("va_sergeant", 0);
		FAB_Spawn("va_sold_gren001", 0);
		FAB_Spawn("va_sold_gun001", 1);
		FAB_Spawn("va_sold_gun001", 2);
		FAB_Spawn("g_sithcomm003", 0);
		FAB_Spawn("roy_sold", 1);
		FAB_Spawn("roy_sold", 2);
		FAB_Spawn("roy_sold", 3);
		FAB_Spawn("roy_sold", 4);
		FAB_Spawn("vaklu_captain", 0);
		FAB_Spawn("sith_wrangle", 0);
		FAB_Spawn("boma_wrangle", 0);
		FAB_Spawn("maalraas_wrangle", 1);
		FAB_Spawn("maalraas_wrangle", 2);
		if (((!GetLocalBoolean(oTo_504, 40)) && GetIsObjectValid(GetFirstPC()))) {
			oVa_officer = GetObjectByTag("bostuco", 0);
			SetLocalBoolean(oTo_504, 40, 1);
			AssignCommand(oVa_officer, ActionStartConversation(GetFirstPC(), "", 0, 0, 0, "", "", "", "", "", "", 0, 0xFFFFFFFF, 0xFFFFFFFF, 0));
		}
	}
	else {
		if ((!GetLocalBoolean(oTo_504, 43))) {
			SetLocalBoolean(oTo_504, 51, 1);
			if (GetIsObjectValid(GetFirstPC())) {
				SetEncounterActive(0, GetObjectByTag("ls_reinforce", 0));
				SetEncounterActive(0, GetObjectByTag("ls_noncombat", 0));
				SetEncounterActive(0, GetObjectByTag("ls_ro_dining", 0));
				SetEncounterActive(0, GetObjectByTag("ls_va_dining", 0));
				SetEncounterActive(0, GetObjectByTag("ls_va_sith_enc", 0));
				SetEncounterActive(0, GetObjectByTag("ls_va_sith_enc", 1));
				SetEncounterActive(0, GetObjectByTag("ls_va_sith_enc", 2));
				SetEncounterActive(0, GetObjectByTag("ls_vaklu_enc", 0));
				SetEncounterActive(0, GetObjectByTag("ls_vaklu_enc", 1));
				SetEncounterActive(0, GetObjectByTag("ls_vaklu_enc", 2));
				SetEncounterActive(0, GetObjectByTag("ls_vaklu_enc", 3));
				SetEncounterActive(1, GetObjectByTag("ds_droid_encounter", 0));
				SetEncounterActive(1, GetObjectByTag("ds_droid_encounter", 1));
				SetEncounterActive(1, GetObjectByTag("ds_royal_grenade", 0));
				SetEncounterActive(1, GetObjectByTag("ds_royal_troops", 0));
				SetEncounterActive(1, GetObjectByTag("ds_royal_troops", 1));
				SetEncounterActive(1, GetObjectByTag("ds_royal_troops", 2));
				SetEncounterActive(1, GetObjectByTag("ds_royal_troops", 3));
				SetEncounterActive(1, GetObjectByTag("ds_royal_troops", 4));
				SetEncounterActive(1, GetObjectByTag("ds_royal_troops", 5));
				SetEncounterActive(1, GetObjectByTag("ds_sith_chaos", 0));
				SetEncounterActive(1, GetObjectByTag("ds_sith_chaos", 1));
				SetEncounterActive(1, GetObjectByTag("ds_vaklu_enc", 0));
				SetEncounterActive(1, GetObjectByTag("ds_vaklu_enc", 1));
				SetEncounterActive(1, GetObjectByTag("ds_vaklu_enc", 2));
				AssignCommand(GetObjectByTag("royal_corporal", 0), ActionJumpToObject(GetObjectByTag("wp_ds_corp", 0), 1));
				AssignCommand(GetObjectByTag("kadron", 0), ActionJumpToObject(GetObjectByTag("wp_ds_kadron", 0), 1));
				AssignCommand(GetObjectByTag("kavar", 0), ActionJumpToObject(GetObjectByTag("wp_ds_kavar", 0), 1));
				AssignCommand(GetObjectByTag("tobin", 0), ActionJumpToObject(GetObjectByTag("sp_npc_tobin", 0), 1));
				int int13 = 0;
				while ((int13 < 4)) {
					AssignCommand(GetObjectByTag("v_troop", int13), ActionJumpToObject(GetObjectByTag(("sp_vaklu_captain001" + IntToString((int13 + 1))), 0), 1));
					(int13++);
				}
				FAB_Spawn("va_officer", 0);
				FAB_Spawn("ds_si_jedi_appr", 1);
				FAB_Spawn("ds_si_jedi_appr", 2);
				FAB_Spawn("ds_v_troop", 1);
				FAB_Spawn("ds_v_troop", 2);
				FAB_Spawn("ds_v_troop", 3);
				FAB_Spawn("ds_v_troop", 4);
				DestroyObject(GetObjectByTag("sith_drexl", 0), 0.0, 0, 0.0, 0);
				SetLocalBoolean(oTo_504, 43, 1);
			}
			oVa_officer = GetObjectByTag("va_officer", 0);
			AssignCommand(oVa_officer, ActionStartConversation(GetFirstPC(), "", 0, 0, 0, "", "", "", "", "", "", 0, 0xFFFFFFFF, 0xFFFFFFFF, 0));
		}
	}
	int int14 = UT_ObjectCount("vaklu", 0);
}
