#include "k_inc_tar"

void main() {
	object oCanderous = OBJECT_SELF;
	Db_PostString("CANDEROUS LEAVE", 5, 5, 5.0);
	DelayCommand(6.0, DestroyObject(oCanderous, 0.0, 0, 0.0));
	TAR_PlotMoveObject(GetObjectByTag("tar03_wpnpcext", 0), 0);
}
