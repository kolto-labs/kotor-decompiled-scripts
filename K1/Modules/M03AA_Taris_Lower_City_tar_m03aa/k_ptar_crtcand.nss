#include "k_inc_tar"

void main() {
	object oTar03_cander033 = CreateObject(1, "tar03_cander033", GetLocation(GetObjectByTag("tar03_spcander", 0)), 0);
	TAR_MarkForCleanup(oTar03_cander033);
	ActionPauseConversation();
	ActionWait(2.0);
	ActionResumeConversation();
}
