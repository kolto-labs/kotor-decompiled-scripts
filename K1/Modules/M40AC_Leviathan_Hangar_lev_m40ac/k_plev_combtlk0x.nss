#include "k_inc_generic"
#include "k_inc_utility"

void main() {
	object oDarthMalak400 = GetObjectByTag("DarthMalak400", 0);
	object oLev40_blastdoorb = GetObjectByTag("lev40_blastdoorb", 0);
	object oBastila = GetObjectByTag("Bastila", 0);
	object oCarth = GetObjectByTag("Carth", 0);
	object oPc_temp = GetObjectByTag("pc_temp", 0);
	object oMalak_temp = GetObjectByTag("malak_temp", 0);
	object oLev40_wpconfa2 = GetObjectByTag("lev40_wpconfa2", 0);
	object oLev40_wpmalak3 = GetObjectByTag("lev40_wpmalak3", 0);
	object oLev40_wpmalak2 = GetObjectByTag("lev40_wpmalak2", 0);
	UT_ActionPauseConversation(6.0);
	SetNPCAIStyle(oBastila, 0);
	SetCommandable(1, oDarthMalak400);
	AssignCommand(oDarthMalak400, GN_SetSpawnInCondition(SW_FLAG_AI_OFF, 1));
	AssignCommand(oDarthMalak400, ActionJumpToLocation(GetLocation(oMalak_temp)));
	AssignCommand(GetPartyMemberByIndex(0), ActionJumpToLocation(GetLocation(oPc_temp)));
	ChangeToStandardFaction(oCarth, 2);
	ChangeToStandardFaction(oBastila, 2);
	SetLocked(oLev40_blastdoorb, 0);
	AssignCommand(oLev40_blastdoorb, ActionOpenDoor(oLev40_blastdoorb));
	AssignCommand(oDarthMalak400, PlayAnimation(0, 1.0, 0.1));
	DelayCommand(0.1, AssignCommand(oDarthMalak400, JumpToLocation(GetLocation(oLev40_wpmalak3))));
	DelayCommand(0.5, AssignCommand(GetPartyMemberByIndex(0), JumpToLocation(GetLocation(oLev40_wpconfa2))));
	DelayCommand(0.5, AssignCommand(oDarthMalak400, JumpToLocation(GetLocation(oLev40_wpmalak3))));
	DelayCommand(0.5, AssignCommand(GetPartyMemberByIndex(0), JumpToLocation(GetLocation(oLev40_wpconfa2))));
	DelayCommand(1.6, AssignCommand(oDarthMalak400, ActionCastFakeSpellAtLocation(27, GetLocation(GetPartyMemberByIndex(0)), 0)));
	DelayCommand(2.5, ApplyEffectToObject(1, EffectVisualEffect(1018, 0), GetFirstPC(), 6.0));
	DelayCommand(2.5, ApplyEffectToObject(1, EffectWhirlWind(), GetFirstPC(), 7.0));
	DelayCommand(5.0, AssignCommand(oDarthMalak400, ClearAllActions()));
	DelayCommand(4.0, SetDialogPlaceableCamera(18));
	DelayCommand(5.5, AssignCommand(oDarthMalak400, ActionMoveToObject(oLev40_wpmalak2, 1, 1.0)));
}
