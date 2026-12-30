// GetStringByStrRef hotfix

#include "k_inc_generic"
#include "k_inc_utility"
#include "k_inc_man_swoop_early"

 void main() {
 	ActionPauseConversation();
 	ExecuteScript("k_pman_player03", GetFirstPC(), 0xFFFFFFFF);
 }
