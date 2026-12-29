#include "k_inc_utility"
#include "k_inc_stunt"
#include "k_inc_debug"

void sub9();
void sub5();
void sub2();

void sub9() {
	int int1 = 0;
	while (GetIsObjectValid(GetObjectByTag("gizka", int1))) {
		DelayCommand(0.2, DestroyObject(GetObjectByTag("gizka", int1), 0.0, 0, 0.0));
		(int1++);
		Db_PostString(("Destroy Gizka " + IntToString(int1)), 5, 5, 1.0);
	}
	int int3;
	int int4 = 0;
	if (GetGlobalNumber("EBO_GIZKA_PLOT") == 1) {
		SetGlobalNumber("GizkaMultiplier", (GetGlobalNumber("GizkaMultiplier") + 1));
		int3 = ((GetGlobalNumber("GizkaMultiplier") + 1) * 3);
		if (int3 >= 15) {
			int3 = 15;
		}
		while (int4 <= int3) {
			Db_PostString(("Spawn Gizka " + IntToString(int3)), 7, 7, 1.0);
			(int4++);
			{
				location location1;
				if (int1 < 10) {
				location1 = GetLocation(GetObjectByTag((("wp_Gizka_" + "0") + IntToString(int4)), 0));
				}
				else {
				location1 = GetLocation(GetObjectByTag(("wp_Gizka_" + IntToString(int4)), 0));
				}
				CreateObject(1, "g_gizka016", location1, 0);
			}
		}
	}
	DelayCommand(0.2, DestroyObject(GetObjectByTag("Sasha", 0), 0.0, 0, 0.0));
	DelayCommand(0.2, DestroyObject(GetObjectByTag("LurArka", 0), 0.0, 0, 0.0));
	if ((GetGlobalNumber("Ebo_Sasha_State") >= 40) && (GetGlobalNumber("Ebo_Sasha_State") < 99)) {
		DelayCommand(0.5, UT_CreateObject(1, "Sasha", GetLocation(GetObjectByTag("SashaSpawn", 0))));
	}
	if (GetGlobalNumber("EBO_LURARKA") == 4) {
		DelayCommand(0.5, UT_CreateObject(1, "LurArka", GetLocation(GetObjectByTag("SashaSpawn", 0))));
		DelayCommand(0.6, AssignCommand(GetObjectByTag("LurArka", 0), ActionStartConversation(GetFirstPC(), "", 0, 0, 0, "", "", "", "", "", "")));
	}
	int nGlobal = GetGlobalNumber("EBO_MYSTERY_BOX");
	object oEBO_MysteryBox = GetObjectByTag("EBO_MysteryBox", 0);
	if ((nGlobal == 5) && (!GetIsObjectValid(oEBO_MysteryBox))) {
		object oEBO_MYSTERY_SPAWN = GetWaypointByTag("EBO_MYSTERY_SPAWN");
		location lLoc = GetLocation(oEBO_MYSTERY_SPAWN);
		DelayCommand(0.5, UT_CreateObject(64, "g_pebn_mystery", lLoc));
	}
	else {
		if ((nGlobal == 99) && GetIsObjectValid(oEBO_MysteryBox)) {
			DestroyObject(oEBO_MysteryBox, 0.0, 0, 0.0);
		}
	}
}

void sub5() {
	object oZaalbar = GetObjectByTag("bastila", 0);
	if (GetIsObjectValid(oZaalbar)) {
		DestroyObject(oZaalbar, 0.0, 0, 0.0);
	}
	oZaalbar = GetObjectByTag("cand", 0);
	if (GetIsObjectValid(oZaalbar)) {
		DestroyObject(oZaalbar, 0.0, 0, 0.0);
	}
	oZaalbar = GetObjectByTag("carth", 0);
	if (GetIsObjectValid(oZaalbar)) {
		DestroyObject(oZaalbar, 0.0, 0, 0.0);
	}
	oZaalbar = GetObjectByTag("hk47", 0);
	if (GetIsObjectValid(oZaalbar)) {
		DestroyObject(oZaalbar, 0.0, 0, 0.0);
	}
	oZaalbar = GetObjectByTag("jolee", 0);
	if (GetIsObjectValid(oZaalbar)) {
		DestroyObject(oZaalbar, 0.0, 0, 0.0);
	}
	oZaalbar = GetObjectByTag("juhani", 0);
	if (GetIsObjectValid(oZaalbar)) {
		DestroyObject(oZaalbar, 0.0, 0, 0.0);
	}
	oZaalbar = GetObjectByTag("mission", 0);
	if (GetIsObjectValid(oZaalbar)) {
		DestroyObject(oZaalbar, 0.0, 0, 0.0);
	}
	oZaalbar = GetObjectByTag("t3m4", 0);
	if (GetIsObjectValid(oZaalbar)) {
		DestroyObject(oZaalbar, 0.0, 0, 0.0);
	}
	oZaalbar = GetObjectByTag("zaalbar", 0);
	if (GetIsObjectValid(oZaalbar)) {
		DestroyObject(oZaalbar, 0.0, 0, 0.0);
	}
}

void sub2() {
	int nGlobal = GetGlobalNumber("K_CURRENT_PLANET");
	if (GetGlobalBoolean("K_SPACE_SKYBOX_ON") == TRUE) {
		ST_MyPrintString("Firing Anim 09 for Space");
		PlayRoomAnimation("m12aa_01q", 9);
		SetGlobalBoolean("K_SPACE_SKYBOX_ON", 0);
	}
	else {
		if (nGlobal == 15) {
			ST_MyPrintString("Firing Anim 02 for Dantooine");
			PlayRoomAnimation("m12aa_01q", 2);
		}
		else {
			if (nGlobal == 20) {
				ST_MyPrintString("Firing Anim 01 for Kashyyyk");
				PlayRoomAnimation("m12aa_01q", 1);
			}
			else {
				if (nGlobal == 25) {
					ST_MyPrintString("Firing Anim 06 for Manaan");
					PlayRoomAnimation("m12aa_01q", 6);
				}
				else {
					if (nGlobal == 30) {
						ST_MyPrintString("Firing Anim 05 for Korriban");
						PlayRoomAnimation("m12aa_01q", 5);
					}
					else {
						if (nGlobal == 35) {
							ST_MyPrintString("Firing Anim 04 for Tatooine");
							PlayRoomAnimation("m12aa_01q", 4);
						}
						else {
							if (nGlobal == 40) {
								ST_MyPrintString("Firing Anim 08 for Leviathan");
								PlayRoomAnimation("m12aa_01q", 8);
							}
							else {
								if (nGlobal == 45) {
									ST_MyPrintString("Firing Anim 07 for Unknown World");
									PlayRoomAnimation("m12aa_01q", 7);
								}
								else {
									if (nGlobal == 50) {
										ST_MyPrintString("Firing Anim 03 for Star Forge");
										PlayRoomAnimation("m12aa_01q", 3);
									}
									else {
										if (nGlobal > 50) {
											ST_MyPrintString("Firing Anim 10 for all live content planets");
											PlayRoomAnimation("m12aa_01q", 10);
										}
										else {
											PlayRoomAnimation("m12aa_01q", 9);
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

void main() {
	if (GetLoadFromSaveGame() == 0) {
		Db_MyPrintString("Run enter script");
		location location1;
		object oPebn_zaalbar;
		object oZaalbar;
		int int2 = 0;
		DelayCommand(0.5, sub2());
		UT_ClearAllPartyMembers();
		DelayCommand(0.2, sub5());
		SetGlobalBoolean("K_AT_EBON_HAWK", 1);
		if (IsAvailableCreature(0) && (GetGlobalBoolean("DAN_BASTILA_AT_JEDI") == FALSE)) {
			oZaalbar = GetObjectByTag("bastila", 0);
			oPebn_zaalbar = GetWaypointByTag("pebn_bastila");
			location1 = GetLocation(oPebn_zaalbar);
			if (GetIsObjectValid(oPebn_zaalbar)) {
				DelayCommand(0.5, UT_SpawnAvailableNPC(0, location1));
				DelayCommand(2.0, SaveNPCState(0));
			}
		}
		if (IsAvailableCreature(1)) {
			oZaalbar = GetObjectByTag("cand", 0);
			oPebn_zaalbar = GetWaypointByTag("pebn_canderous");
			location1 = GetLocation(oPebn_zaalbar);
			if (GetIsObjectValid(oPebn_zaalbar)) {
				DelayCommand(0.5, UT_SpawnAvailableNPC(1, location1));
				DelayCommand(2.0, SaveNPCState(1));
			}
		}
		if (IsAvailableCreature(2) && (GetGlobalBoolean("DAN_CARTH_AT_JEDI") == FALSE)) {
			oZaalbar = GetObjectByTag("carth", 0);
			oPebn_zaalbar = GetWaypointByTag("pebn_carth");
			location1 = GetLocation(oPebn_zaalbar);
			if (GetIsObjectValid(oPebn_zaalbar)) {
				DelayCommand(0.5, UT_SpawnAvailableNPC(2, location1));
				DelayCommand(2.0, SaveNPCState(2));
			}
		}
		if (IsAvailableCreature(3)) {
			oZaalbar = GetObjectByTag("hk47", 0);
			oPebn_zaalbar = GetWaypointByTag("pebn_hk47");
			location1 = GetLocation(oPebn_zaalbar);
			if (GetIsObjectValid(oPebn_zaalbar)) {
				DelayCommand(0.5, UT_SpawnAvailableNPC(3, location1));
				DelayCommand(2.0, SaveNPCState(3));
			}
		}
		if (IsAvailableCreature(4)) {
			oZaalbar = GetObjectByTag("jolee", 0);
			oPebn_zaalbar = GetWaypointByTag("pebn_jolee");
			location1 = GetLocation(oPebn_zaalbar);
			if (GetIsObjectValid(oPebn_zaalbar)) {
				DelayCommand(0.5, UT_SpawnAvailableNPC(4, location1));
				DelayCommand(2.0, SaveNPCState(4));
			}
		}
		if (IsAvailableCreature(5)) {
			oZaalbar = GetObjectByTag("juhani", 0);
			oPebn_zaalbar = GetWaypointByTag("pebn_juhani");
			location1 = GetLocation(oPebn_zaalbar);
			if (GetIsObjectValid(oPebn_zaalbar)) {
				DelayCommand(0.5, UT_SpawnAvailableNPC(5, location1));
				DelayCommand(1.0, ClearAllEffects());
			}
		}
		if (IsAvailableCreature(6)) {
			oZaalbar = GetObjectByTag("mission", 0);
			oPebn_zaalbar = GetWaypointByTag("pebn_mission");
			location1 = GetLocation(oPebn_zaalbar);
			if (GetIsObjectValid(oPebn_zaalbar)) {
				DelayCommand(0.5, UT_SpawnAvailableNPC(6, location1));
				DelayCommand(2.0, SaveNPCState(6));
			}
		}
		if (IsAvailableCreature(7)) {
			oZaalbar = GetObjectByTag("t3m4", 0);
			oPebn_zaalbar = GetWaypointByTag("pebn_t3m4");
			location1 = GetLocation(oPebn_zaalbar);
			if (GetIsObjectValid(oPebn_zaalbar)) {
				DelayCommand(0.5, UT_SpawnAvailableNPC(7, location1));
				DelayCommand(2.0, SaveNPCState(7));
			}
		}
		if (IsAvailableCreature(8) && (GetGlobalBoolean("tat_ZaalbarTaken") == FALSE)) {
			oZaalbar = GetObjectByTag("zaalbar", 0);
			oPebn_zaalbar = GetWaypointByTag("pebn_zaalbar");
			location1 = GetLocation(oPebn_zaalbar);
			if (GetIsObjectValid(oPebn_zaalbar)) {
				DelayCommand(0.5, UT_SpawnAvailableNPC(8, location1));
				DelayCommand(2.0, SaveNPCState(8));
			}
		}
		DelayCommand(1.0, UT_HealAllPartyNPCs());
		sub9();
		SetGlobalNumber("K_SWG_BASTILA_LEVEL", 0);
		SetGlobalNumber("K_SWG_JOLEE_LEVEL", 0);
		SetGlobalNumber("K_SWG_CARTH_LEVEL", 0);
	}
}
