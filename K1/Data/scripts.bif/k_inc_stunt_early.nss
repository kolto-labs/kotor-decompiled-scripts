// Earlier skybox helper reconstructed from the compiled Ebon Hawk callers.

void ST_MyPrintString(string sString);

void ST_SetEbonHawkSkyBox()
{
    int nFUTURE = GetGlobalNumber("K_CURRENT_PLANET");

    if(GetGlobalBoolean("K_SPACE_SKYBOX_ON") == TRUE)
    {
        ST_MyPrintString("Firing Anim 09 for Space");
        PlayRoomAnimation("m12aa_01q", ANIMATION_ROOM_SCRIPTLOOP09);
        SetGlobalBoolean("K_SPACE_SKYBOX_ON", FALSE);
    }
    else if(nFUTURE == 15)
    {
        ST_MyPrintString("Firing Anim 02 for Dantooine");
        PlayRoomAnimation("m12aa_01q", ANIMATION_ROOM_SCRIPTLOOP02);
    }
    else if(nFUTURE == 20)
    {
        ST_MyPrintString("Firing Anim 01 for Kashyyyk");
        PlayRoomAnimation("m12aa_01q", ANIMATION_ROOM_SCRIPTLOOP01);
    }
    else if(nFUTURE == 25)
    {
        ST_MyPrintString("Firing Anim 06 for Manaan");
        PlayRoomAnimation("m12aa_01q", ANIMATION_ROOM_SCRIPTLOOP06);
    }
    else if(nFUTURE == 30)
    {
        ST_MyPrintString("Firing Anim 05 for Korriban");
        PlayRoomAnimation("m12aa_01q", ANIMATION_ROOM_SCRIPTLOOP05);
    }
    else if(nFUTURE == 35)
    {
        ST_MyPrintString("Firing Anim 04 for Tatooine");
        PlayRoomAnimation("m12aa_01q", ANIMATION_ROOM_SCRIPTLOOP04);
    }
    else if(nFUTURE == 40)
    {
        ST_MyPrintString("Firing Anim 08 for Leviathan");
        PlayRoomAnimation("m12aa_01q", ANIMATION_ROOM_SCRIPTLOOP08);
    }
    else if(nFUTURE == 45)
    {
        ST_MyPrintString("Firing Anim 07 for Unknown World");
        PlayRoomAnimation("m12aa_01q", ANIMATION_ROOM_SCRIPTLOOP07);
    }
    else if(nFUTURE == 50)
    {
        ST_MyPrintString("Firing Anim 03 for Star Forge");
        PlayRoomAnimation("m12aa_01q", ANIMATION_ROOM_SCRIPTLOOP03);
    }
    //MODIFIED by Preston Watamaniuk on May 10, 2003
    //Skybox added for live planets.
    else if(nFUTURE > 50)
    {
        ST_MyPrintString("Firing Anim 10 for all live content planets");
        PlayRoomAnimation("m12aa_01q", ANIMATION_ROOM_SCRIPTLOOP10);
    }
    else
    {
        PlayRoomAnimation("m12aa_01q", ANIMATION_ROOM_SCRIPTLOOP09);
    }
}

void ST_MyPrintString(string sString)
{
    PrintString("RENDER/STUNT Debug ****************** " + sString);
}

void ST_PlayLevCaptureStunt()
{
    StartNewModule("ebo_m44aa", "", "17");
}

string ST_GetTakeOffRender()
{
    int nCurrent = GetGlobalNumber("K_CURRENT_NUMBER");
    if(nCurrent == 15) { return "05_2c"; }
    else if(nCurrent == 20) { return "05_4c"; }
    else if(nCurrent == 25) { return "05_5c"; }
    else if(nCurrent == 30) { return "05_7c"; }
    else if(nCurrent == 35) { return "05_3c"; }
    else if(nCurrent == 40) { return "NULL"; }
    else if(nCurrent == 45) { return "05_8c"; }
    return "NULL";
}

string ST_GetLandingRender()
{
    int nFuture = GetGlobalNumber("K_FUTURE_NUMBER");
    if(nFuture == 15) { return "05_2a"; }
    else if(nFuture == 20) { return "05_4a"; }
    else if(nFuture == 25) { return "05_5a"; }
    else if(nFuture == 30) { return "05_7a"; }
    else if(nFuture == 35) { return "05_3a"; }
    else if(nFuture == 40) { return "NULL"; }
    else if(nFuture == 45) { return "05_8a"; }
    return "NULL";
}
