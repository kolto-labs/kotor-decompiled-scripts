#include "k_inc_fab"

void main()
{
	object oTransition = GetObjectByTag("To_502");
	object oOfficer;
	object oEntering = GetEnteringObject();
	if (oEntering != GetFirstPC())
		return;
	if (GetLoadFromSaveGame())
		return;

	if (!GetLocalBoolean(oTransition, 51) && GetGlobalNumber("500OND_DarkSide_Iziz") == 1 && GetIsObjectValid(oTransition))
	{
		SetLocalBoolean(oTransition, 51, TRUE);
		FAB_Spawn("ds_turret", 1);
		FAB_Spawn("ds_turret", 4);
		FAB_Spawn("ds_turret", 5);
		FAB_Spawn("ds_turret", 7);
		FAB_Spawn("ds_turret", 8);
		FAB_Spawn("ds_turret", 10);
		FAB_Spawn("ds_turret", 11);
		FAB_Spawn("va_tcpt");
		FAB_Spawn("ds_roy_grenade", 1);
		FAB_Spawn("ds_roy_grenade", 2);
		FAB_Spawn("ds_ro_sold_gun", 2);
		FAB_Spawn("ds_ro_sold_gun", 3);
		FAB_Spawn("ds_ro_sold_sarge");
		FAB_Spawn("ds_ro_sold", 2);
		FAB_Spawn("ds_ro_sold", 3);
		FAB_Spawn("ds_ro_sold", 4);
		FAB_Spawn("ds_ro_sold_sp1");
		FAB_Spawn("ds_ro_sold_sp2");
		FAB_Spawn("ds_ro_sold_sp3");
		FAB_Spawn("ds_ro_sold_cow", 1);
		FAB_Spawn("ds_ro_sold_cow", 2);
		FAB_Spawn("ds_ro_sold_cow", 3);
		FAB_Spawn("va_officer");
		FAB_Spawn("ds_va_troop", 1);
		FAB_Spawn("ds_va_troop", 2);
		FAB_Spawn("ds_va_troop", 3);
		FAB_Spawn("ds_va_troop", 4);
	}

	if (!GetLocalBoolean(oTransition, 52) && GetGlobalNumber("500OND_DarkSide_Iziz") != 1 && GetIsObjectValid(oTransition))
	{
		SetLocalBoolean(oTransition, 52, TRUE);
		FAB_Spawn("npc_bostuco");
		FAB_Spawn("n_repsold002");
		FAB_Spawn("n_sithappren001", 1);
		FAB_Spawn("g_darkjedi006");
		FAB_Spawn("sith_soldier", 1);
		FAB_Spawn("sith_soldier", 3);
		FAB_Spawn("vaklu_capt");
		object oGunner = FAB_Spawn("n_vgunner", 1);
		FAB_Spawn("n_vgunner", 2);
		FAB_Spawn("n_vgunner", 3);
		FAB_Spawn("n_vgunner", 5);
		FAB_Spawn("n_vgunner", 6);
		FAB_Spawn("n_vgunner", 9);
		FAB_Spawn("n_vgunner", 10);
		FAB_Spawn("n_vgunner", 12);
		FAB_Spawn("n_vgunner001", 1);
		FAB_Spawn("n_vgunner001", 2);
		FAB_Spawn("vaklu_lt");
		FAB_Spawn("vaklu_sergeant");
		FAB_Spawn("vaklu_sergean001");
		object oSoldier1 = FAB_Spawn("n_vsoldier", 1);
		object oSoldier2 = FAB_Spawn("n_vsoldier", 2);
		object oSoldier3 = FAB_Spawn("n_vsoldier", 3);
		FAB_Spawn("n_vsoldier", 5);
		FAB_Spawn("n_vsoldier", 6);
		FAB_Spawn("n_vsoldier", 7);
		FAB_Spawn("n_vsoldier", 8);
		FAB_Spawn("n_vsoldier", 11);
		FAB_Spawn("n_vsoldier", 12);
		FAB_Spawn("n_vsoldier", 14);
		FAB_Spawn("n_vsoldier", 16);
		FAB_Spawn("n_vsoldier", 18);
		FAB_Spawn("c_boma1", 1);
		FAB_Spawn("c_boma1", 3);
		FAB_Spawn("c_boma1", 4);
	}

	if (!GetLocalBoolean(oTransition, 53) && GetGlobalNumber("500OND_DarkSide_Iziz") == 1)
	{
		if (GetIsObjectValid(GetFirstPC()))
		{
			SetLocalBoolean(oTransition, 53, TRUE);
			oOfficer = GetObjectByTag("va_officer");
			SetMinOneHP(oOfficer, TRUE);
			SetLocalBoolean(oOfficer, 50, TRUE);
			AssignCommand(oOfficer, ActionStartConversation(GetFirstPC()));
		}
	}
	else if (!GetLocalBoolean(oTransition, 60) && GetGlobalNumber("500OND_DarkSide_Iziz") == 0)
	{
		SetLocalBoolean(oTransition, 60, TRUE);
		AurPostString("Starting Conversation with bostuco", 5, 5, 5.0);

		object oBostuco = GetObjectByTag("bostuco");
		SetLocalBoolean(oBostuco, 50, TRUE);
		SetLocalBoolean(oBostuco, 40, TRUE);
		SetMinOneHP(oBostuco, TRUE);
		DestroyObject(GetObjectByTag("g_t_sonic02"));
		DestroyObject(GetObjectByTag("g_t_trap002"));
		DestroyObject(GetObjectByTag("g_t_trap002", 1));
		DestroyObject(GetObjectByTag("g_t_trap002", 2));
		DestroyObject(GetObjectByTag("g_t_trap005"));
		DestroyObject(GetObjectByTag("g_t_trap005", 1));
		DestroyObject(GetObjectByTag("g_t_trap005", 2));
		DestroyObject(GetObjectByTag("g_t_trap008"));
		DestroyObject(GetObjectByTag("g_t_trap008", 1));
		SetEncounterActive(FALSE, GetObjectByTag("ds_barrack_guard"));
		SetEncounterActive(FALSE, GetObjectByTag("ds_barrack_guard", 1));
		SetEncounterActive(FALSE, GetObjectByTag("ds_ramp"));
		SetEncounterActive(FALSE, GetObjectByTag("ds_ramp", 1));
		SetEncounterActive(TRUE, GetObjectByTag("ls_cowards"));
		DestroyObject(GetObjectByTag("ro_plat", 1));
		AssignCommand(oBostuco, ClearAllActions());
		AssignCommand(oBostuco, ActionJumpToLocation(FAB_Behind(GetFirstPC(), 2.5)));
		AssignCommand(oBostuco, ActionStartConversation(GetFirstPC()));
	}
}
