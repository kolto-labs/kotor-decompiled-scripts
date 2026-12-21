#include "k_inc_utility"
#include "k_inc_endgame"

void main() {
	if ((GetGlobalNumber("G_FinalChoice") == 2)) {
		UT_ActionPauseConversation(2.7);
		DelayCommand(2.6, ST_PlayStarForgeUnderAttack());
		DelayCommand(0.7, SetGlobalFadeOut(0.0, 2.0, 0.0, 0.0, 0.0));
	}
	else {
		UT_ActionPauseConversation(4.7);
		DelayCommand(4.6, ST_PlayRepublicDies());
		DelayCommand(2.7, SetGlobalFadeOut(0.0, 2.0, 0.0, 0.0, 0.0));
	}
}
