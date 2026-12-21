#include "k_inc_utility"

void main() {
	UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_10, 1);
	object oZuulanspeeder = GetObjectByTag("zuulanspeeder", 0);
	location lLocation = GetLocation(GetObjectByTag("wp_ZuulanSpeeder", 0));
	location location3 = GetLocation(GetObjectByTag("wp_ZuulanSpeeder_flame", 0));
	location location5 = GetLocation(GetObjectByTag("dan_zuulan_move", 0));
	object oDan_cut_zuulan = GetObjectByTag("dan_cut_zuulan", 0);
	object oDan_cut_droid1 = GetObjectByTag("dan_cut_droid1", 0);
	object oDan_cut_droid2 = GetObjectByTag("dan_cut_droid2", 0);
	object oDan_fire_sound = GetObjectByTag("dan_fire_sound", 0);
	UT_ActionPauseConversation(7.0);
	SetPlotFlag(oZuulanspeeder, 0);
	SetMinOneHP(oDan_cut_zuulan, 0);
	AssignCommand(oDan_cut_zuulan, SetFacingPoint(GetPosition(oDan_cut_droid2)));
	DelayCommand(0.5, AssignCommand(oDan_cut_zuulan, PlayAnimation(5, 1.0, 4.0)));
	DelayCommand(2.45, PlaySound("cs_grenbeep"));
	DelayCommand(2.8, ApplyEffectAtLocation(0, EffectVisualEffect(3003, 0), location3, 0.0));
	DelayCommand(3.0, SetDialogPlaceableCamera(10));
	DelayCommand(3.0, ApplyEffectToObject(0, EffectDamage(1000, 8, 0), oZuulanspeeder, 0.0));
	DelayCommand(3.0, DestroyObject(GetObjectByTag("dan_alarm_obj", 0), 0.0, 0, 0.0));
	DelayCommand(3.0, UT_CreateObject(64, "zuulanspeeder2", lLocation));
	DelayCommand(3.0, UT_CreateObject(64, "dan_speeder_flam", location3));
	DelayCommand(3.0, ApplyEffectToObject(0, EffectDeath(0, 1), oDan_cut_zuulan, 0.0));
	DelayCommand(3.2, ApplyEffectToObject(0, EffectDeath(0, 1), oDan_cut_droid1, 0.0));
	DelayCommand(3.3, ApplyEffectToObject(0, EffectDeath(0, 1), oDan_cut_droid2, 0.0));
	DelayCommand(3.0, SoundObjectPlay(oDan_fire_sound));
}
