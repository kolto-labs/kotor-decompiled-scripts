#include "k_inc_man"

void main() {

	if (GetIsPC(GetEnteringObject()))
		{
			SetGlobalBoolean("MAN_HRAKERT_DONE", TRUE);
		}
}
