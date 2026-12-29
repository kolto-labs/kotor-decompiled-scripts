// GetStringByStrRef hotfix

#include "k_inc_tat_old"

 void main() {
 	object oPC = GetFirstPC();
 	SetRaceWonNotPaidGlobal(0);
 	CreateItemOnObject("tat17_racebond", oPC, 30);
 }
