#include "k_inc_utility"

void PlayDuelCrowdReaction() {
	object oCrowd = GetObjectByTag("tar_duel_crowd2", 0);
	SoundObjectPlay(oCrowd);
	DelayCommand(5.0, SoundObjectStop(oCrowd));
}

void main() {
	object oGerlon = GetObjectByTag("GerlonTwof021", 0);
	UT_ActionPauseConversation(11.0);
	DelayCommand(8.3, PlayDuelCrowdReaction());
	DelayCommand(8.4, AssignCommand(oGerlon, PlayAnimation(107, 1.0, 0.0)));
}
