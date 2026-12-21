#include "k_inc_utility"
#include "k_inc_tar_estate"

void main() {
	int nUnused;
	object oUnused;
	object oDavik = GetObjectByTag("davik082", 0);
	FireExplosion(GetNearestObjectByTag("tar08_wpexplosion", oDavik, 1));
	ApplyEffectToObject(0, EffectDeath(0, 1), oDavik, 0.0);
	ActionPauseConversation();
	ActionWait(2.0);
	ActionResumeConversation();
}
