#include "k_inc_lev"

void SwitchPlayer(int nChar) {
	SwitchPlayerCharacter(nChar);

	switch (nChar)
		{
			case 3:
				// Jail breaker is HK.
			case 7:
				// Jail breaker is T3.
			case 5:
				// Jail breaker is Juhani.
				break;
			case 1:
				// Jail breaker is Canderous.
				DelayCommand(1.0, LEV_StripCharacter(GetFirstPC(), GetObjectByTag("lev40_patgear", 0)));
				break;
			default:
				// Jail breaker is Mission or Jolee.
				DelayCommand(1.0, LEV_StripCharacter(GetFirstPC(), GetObjectByTag("lev40_ptylocker", 0)));
				break;
		}

}

void main() {

	switch (GetGlobalNumber("lev_escape"))
		{
			case 1:
				SwitchPlayer(NPC_MISSION);
				break;
			case 2:
				SwitchPlayer(NPC_T3_M4);
				break;
			case 3:
				SwitchPlayer(NPC_JOLEE);
				break;
			case 4:
				SwitchPlayer(NPC_CANDEROUS);
				break;
			case 5:
				SwitchPlayer(NPC_JUHANI);
				break;
			case 6:
				SwitchPlayer(NPC_HK_47);
				break;
		}

	ActionPauseConversation();
	ActionWait(3.0);
	ActionResumeConversation();
}
