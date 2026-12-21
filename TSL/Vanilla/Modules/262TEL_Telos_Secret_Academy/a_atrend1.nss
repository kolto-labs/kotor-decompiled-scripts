#include "k_inc_ai_old"

void StartAtrisFight(object oFighter) {
	ChangeToStandardFaction(oFighter, STANDARD_FACTION_HOSTILE_1);
	AssignCommand(oFighter, GN_OldDetermineCombatRound(GetFirstPC()));
}

void main() {
	int nScene = GetScriptParameter(1);
	object oLeader = GetPartyLeader();
	object oAtris = GetObjectByTag("Atris", 0);
	switch (nScene) {
		case 0:
			SetGlobalFadeIn(0.1, 2.0, 0.0, 0.0, 0.0);
			break;
		case 1:
			DelayCommand(1.0, AssignCommand(oAtris, ActionMoveToObject(GetWaypointByTag("wp_atris_atrend1"), 0, 1.0)));
			break;
		case 2:
			{
				object oCouncilRoom = GetObjectByTag("MedChamber", 0);
				AssignCommand(oCouncilRoom, ActionCloseDoor(oCouncilRoom));
				SetLocked(oCouncilRoom, 1);
				oCouncilRoom = GetObjectByTag("CouncilRoom", 0);
				AssignCommand(oCouncilRoom, ActionCloseDoor(oCouncilRoom));
				SetLocked(oCouncilRoom, 1);
				DelayCommand(1.0, StartAtrisFight(oAtris));
			}
			break;
	}
}
