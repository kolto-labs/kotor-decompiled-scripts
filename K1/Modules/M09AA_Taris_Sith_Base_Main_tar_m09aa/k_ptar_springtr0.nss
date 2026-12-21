#include "k_inc_utility"

// Prototypes
void sub4();

void sub2();
void sub1(object objectParam1, object objectParam2, object objectParam3);

void sub4() {
	SignalEvent(GetObjectByTag("tar09_shielddrd", 0), EventUserDefined(3000));
}

void sub2() {
	int int1 = 0;
	object oNPC = GetPartyMemberByIndex(int1);
	while (GetIsObjectValid(oNPC)) {
		if ((GetCurrentHitPoints(oNPC) < 1)) {
			ApplyEffectToObject(0, EffectResurrection(), oNPC, 0.0);
			ApplyEffectToObject(0, EffectHeal(1), oNPC, 0.0);
		}
		(int1++);
		oNPC = GetPartyMemberByIndex(int1);
	}
}

void sub1(object objectParam1, object objectParam2, object objectParam3) {
	object oNPC = GetPartyMemberByIndex(0);
	object object3 = GetPartyMemberByIndex(1);
	object object5 = GetPartyMemberByIndex(2);
	sub2();
	if (GetIsObjectValid(oNPC)) {
		UT_TeleportPartyMember(oNPC, GetLocation(objectParam1));
		AssignCommand(oNPC, SetFacing(GetFacing(objectParam1)));
	}
	if (GetIsObjectValid(object3)) {
		UT_TeleportPartyMember(object3, GetLocation(objectParam2));
		DelayCommand(0.3, AssignCommand(object3, SetFacing(GetFacing(objectParam2))));
	}
	if (GetIsObjectValid(object5)) {
		UT_TeleportPartyMember(object5, GetLocation(objectParam3));
		DelayCommand(0.3, AssignCommand(object5, SetFacing(GetFacing(objectParam3))));
	}
}

void main() {
	object oTar09_shielddrd = GetObjectByTag("tar09_shielddrd", 0);
	sub1(GetObjectByTag("tar09_wppartya", 0), GetObjectByTag("tar09_wppartyb", 0), GetObjectByTag("tar09_wppartyc", 0));
	ChangeToStandardFaction(oTar09_shielddrd, 5);
	AssignCommand(oTar09_shielddrd, ActionPlayAnimation(108, 1.0, 0.0));
	AssignCommand(GetArea(OBJECT_SELF), sub4());
	ActionPauseConversation();
	ActionWait(3.0);
	ActionResumeConversation();
}
