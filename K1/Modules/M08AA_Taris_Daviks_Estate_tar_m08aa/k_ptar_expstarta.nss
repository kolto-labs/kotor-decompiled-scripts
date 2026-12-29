#include "k_inc_utility"

void sub1(object objectParam1);

void sub1(object objectParam1) {
	object oArea = GetArea(OBJECT_SELF);
	SignalEvent(objectParam1, EventUserDefined(2000));
}

void main() {
	int int1;
	object object1;
	object oDavik082 = GetObjectByTag("davik082", 0);
	sub1(GetNearestObjectByTag("tar08_wpexplosion", oDavik082, 1));
	ApplyEffectToObject(0, EffectDeath(0, 1), oDavik082, 0.0);
	ActionPauseConversation();
	ActionWait(2.0);
	ActionResumeConversation();
}
