#include "k_inc_tar"

void main() {
	CreateItemOnObject("ptar_sbpasscrd", GetFirstPC(), 1);
	TAR_MarkForCleanup(GetObjectByTag("sarna021", 0));
	TAR_MarkForCleanup(GetObjectByTag("yungenda021", 0));
}
