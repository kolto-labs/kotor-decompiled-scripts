// c_con_mirapm
// Checks to see if Mira is a party member and close by.
// Reconstructed from the Dxun NCS using the global c_con_mirapm source as a reference.

#include "k_inc_debug"

int StartingConditional()
{
  return ((IsNPCPartyMember(NPC_MIRA) == TRUE) && (GetGlobalNumber ("000_Hanharr_Joined") == 0) && (GetDistanceBetween(GetPCSpeaker(), GetObjectByTag("Mira")) <= 20.0));
}
