#include "k_inc_utility"

 void main() {
 	object object1 = GetLastOpenedBy();
 	AssignCommand(GetObjectByTag("tar08_davikguest03", 0), ActionStartConversation(object1, "", 0, 0, 1, "", "", "", "", "", ""));
 }
