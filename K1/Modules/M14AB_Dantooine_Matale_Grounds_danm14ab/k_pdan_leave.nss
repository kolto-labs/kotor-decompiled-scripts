#include "k_inc_utility"

void main() {
	object oDan_cut_zuulan = GetObjectByTag("dan_cut_zuulan", 0);
	object oDan_cut_droid1 = GetObjectByTag("dan_cut_droid1", 0);
	object oDan_cut_droid2 = GetObjectByTag("dan_cut_droid2", 0);
	object oDan_party_jump0 = GetObjectByTag("dan_party_jump0", 0);
	object oDan_party_jump1 = GetObjectByTag("dan_party_jump1", 0);
	object oDan_droid2_move = GetObjectByTag("dan_droid2_move", 0);
	UT_ActionPauseConversation(10.0);
	UT_TeleportWholeParty(oDan_party_jump0, oDan_party_jump1, oDan_droid2_move);
	float fFacing = GetFacing(GetObjectByTag("dan_sit_wp", 0));
	vector vPosition = GetPosition(GetObjectByTag("dan_sit_wp", 0));
	vector struct4 = Vector(vPosition.x, vPosition.y, (vPosition.z + 0.3));
	location location1 = Location(struct4, fFacing);
	DelayCommand(1.0, PlaySound("mgs_pwrup"));
	DelayCommand(2.8, PlaySound("mgs_thrustloop01"));
	CreateObject(64, "sitting_zuulan", location1, 0);
	DelayCommand(0.1, AssignCommand(GetObjectByTag("sitting_zuulan", 0), PlayAnimation(206, 1.0, 0.0)));
	DelayCommand(5.0, SetDialogPlaceableCamera(13));
	SetMinOneHP(oDan_cut_zuulan, 0);
	SetPlotFlag(GetObjectByTag("zuulanspeeder", 0), 0);
	DelayCommand(10.0, DestroyObject(oDan_cut_zuulan, 0.0, 0, 0.0));
	DelayCommand(8.0, DestroyObject(GetObjectByTag("sitting_zuulan", 0), 0.0, 0, 0.0));
	DelayCommand(8.0, DestroyObject(GetObjectByTag("zuulanspeeder", 0), 0.0, 0, 0.0));
	DelayCommand(8.0, DestroyObject(GetObjectByTag("dan_alarm_obj", 0), 0.0, 0, 0.0));
	SetGlobalFadeOut(8.0, 0.0, 0.0, 0.0, 0.0);
	DelayCommand(10.0, SetGlobalFadeIn(0.0, 2.0, 0.0, 0.0, 0.0));
	DestroyObject(oDan_cut_droid1, 0.0, 0, 0.0);
	DestroyObject(oDan_cut_droid2, 0.0, 0, 0.0);
	DelayCommand(7.8, PlaySound("mgs_godsthrst"));
}
