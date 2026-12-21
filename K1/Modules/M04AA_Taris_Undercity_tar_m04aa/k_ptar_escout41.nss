#include "k_inc_tar"

void main() {
	TAR_MarkForCleanup(GetObjectByTag("OutcastMan041", 0));
	TAR_MarkForCleanup(GetObjectByTag("OutcastMan042", 0));
	DelayCommand(12.0, DestroyObject(GetObjectByTag("OutcastMan041", 0), 0.0, 0, 0.0));
	DelayCommand(12.0, DestroyObject(GetObjectByTag("OutcastMan042", 0), 0.0, 0, 0.0));
	AssignCommand(GetObjectByTag("OutcastMan041", 0), UT_PlotMoveObject(GetObjectByTag("tar04_beggarexit", 0), 1));
	AssignCommand(GetObjectByTag("OutcastMan042", 0), UT_PlotMoveObject(GetObjectByTag("tar04_beggarexit", 0), 1));
	DelayCommand(1.0, AssignCommand(GetObjectByTag("outcastshaleena", 0), ActionStartConversation(GetFirstPC(), "", 0, 0, 1, "", "", "", "", "", "")));
}
