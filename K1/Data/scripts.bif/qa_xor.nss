#include "k_inc_generic"
#include "k_inc_debug"

void main() {
	Db_PostString(("XOR AMBUSH BOOLEAN" + GN_ITS(GetGlobalBoolean("K_XOR_AMBUSH_FIX"))), 5, 5, 4.0);
	Db_PostString(("JUHANI AMBUSH BOOLEAN" + GN_ITS(GetGlobalBoolean("K_MESS_JUHANI"))), 5, 7, 4.0);
}
