#include "k_inc_generic"
#include "k_inc_utility"

void sub2(object objectParam1);

void sub2(object objectParam1) {
	object oDarthMalak400 = GetObjectByTag("DarthMalak400", 0);
	int int1 = UT_GetNPCCode(objectParam1);
	RemovePartyMember(int1);
	SetCommandable(0, objectParam1);
	ApplyEffectToObject(1, EffectForcePushTargeted(GetLocation(oDarthMalak400), 0), objectParam1, 0.5);
	ApplyEffectToObject(2, EffectParalyze(), objectParam1, 0.0);
	ApplyEffectToObject(2, EffectVisualEffect(2008, 0), objectParam1, 0.0);
}

void main() {
	object oDarthMalak400 = GetObjectByTag("DarthMalak400", 0);
	object oLev40_blastdoorb = GetObjectByTag("lev40_blastdoorb", 0);
	object oLev40_wpconfa = GetObjectByTag("lev40_wpconfa", 0);
	object oLev40_wpmalak = GetObjectByTag("lev40_wpmalak", 0);
	UT_ActionPauseConversation(4.0);
	SetLocked(oLev40_blastdoorb, 0);
	AssignCommand(oLev40_blastdoorb, ActionOpenDoor(oLev40_blastdoorb));
	SetPartyLeader((-1));
	SignalEvent(oDarthMalak400, EventUserDefined(3000));
	DelayCommand(1.0, AssignCommand(oDarthMalak400, ActionCastFakeSpellAtObject(27, GetPartyMemberByIndex(0), 0)));
	DelayCommand(1.5, ApplyEffectToObject(1, EffectForcePushTargeted(GetLocation(oDarthMalak400), 0), GetPartyMemberByIndex(0), 0.5));
	DelayCommand(1.5, ApplyEffectToObject(2, EffectWhirlWind(), GetPartyMemberByIndex(0), 12.0));
	DelayCommand(1.0, sub2(GetObjectByTag("bastila", 0)));
	DelayCommand(1.0, sub2(GetObjectByTag("carth", 0)));
	DelayCommand(1.5, AssignCommand(oDarthMalak400, ActionMoveToObject(GetObjectByTag("lev40_wpmalak2", 0), 1, 1.0)));
}
