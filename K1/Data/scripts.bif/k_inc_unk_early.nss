// Reconstructed earlier combat include. Only reachable helpers are retained.
//::///////////////////////////////////////////////
//:: k_inc_unk
//:: Copyright (c) 2001 Bioware Corp.
//:://////////////////////////////////////////////
/*
  include file for unknown world
*/
//:://////////////////////////////////////////////
//:: Created By: Jason Booth
//:: Created On: Sept. 9, 2002
//:://////////////////////////////////////////////
#include "k_inc_debug"
#include "k_inc_utility"
#include "k_inc_gen_early"

//destroy all objects whose PLOT_10 flag has been set
void UNK_CleanupDeadObjects(object oArea);
//make red rakatans hostile
void UNK_SetRedRakataHostile();
//make black rakatans hostile
void UNK_SetBlackRakataHostile();

//::///////////////////////////////////////////////
//:: UNK_CleanupDeadObjects
//:: Copyright (c) 2001 Bioware Corp.
//:://////////////////////////////////////////////
/*
//destroy all objects whose PLOT_10 flag has been set
*/
//:://////////////////////////////////////////////
//:: Created By: Jason Booth
//:: Created On: August 15, 2002
//:://////////////////////////////////////////////
void UNK_CleanupDeadObjects(object oArea)
{
  object obj;

  obj = GetFirstObjectInArea(oArea);
  //Db_PostString("START CLEANUP...",5,7,5.0);
  while(GetIsObjectValid(obj))
  {
    //Db_PostString("FOUND OBJ",5,6,5.0);
    if ((UT_GetPlotBooleanFlag(obj,SW_PLOT_BOOLEAN_10)) && (IsObjectPartyMember(obj) == FALSE))
    {
      //Db_PostString("CLEANING UP OBJECT",5,5,5.0);
      DestroyObject(obj,0.0,TRUE);
    }
    obj = GetNextObjectInArea(oArea);
  }
}

//::///////////////////////////////////////////////
//:: UNK_SetRedRakatanHostile
//:: Copyright (c) 2001 Bioware Corp.
//:://////////////////////////////////////////////
/*
//make red rakatans hostile
*/
//:://////////////////////////////////////////////
//:: Created By: Jason Booth
//:: Created On: Sept. 13, 2002
//:://////////////////////////////////////////////
void UNK_SetRedRakataHostile()
{
  object obj;

  SetGlobalNumber("Unk_redvill",99);
  SetGlobalBoolean("Unk_RedHostile",TRUE);
  obj = GetFirstObjectInArea();
  while (GetIsObjectValid(obj))
  {
    if ((GetTag(obj) != "unk42_breed01") && (GetTag(obj) != "unk42_breed02") && (GetTag(obj) != "unk42_breed03") && (GetTag(obj) != "unk41_gizka") && (IsObjectPartyMember(obj) == FALSE))
    {
      ChangeToStandardFaction(obj,STANDARD_FACTION_HOSTILE_1);
      AssignCommand(obj,ClearAllActions());
      AssignCommand(obj, GN_DetermineCombatRound());
    }
    obj = GetNextObjectInArea();
  }
}

//::///////////////////////////////////////////////
//:: UNK_SetBlackRakatanHostile
//:: Copyright (c) 2001 Bioware Corp.
//:://////////////////////////////////////////////
/*
//make black rakatans hostile
*/
//:://////////////////////////////////////////////
//:: Created By: Jason Booth
//:: Created On: Sept. 13, 2002
//:://////////////////////////////////////////////
void UNK_SetBlackRakataHostile()
{
  object obj;

  Db_PostString("SCANNING...",5,5,5.0);
  SetGlobalBoolean("UNK_BLACKHOSTILE",TRUE);
  obj = GetFirstObjectInArea();
  Db_PostString("FOUND OBJ...",5,5,5.0);
  while(GetIsObjectValid(obj))
  {
    if ((GetTag(obj) != "unk41_gizka") && (IsObjectPartyMember(obj) == FALSE) && (GetTag(obj) != "unk43_redpris"))
    {
      Db_PostString("IN LOOP...",5,5,5.0);
      Db_PostString("RAKATA HOSTILE",5,5,5.0);
      ChangeToStandardFaction(obj,STANDARD_FACTION_HOSTILE_1);
      AssignCommand(obj,ClearAllActions());
      AssignCommand(obj, GN_DetermineCombatRound());
    }

    obj = GetNextObjectInArea();
  }
}
