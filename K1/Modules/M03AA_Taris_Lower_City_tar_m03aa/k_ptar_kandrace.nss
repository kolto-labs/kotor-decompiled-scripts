#include "k_inc_tar"

void main() {
	TAR_MarkForCleanup(OBJECT_SELF);
	BarkString(OBJECT_INVALID, 36844);
	DelayCommand(1.0, StartNewModule("tar_m03af", "", "", "", "", "", "", ""));
}
