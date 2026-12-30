#include "k_inc_glob_party"

void main() {
	SetGlobalFadeOut(0.0, 1.0, 0.0, 0.0, 0.0);
	SetGlobalNumber("601DAN_Side", 1);
	SetGlobalNumber("601DAN_Battle_Mili", 1);
	ClearPlayerParty();
	DelayCommand(1.0, StartNewModule("601DAN", "wp_speech_pc", "", "", "", "", "", ""));
}
