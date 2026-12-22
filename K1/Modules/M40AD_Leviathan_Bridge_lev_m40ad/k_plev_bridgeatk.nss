// DeNCS failed to decompile. Manual reconstruction.

#include "k_inc_utility"
#include "k_inc_gen_early"

void main() {

	object nObject;
	int nCnt;

	nObject = GetObjectByTag("SaulKarath402", 0);

	ChangeToStandardFaction(nObject, STANDARD_FACTION_HOSTILE_1);
	DelayCommand(1.0, AssignCommand(nObject, GN_DetermineCombatRound()));

	nCnt = 0;

	while (GetIsObjectValid(nObject = GetObjectByTag("lev40_saulguard", nCnt)))
		{
			ChangeToStandardFaction(nObject, STANDARD_FACTION_HOSTILE_1);
			DelayCommand(1.0, AssignCommand(nObject, GN_DetermineCombatRound()));

			nCnt++;
		}

	nCnt = 0;

	while (GetIsObjectValid(nObject = GetObjectByTag("lev40_sauljedi", nCnt)))
		{
			ChangeToStandardFaction(nObject, STANDARD_FACTION_HOSTILE_1);
			DelayCommand(1.0, AssignCommand(nObject, GN_DetermineCombatRound()));

			nCnt++;
		}

	AddPartyMember(NPC_CARTH, GetObjectByTag("Carth", 0));
	AddPartyMember(NPC_BASTILA, GetObjectByTag("Bastila", 0));
}
