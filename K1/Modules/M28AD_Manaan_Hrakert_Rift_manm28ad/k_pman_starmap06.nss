// GetStringByStrRef hotfix

#include "k_inc_man"
#include "k_inc_map_old"

 void main() {
 	UT_StarMap1VariableSetEarly();
 	CreateItemOnObject("man_starmap", GetFirstPC(), 1);
 }
