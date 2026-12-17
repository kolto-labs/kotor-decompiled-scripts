#include "k_inc_utility"
#include "k_inc_debug"
#include "k_inc_endgame"

void main() {
	if ((!UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_10))) {
		SetGlobalFadeOut(0.0, 0.5, 0.0, 0.0, 0.0);
		location lLocation = GetLocation(OBJECT_SELF);
		object oSta_bastila = GetObjectByTag("sta_bastila", 0);
		UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_10, 1);
		CreateObject(32, "g_lastlocal", lLocation, 0);
		object oK45_door_bast1 = GetObjectByTag("k45_door_bast1", 0);
		object oK45_door_bast2 = GetObjectByTag("k45_door_bast2", 0);
		AssignCommand(oK45_door_bast2, ActionCloseDoor(OBJECT_SELF));
		DelayCommand(0.1, SetLocked(oK45_door_bast2, 0));
		int nGlobal = GetGlobalNumber("Sta_BastConversion");
		SetGlobalBoolean("K_PSTA_BASTSAVE", 1);
		Db_PostString(("Bast Conversion = " + IntToString(nGlobal)), 10, 10, 4.0);
		ChangeToStandardFaction(oSta_bastila, 2);
		SetGlobalBoolean("STA_BASTILA_STUNT", 1);
		DelayCommand(0.2, ApplyEffectToObject(0, EffectHeal(50), oSta_bastila, 0.0));
		DelayCommand(0.5, AssignCommand(oSta_bastila, ClearAllActions()));
		DelayCommand(0.5, AssignCommand(oSta_bastila, JumpToLocation(GetLocation(GetObjectByTag("STA_BAST_JUMP", 0)))));
		DelayCommand(0.8, AssignCommand(oSta_bastila, SignalEvent(OBJECT_SELF, EventUserDefined(8888))));
		DelayCommand(1.0, ST_PlayBastilaLight());
	}
}
