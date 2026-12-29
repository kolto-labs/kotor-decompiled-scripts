#include "k_inc_debug"
#include "k_inc_generic"

string BoolToStr(int bVal)
{
	return IntToString(bVal);
}

void main()
{
	Db_PostString("XOR AMBUSH BOOLEAN" + BoolToStr(GetGlobalBoolean("K_XOR_AMBUSH_FIX")), 5, 5, 4.0);
	Db_PostString("JUHANI AMBUSH BOOLEAN" + BoolToStr(GetGlobalBoolean("K_MESS_JUHANI")), 5, 7, 4.0);
}
