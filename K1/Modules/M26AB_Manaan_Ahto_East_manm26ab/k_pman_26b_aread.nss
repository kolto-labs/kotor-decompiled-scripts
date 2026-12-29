// GetStringByStrRef hotfix

#include "k_inc_generic"
#include "k_inc_utility"
#include "k_inc_man_swoop_early"

 void main() {
 	int int1 = GetUserDefinedEventNumber();
 	switch (int1) {
 		case 100:
 			AssignCommand(GetObjectByTag("man26_selcutobj", 0), ActionStartConversation(GetFirstPC(), "", 0, 0, 1, "", "", "", "", "", "", 0));
 	}
 }
