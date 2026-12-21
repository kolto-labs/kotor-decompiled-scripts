#include "k_inc_circle"

void main() {
	object oExiting = GetExitingObject();
	if (GetIsPartyLeader(oExiting)) {
		return;
	}
	object oNpc_mandy_sarge = GetObjectByTag("npc_mandy_sarge", 0);
	if (GetLocalBoolean(oNpc_mandy_sarge, 50)) {
		int nGlobal = GetGlobalNumber("403DXN_Battle_Circle");
		switch (nGlobal) {
			case 0:
				if ((GetTag(oExiting) != "npc_davrel")) {
					return;
				}
				break;
			case 1:
				if ((GetTag(oExiting) != "npc_kex")) {
					return;
				}
				break;
			case 2:
				if ((GetTag(oExiting) != "npc_tagren")) {
					return;
				}
				break;
			case 3:
				if ((GetTag(oExiting) != "npc_kelborn")) {
					return;
				}
				break;
			case 4:
				if ((GetTag(oExiting) != "npc_bralor")) {
					return;
				}
				break;
		}
		AurPostString("Exiting...", 5, 5, 5.0);
		SetLocalBoolean(oExiting, 46, 1);
		GiveXPToCreature(GetFirstPC(), ((GetLevelByPosition(1, oExiting) - 1) * 50));
		AssignCommand(oExiting, SurrenderToEnemies());
		CancelCombat(GetFirstPC());
		AssignCommand(oExiting, NoClicksFor(1.2));
		ChangeToStandardFaction(oExiting, 5);
		if ((GetTag(oExiting) == "npc_davrel")) {
			SetGlobalNumber("402DXN_Davrel_Fate", 1);
		}
		WinBattleCircleDuel();
		ResetCircleSpectators();
	}
}
