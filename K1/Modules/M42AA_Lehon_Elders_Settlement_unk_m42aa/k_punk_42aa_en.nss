// DeNCS failed to decompile. Manual reconstruction.

#include "k_inc_unk_early"

void main() {

	int nCnt;
	object oEncounter;

	if (GetGlobalBoolean("Unk_RedHostile"))
		{
			UNK_SetRedRakataHostile();

			nCnt = 0;

			while (GetIsObjectValid(oEncounter = GetObjectByTag("unk42_redwarriors", nCnt)))
				{
					SetEncounterActive(TRUE, oEncounter);

					nCnt++;
				}

			SetAreaUnescapable(TRUE);
		}
}
