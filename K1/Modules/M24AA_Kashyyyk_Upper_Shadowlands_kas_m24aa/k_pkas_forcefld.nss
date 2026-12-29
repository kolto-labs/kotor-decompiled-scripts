#include "k_inc_utility"
#include "k_inc_generic"

void main() {
	object oPC = GetFirstPC();
	object oKas24_fieldspeak = GetObjectByTag("kas24_fieldspeak", 0);
	AssignCommand(oKas24_fieldspeak, ActionStartConversation(oPC, "", 0, 0, 0, "", "", "", "", "", ""));
}
