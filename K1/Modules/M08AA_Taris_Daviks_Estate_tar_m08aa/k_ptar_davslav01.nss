#include "k_inc_tar"

void main() {
	AssignCommand(GetObjectByTag("pc_DavikSlave083", 0), TAR_PlotMoveObject(GetObjectByTag("pc_DavikSlave083", 0), 1));
	DelayCommand(6.0, DestroyObject(GetObjectByTag("pc_DavikSlave083", 0), 0.0, 0, 0.0));
}
