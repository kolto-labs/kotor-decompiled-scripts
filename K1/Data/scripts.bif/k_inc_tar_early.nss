// Reconstructed Taris waypoint helpers. The early getter returns the local value directly.
#include "k_inc_flag_early"

void TAR_WalkWaypoints();

void Db_PostString(string sString, int x, int y, float fShow)
{
    AurPostString(sString, x, y, fShow);
}

int UT_GetPlotBooleanFlag(object oTarget, int nIndex)
{
    int nPlotBoolean;
    if(nIndex >= 0 && nIndex <= 9 && GetIsObjectValid(oTarget))
    {
        nPlotBoolean = GetLocalBoolean(oTarget, nIndex);
    }
    return nPlotBoolean;
}

//:: TAR_WalkWaypoints
//:: Copyright (c) 2001 Bioware Corp.
//:://////////////////////////////////////////////
/*
//test routine for walking waypoints
*/
//:://////////////////////////////////////////////
//:: Created By: Jason Booth
//:: Created On: July 29, 2002
//:://////////////////////////////////////////////
void TAR_WalkWaypoints()
{
  object oNextWP = OBJECT_INVALID;
  string sWPPath = "";

  if(UT_GetPlotBooleanFlag(OBJECT_SELF,SW_PLOT_BOOLEAN_01))
  {
    sWPPath = "ptar_testwp1";
  }
  else if(UT_GetPlotBooleanFlag(OBJECT_SELF,SW_PLOT_BOOLEAN_02))
  {
    sWPPath = "ptar_testwp2";
  }
  else if(UT_GetPlotBooleanFlag(OBJECT_SELF,SW_PLOT_BOOLEAN_03))
  {
    sWPPath = "ptar_testwp3";
  }
  else if(UT_GetPlotBooleanFlag(OBJECT_SELF,SW_PLOT_BOOLEAN_04))
  {
    sWPPath = "ptar_testwp4";
  }
  else if(UT_GetPlotBooleanFlag(OBJECT_SELF,SW_PLOT_BOOLEAN_05))
  {
    sWPPath = "ptar_testwp5";
  }
  else
  {
    sWPPath = "ptar_testwp6";
  }

  if(UT_GetPlotBooleanFlag(OBJECT_SELF,SW_PLOT_BOOLEAN_06))
  {
    sWPPath = sWPPath + "_1";
    UT_SetPlotBooleanFlag(OBJECT_SELF,SW_PLOT_BOOLEAN_06,FALSE);
  }
  else
  {
    sWPPath = sWPPath + "_0";
    UT_SetPlotBooleanFlag(OBJECT_SELF,SW_PLOT_BOOLEAN_06,TRUE);
  }

  oNextWP = GetObjectByTag(sWPPath);

  Db_PostString("MOVING TO " + GetTag(oNextWP),5,5,2.0);
  //ClearAllActions();
  ActionForceMoveToObject(oNextWP);
  ActionDoCommand(TAR_WalkWaypoints());
}
