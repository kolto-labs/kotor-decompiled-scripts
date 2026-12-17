#include "k_inc_utility"

void main() {
	object oSta_turret_door = GetObjectByTag("sta_turret_door", 0);
	int nAmount = UT_DeterminesItemCost(8, 0);
	UT_RemoveComputerSpikes(nAmount);
	UT_SetPlotBooleanFlag(GetModule(), SW_PLOT_COMPUTER_DEACTIVATE_TURRETS, 1);
	object oSta_turret1 = GetObjectByTag("sta_turret1", 0);
	object oSta_turret2 = GetObjectByTag("sta_turret2", 0);
	object oSta_turret3 = GetObjectByTag("sta_turret3", 0);
	object oSta_turret4 = GetObjectByTag("sta_turret4", 0);
	object oSta_turret5 = GetObjectByTag("sta_turret5", 0);
	object oSta_turret6 = GetObjectByTag("sta_turret6", 0);
	object oSta_turret7 = GetObjectByTag("sta_turret7", 0);
	object oSta_turret8 = GetObjectByTag("sta_turret8", 0);
	object oSta_turret9 = GetObjectByTag("sta_turret9", 0);
	object oSta_turret10 = GetObjectByTag("sta_turret10", 0);
	object oSta_turret11 = GetObjectByTag("sta_turret11", 0);
	object oSta_turret12 = GetObjectByTag("sta_turret12", 0);
	object oSta_turret13 = GetObjectByTag("sta_turret13", 0);
	object oSta_turret14 = GetObjectByTag("sta_turret14", 0);
	object oSta_turret15 = GetObjectByTag("sta_turret15", 0);
	object oSta_turret16 = GetObjectByTag("sta_turret16", 0);
	ChangeToStandardFaction(oSta_turret1, 5);
	ChangeToStandardFaction(oSta_turret2, 5);
	ChangeToStandardFaction(oSta_turret3, 5);
	ChangeToStandardFaction(oSta_turret5, 5);
	ChangeToStandardFaction(oSta_turret6, 5);
	ChangeToStandardFaction(oSta_turret8, 5);
	ChangeToStandardFaction(oSta_turret12, 5);
	ChangeToStandardFaction(oSta_turret13, 5);
	ChangeToStandardFaction(oSta_turret14, 5);
	ChangeToStandardFaction(oSta_turret15, 5);
	ChangeToStandardFaction(oSta_turret16, 5);
	effect efVisual = EffectVisualEffect(4003, 0);
	DelayCommand(0.1, ApplyEffectToObject(1, efVisual, oSta_turret1, 3.0));
	DelayCommand(1.3, ApplyEffectToObject(1, efVisual, oSta_turret2, 3.0));
	DelayCommand(1.7, ApplyEffectToObject(1, efVisual, oSta_turret3, 3.0));
	DelayCommand(0.90000004, ApplyEffectToObject(1, efVisual, oSta_turret5, 3.0));
	DelayCommand(0.2, ApplyEffectToObject(1, efVisual, oSta_turret6, 3.0));
	DelayCommand(2.5, ApplyEffectToObject(1, efVisual, oSta_turret8, 3.0));
	DelayCommand(1.9, ApplyEffectToObject(1, efVisual, oSta_turret12, 3.0));
	DelayCommand(0.2, ApplyEffectToObject(1, efVisual, oSta_turret13, 3.0));
	DelayCommand(2.5, ApplyEffectToObject(1, efVisual, oSta_turret14, 3.0));
	DelayCommand(0.6, ApplyEffectToObject(1, efVisual, oSta_turret15, 3.0));
	DelayCommand(1.3, ApplyEffectToObject(1, efVisual, oSta_turret16, 3.0));
	SetLocked(oSta_turret_door, 0);
	AssignCommand(oSta_turret_door, ActionOpenDoor(OBJECT_SELF));
}
