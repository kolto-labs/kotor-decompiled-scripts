#include "k_inc_utility"

void main() {
	object oDan_cut_zuulan = GetObjectByTag("dan_cut_zuulan", 0);
	object oDan_cut_droid1 = GetObjectByTag("dan_cut_droid1", 0);
	object oDan_cut_droid2 = GetObjectByTag("dan_cut_droid2", 0);
	object oNPC = GetPartyMemberByIndex(0);
	object oPartyMember = GetPartyMemberByIndex(1);
	object object11 = GetPartyMemberByIndex(2);
	object oWp_ZuulanBike = GetObjectByTag("wp_ZuulanBike", 0);
	object oDan_zuulan_move2 = GetObjectByTag("dan_zuulan_move2", 0);
	float fFacing = GetFacing(oWp_ZuulanBike);
	float float3 = GetFacing(oDan_zuulan_move2);
	object oDan_alarm_obj = GetObjectByTag("dan_alarm_obj", 0);
	UT_ActionPauseConversation(1.5);
	AssignCommand(oNPC, ClearAllActions());
	DelayCommand(0.3, AssignCommand(oPartyMember, SetFacing(fFacing)));
	DelayCommand(0.4, AssignCommand(object11, SetFacing(fFacing)));
	DelayCommand(0.2, AssignCommand(oDan_cut_zuulan, SetFacing(float3)));
	DelayCommand(0.3, AssignCommand(oDan_cut_droid1, SetFacing(float3)));
	DelayCommand(0.4, AssignCommand(oDan_cut_droid2, SetFacing(float3)));
	DelayCommand(2.0, SoundObjectStop(GetObjectByTag("dan_alarm", 0)));
	DelayCommand(2.0, AssignCommand(oDan_alarm_obj, PlayAnimation(201, 1.0, 0.0)));
}
