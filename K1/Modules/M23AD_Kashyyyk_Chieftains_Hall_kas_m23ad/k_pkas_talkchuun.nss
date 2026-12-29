#include "k_inc_utility"
#include "k_inc_generic"
#include "k_inc_kas"

void main() {
	object oKas23_gorwook_01 = GetObjectByTag("kas23_gorwook_01", 0);
	object oKas23_wookguard = GetObjectByTag("kas23_wookguard", 0);
	ActionPauseConversation();
	SetGorwookenSpawnGlobal(1);
	SetChuundarTalkGlobal(1);
	DestroyObject(oKas23_gorwook_01, 0.0, 1, 0.0);
	DestroyObject(oKas23_wookguard, 0.0, 1, 0.0);
	ActionWait(1.0);
	ActionResumeConversation();
}
