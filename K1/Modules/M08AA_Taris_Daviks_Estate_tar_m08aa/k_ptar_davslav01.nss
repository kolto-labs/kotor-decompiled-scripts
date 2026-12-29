#include "k_inc_utility"

void main() {
	AssignCommand(GetObjectByTag("pc_DavikSlave083", 0), UT_PlotMoveObject(GetObjectByTag("pc_DavikSlave083", 0), 1));
	DelayCommand(6.0, DestroyObject(GetObjectByTag("pc_DavikSlave083", 0), 0.0, 0, 0.0));
}
