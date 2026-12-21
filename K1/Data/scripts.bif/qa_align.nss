#include "k_inc_debug"

void main() {
	int nAlign = GetGoodEvilValue(GetFirstPC());
	Db_PostString(("Align = " + IntToString(nAlign)), 5, 5, 1.0);
}
