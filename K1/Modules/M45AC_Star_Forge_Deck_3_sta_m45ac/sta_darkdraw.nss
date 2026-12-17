#include "k_inc_utility"

void main() {
	object oSta_sith1 = GetObjectByTag("sta_sith1", 0);
	object oSta_sith2 = GetObjectByTag("sta_sith2", 0);
	object oSta_sith3 = GetObjectByTag("sta_sith3", 0);
	object object7 = GetItemPossessedBy(oSta_sith1, "sta_light1");
	object object9 = GetItemPossessedBy(oSta_sith1, "sta_light1");
	object object11 = GetItemPossessedBy(oSta_sith1, "sta_shortlight1");
	object object13 = GetItemPossessedBy(oSta_sith1, "sta_shortlight1");
	UT_ActionPauseConversation(3.9);
	SetLockOrientationInDialog(GetPartyMemberByIndex(0), 0);
	SetLockOrientationInDialog(GetPartyMemberByIndex(1), 0);
	SetLockOrientationInDialog(GetPartyMemberByIndex(2), 0);
	DelayCommand(0.3, AssignCommand(oSta_sith3, ActionEquipMostDamagingMelee(OBJECT_INVALID, 0)));
	DelayCommand(0.8, AssignCommand(oSta_sith2, ActionEquipMostDamagingMelee(OBJECT_INVALID, 0)));
	DelayCommand(2.1, SetDialogPlaceableCamera(10));
	DelayCommand(2.2, AssignCommand(oSta_sith1, ActionEquipItem(object7, 4, 0)));
	DelayCommand(2.2, AssignCommand(oSta_sith1, ActionEquipItem(object11, 5, 0)));
}
