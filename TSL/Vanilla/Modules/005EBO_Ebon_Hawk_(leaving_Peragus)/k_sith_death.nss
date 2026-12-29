#include "k_inc_switch"

void main() {
	int nGlobal = GetGlobalNumber("107PER_MG_EBON");
	SetGlobalNumber("107PER_MG_EBON", (nGlobal - 1));
	int nGlobal2 = GetGlobalNumber("107PER_MG_DEAD");
	SetGlobalNumber("107PER_MG_DEAD", (nGlobal2 + 1));
	ExecuteScript("a_sith_bark", GetObjectByTag("security", 0), 0xFFFFFFFF);
}
