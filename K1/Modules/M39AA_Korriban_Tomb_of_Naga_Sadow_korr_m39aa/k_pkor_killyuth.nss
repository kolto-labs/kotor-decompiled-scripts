#include "k_inc_utility"
#include "k_inc_generic_v1"

void main() {
	object oSpeaker = GetPCSpeaker();
	UT_DarkHigh(oSpeaker);
	SetGlobalNumber("KOR_FINAL_TEST", 4);
	object oKor39_yuthura = GetObjectByTag("kor39_yuthura", 0);
	ChangeToStandardFaction(oKor39_yuthura, 1);
	SetMinOneHP(OBJECT_SELF, 0);
	DelayCommand(0.5, GN_DetermineCombatRound(oSpeaker));
}
