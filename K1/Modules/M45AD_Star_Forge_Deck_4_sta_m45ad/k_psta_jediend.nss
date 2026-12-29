// Reconstructed after DeNCS failed; include boundaries and global name are inferred.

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

void main() {

	object oMalak = GetObjectByTag("sta_45darthMalak", 0);
	object oPC = GetFirstPC();

	SetPlotFlag(OBJECT_SELF, FALSE);

	AssignCommand(oMalak, ClearAllActions());

	ChangeToStandardFaction(oMalak, STANDARD_FACTION_HOSTILE_1);

	AssignCommand(oMalak, DelayCommand(0.5, GN_DetermineCombatRound(oPC)));

	DestroyObject(GetNearestObjectByTag("sta_malak_drain", OBJECT_SELF, 1), 0.0, FALSE, 0.0);
	DestroyObject(GetNearestObjectByTag("sta_malak_trig", OBJECT_SELF, 1), 0.0, FALSE, 0.0);

	SetGlobalBoolean("STA_MALAK_DRAIN", FALSE);

	AssignCommand(GetArea(OBJECT_SELF), DelayCommand(0.3, CaptiveFaction(STANDARD_FACTION_HOSTILE_1)));

	AssignCommand(OBJECT_SELF, DelayCommand(0.1, DestroyObject(OBJECT_SELF)));
}
