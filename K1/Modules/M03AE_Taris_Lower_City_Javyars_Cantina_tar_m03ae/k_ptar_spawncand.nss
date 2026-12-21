#include "k_inc_utility"

void main() {
	object oTar03_cander031;
	if (((!GetGlobalBoolean("TAR_CANDSPAWN")) && GetGlobalBoolean("Tar_SwoopRace"))) {
		SetGlobalBoolean("TAR_CANDSPAWN", 1);
		oTar03_cander031 = CreateObject(1, "tar03_cander031", GetLocation(GetObjectByTag("ptar_spcander", 0)), 0);
		DelayCommand(2.0, UT_NPC_InitConversation(GetTag(oTar03_cander031), "", OBJECT_INVALID));
	}
}
