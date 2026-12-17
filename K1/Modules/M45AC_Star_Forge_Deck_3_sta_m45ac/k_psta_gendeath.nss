#include "k_inc_utility"
#include "k_inc_debug"

void main() {
	object oNearestSta_invis_beam6 = GetNearestObjectByTag("sta_invis_beam6", OBJECT_SELF, 1);
	location lLocation = GetLocation(oNearestSta_invis_beam6);
	effect efVisual = EffectVisualEffect(3003, 0);
	effect eVisual = EffectVisualEffect(1007, 0);
	UT_ActionPauseConversation(5.5);
	DelayCommand(0.7, ApplyEffectAtLocation(0, efVisual, lLocation, 0.0));
	DelayCommand(0.8, UT_CreateObject(64, "sta_smoke", lLocation));
	int nGlobal = GetGlobalNumber("STA_GENERATORS");
	nGlobal = (nGlobal + 1);
	SetGlobalNumber("STA_GENERATORS", nGlobal);
	UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, 1);
	Db_PostString(("Generators Dead: " + IntToString(nGlobal)), 10, 10, 5.0);
	if ((nGlobal >= 6)) {
		object oK45_door_malak = GetObjectByTag("k45_door_malak", 0);
		SetLocked(oK45_door_malak, 0);
		DelayCommand(2.9, PlaySound("cs_sfgenstop"));
		DelayCommand(3.0, SoundObjectPlay(GetObjectByTag("sta_generator", 0)));
		DelayCommand(3.0, SetDialogPlaceableCamera(6));
		DelayCommand(3.2, AssignCommand(oK45_door_malak, ActionOpenDoor(OBJECT_SELF)));
	}
	else {
		DelayCommand(5.5, SetGlobalBoolean("STA_DROID_STAND", 0));
		DelayCommand(5.5, ChangeFactionByFaction(4, 1));
	}
	PlayAnimation(200, 1.0, 0.0);
}
