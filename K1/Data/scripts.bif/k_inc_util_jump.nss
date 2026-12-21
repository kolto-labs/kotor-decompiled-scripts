// Reconstructed earlier party teleport helpers. The original include name is unknown.
#include "k_inc_util_old"

void UT_TeleportPartyMember(object oPartyMember, location lDest)
{

  if(!GetIsObjectValid(oPartyMember))
  {
    return;
  }
  SetCommandable(TRUE,oPartyMember);
  AssignCommand(oPartyMember,ClearAllActions());
  AssignCommand(oPartyMember,ActionJumpToLocation(lDest));
}

void UT_TeleportWholeParty(object oWP0, object oWP1, object oWP2)
{
   // The member the PC is in control of.
   object oMember0 = GetPartyMemberByIndex(0);
   // The second party member.
   object oMember1 = GetPartyMemberByIndex(1);
   // The third member.
   object oMember2 = GetPartyMemberByIndex(2);
   if(GetIsObjectValid(oMember0)) {
      UT_TeleportPartyMember(oMember0, GetLocation(oWP0));
      AssignCommand(oMember0, SetFacing(GetFacing(oWP0)));
   }
   if(GetIsObjectValid(oMember1)) {
      UT_TeleportPartyMember(oMember1, GetLocation(oWP1));
      AssignCommand(oMember1, SetFacing(GetFacing(oWP1)));
   }
   if(GetIsObjectValid(oMember2)) {
      UT_TeleportPartyMember(oMember2, GetLocation(oWP2));
      AssignCommand(oMember2, SetFacing(GetFacing(oWP2)));
   }
}
