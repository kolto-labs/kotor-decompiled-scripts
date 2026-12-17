#include "k_inc_debug"

void main() {
	Db_PostString("Open Store", 5, 5, 1.0);
	DelayCommand(0.1, OpenStore(GetObjectByTag("Larrim_Store", 0), GetPCSpeaker(), 0, 0));
}
