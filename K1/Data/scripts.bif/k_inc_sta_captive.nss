// Reconstructed Star Forge captive helper. The original include name is unknown.

#include "k_inc_gen_early"
#include "k_inc_utility"

object oGetMalak = GetObjectByTag("sta_45darthMalak", 0);

void CaptiveFaction(int nFaction) {

	int nCnt = 1;
	object oCaptive;
	object oDrain;

	while (nCnt < 9)
		{
			oCaptive = GetObjectByTag("sta_plc_captive" + IntToString(nCnt));
			oDrain = GetNearestObjectByTag("sta_malak_drain", oCaptive);

			if (GetName(oDrain) == IntToString(nCnt))
				{
					ChangeToStandardFaction(oCaptive, nFaction);
				}

			nCnt = nCnt + 1;
		}
}
