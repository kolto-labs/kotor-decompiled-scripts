// GetStringByStrRef hotfix

#include "k_inc_man"

 void main() {
 	object oMan27_seljed4 = GetObjectByTag("man27_seljed4", 0);
 	object oMan27_seljed8 = GetObjectByTag("man27_seljed8", 0);
 	object oMan27_sithmas = GetObjectByTag("man27_sithmas", 0);
 	ExecuteScript("k_pman_hostile", oMan27_seljed4, 0xFFFFFFFF);
 	ExecuteScript("k_pman_hostile", oMan27_seljed8, 0xFFFFFFFF);
 	ExecuteScript("k_pman_hostile", oMan27_sithmas, 0xFFFFFFFF);
 }
