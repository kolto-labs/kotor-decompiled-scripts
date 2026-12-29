#include "k_inc_generic"

void main() {
	int nParam1 = GetScriptParameter(1);
	object oTelosDoor3U;
	if ((nParam1 == 1)) {
		SetGlobalNumber("232TEL_Reactor", 1);
		PlayRoomAnimation("232tel01", 2);
	}
	else {
		if ((nParam1 == 2)) {
			oTelosDoor3U = GetObjectByTag("TelosDoor3T", 0);
			SetLocked(oTelosDoor3U, 0);
			AssignCommand(oTelosDoor3U, ActionOpenDoor(oTelosDoor3U));
			object oDrdTank = GetObjectByTag("DrdTank", 0);
			AssignCommand(oDrdTank, ClearAllActions());
			DelayCommand(1.0, AssignCommand(oDrdTank, GN_WalkWayPoints()));
			DelayCommand(1.0, ChangeToStandardFaction(oDrdTank, 1));
		}
		else {
			if ((nParam1 == 3)) {
				oTelosDoor3U = GetObjectByTag("TelosDoor3U", 0);
				SetLocked(oTelosDoor3U, 0);
				AssignCommand(oTelosDoor3U, ActionOpenDoor(oTelosDoor3U));
				int int3 = 0;
				object oTurretI = GetObjectByTag("TurretI", int3);
				while (GetIsObjectValid(oTurretI)) {
					ChangeToStandardFaction(oTurretI, 1);
					(int3++);
					oTurretI = GetObjectByTag("TurretI", int3);
				}
				int int5 = 0;
				object oG_drd_inact = GetObjectByTag("g_drd_inact", int5);
				while (GetIsObjectValid(oG_drd_inact)) {
					AssignCommand(oG_drd_inact, ClearAllActions());
					DelayCommand(0.1, AssignCommand(oG_drd_inact, ActionForceMoveToLocation(GetLocation(GetObjectByTag("WP_inactive_droid", 0)), 0, 30.0)));
					DelayCommand(0.1, ChangeToStandardFaction(oG_drd_inact, 1));
					(int5++);
					oG_drd_inact = GetObjectByTag("g_drd_inact", int5);
				}
			}
			else {
				if ((nParam1 == 4)) {
					object object13 = GetObjectByTag("DrdTank", 0);
					object oWP_DrdTank_01 = GetObjectByTag("WP_DrdTank_01", 0);
					AssignCommand(object13, ClearAllActions());
					AssignCommand(object13, ActionJumpToLocation(GetLocation(oWP_DrdTank_01)));
					AssignCommand(object13, GN_SetSpawnInCondition(SW_FLAG_WAYPOINT_DEACTIVATE, 0));
					AssignCommand(object13, GN_WalkWayPoints());
					DelayCommand(1.0, ChangeToStandardFaction(object13, 1));
				}
			}
		}
	}
}
