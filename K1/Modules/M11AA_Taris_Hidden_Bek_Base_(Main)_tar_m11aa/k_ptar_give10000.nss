#include "k_inc_debug"

void main() {
	GiveGoldToCreature(GetPCSpeaker(), 10000);
	Db_PostString("I'M RICH!!!!", 5, 5, 1.0);
}
