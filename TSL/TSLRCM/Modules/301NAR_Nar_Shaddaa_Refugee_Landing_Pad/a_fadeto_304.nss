#include "k_inc_disguise"

// Prototypes
void sub1();

void sub1() {
	object oMira = GetObjectByTag("Mira", 0);
	DestroyObject(oMira, 0.0, 0, 0.0, 0);
	AddAvailableNPCByTemplate(7, "p_mira");
	SwitchPlayerCharacter(7);
}

void main() {
	SetGlobalFadeOut(0.0, 1.0, 0.0, 0.0, 0.0);
	DelayCommand(1.0, sub1());
	object oInvisoKreia = GetObjectByTag("InvisoKreia", 0);
	AssignCommand(oInvisoKreia, DelayCommand(1.1, SetPlayerRestrictMode(1)));
	AssignCommand(oInvisoKreia, DelayCommand(1.1, SetGlobalBoolean("G_PER_In_Space_Suit", 1)));
	NoClicksFor(1.5);
	AssignCommand(oInvisoKreia, DelayCommand(1.1, DonSpaceSuit()));
	AssignCommand(oInvisoKreia, DelayCommand(2.0, StartNewModule("304NAR", "", "", "", "", "", "", "")));
}
