// Early landing sequence with the planet 45 render.
#include "k_inc_stunt"

string ST_GetLandingRenderEarly()
{
    int nFUTURE = GetGlobalNumber("K_FUTURE_PLANET");
    if(nFUTURE == 15)
    {
        return "05_2a";
    }
    else if(nFUTURE == 20)
    {
        return "05_4a";
    }
    else if(nFUTURE == 25)
    {
        return "05_5a";
    }
    else if(nFUTURE == 30)
    {
        return "05_7a";
    }
    else if(nFUTURE == 35)
    {
        return "05_3a";
    }
    else if(nFUTURE == 40)
    {
        return  "NULL";
    }
    else if(nFUTURE == 45)
    {
        return "05_8a";
    }
    return "NULL";
}

void ST_PlayGenericLandingEarly()
{
    ST_MyPrintString(" Start: ST_PlayGenericLanding()");

    if(ST_VisionPlayed() == TRUE)
    {
        StartNewModule("ebo_m12aa","",  ST_GetLandingRenderEarly());
        SetGlobalNumber("K_CURRENT_PLANET", GetGlobalNumber("K_FUTURE_PLANET"));
    }
    else
    {
        ST_PlayVisionStunt();
    }
}
