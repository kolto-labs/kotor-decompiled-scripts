#include "k_inc_debug"
#include "k_inc_utility"

void main()
{
	int nPartyMember = GetScriptParameter(1);
	if (nPartyMember = 4 && GetGlobalNumber("000_Disciple_Joined") == TRUE)
		SetGlobalNumber("000_Disciple_Joined", FALSE);
	if (nPartyMember = 7 && GetGlobalNumber("000_Hanharr_Joined") == TRUE)
		SetGlobalNumber("000_Hanharr_Joined", FALSE);
	RemovePartyMember(nPartyMember);
}
