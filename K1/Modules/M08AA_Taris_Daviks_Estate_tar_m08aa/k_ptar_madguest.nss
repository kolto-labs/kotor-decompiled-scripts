#include "k_inc_utility"

void main() {
	object oOpener = GetLastOpenedBy();
	AssignCommand(GetObjectByTag("tar08_davikguest03", 0), ActionStartConversation(oOpener, "", 0, 0, 1, "", "", "", "", "", ""));
 }
