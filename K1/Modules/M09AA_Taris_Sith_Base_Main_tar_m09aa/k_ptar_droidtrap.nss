#include "k_inc_utility"

void main() {
	object oTar09_traptalker = GetObjectByTag("tar09_traptalker", 0);
	NoClicksFor(0.7);
	DelayCommand(0.5, AssignCommand(oTar09_traptalker, ActionStartConversation(oTar09_traptalker, "", 0, 0, 0, "", "", "", "", "", "")));
}
