#include "k_inc_tel_b4d4"

void main() {
	SetGlobalNumber("203TEL_B-4D4_PC", 1);
	SetGlobalFadeIn(0.7, 0.2, 0.0, 0.0, 0.0);
	DelayCommand(0.5, SwitchToB4D4());
	DelayCommand(1.0, AssignCommand(GetObjectByTag("203_Habat", 0), ActionStartConversation(GetFirstPC(), "", 0, 0, 0, "", "", "", "", "", "", 0, 0xFFFFFFFF, 0xFFFFFFFF, 0)));
}
