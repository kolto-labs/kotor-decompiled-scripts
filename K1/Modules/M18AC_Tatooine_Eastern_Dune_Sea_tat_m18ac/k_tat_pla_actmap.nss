#include "k_inc_utility"

void main() {
	object oPC = GetFirstPC();
	object oTat18_starspeak = GetObjectByTag("tat18_starspeak", 0);
	AssignCommand(oTat18_starspeak, ActionStartConversation(oPC, "", 0, 0, 1, "", "", "", "", "", ""));
}
