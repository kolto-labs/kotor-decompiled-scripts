#include "k_inc_utility"
#include "k_inc_debug"

void main() {
	object oTar05_zaaljunk = GetObjectByTag("tar05_zaaljunk", 0);
	object oZaalbar = GetObjectByTag("zaalbar", 0);
	DestroyObject(GetObjectByTag("Tar05_Zaalbar", 0), 0.0, 1, 0.0);
	if (GetIsObjectValid(oZaalbar)) {
		Db_PostString("ZAAL GOOD", 5, 5, 5.0);
	}
	else {
		Db_PostString("ZAAL BAD", 5, 5, 5.0);
	}
	SetCommandable(1, oZaalbar);
	GiveItem(GetItemInSlot(4, oZaalbar), oTar05_zaaljunk);
	GiveItem(GetItemInSlot(5, oZaalbar), oTar05_zaaljunk);
}
