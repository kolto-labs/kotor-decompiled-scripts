// Reconstructed earlier Bastila vision helper without the later debug messages.

void EBO_BastilaStartConversation()
{
    int nPlanet = GetGlobalNumber("K_CURRENT_PLANET");
    int nVision = GetGlobalNumber("Ebon_Vision");
    int nFLAG = FALSE;
    if( (nPlanet == 15 || nPlanet == 20 || nPlanet == 25 || nPlanet == 30 || nPlanet == 35) && nVision != 99)
    {
        object oBast = GetNearestObjectByTag("Bastila");
        if(GetIsObjectValid(oBast))
        {
            if(nPlanet == 15 && !GetGlobalBoolean("k_vis_dantooine"))
            {
                nFLAG = TRUE;
                SetGlobalBoolean("k_vis_dantooine",1);
            }
            else if(nPlanet == 20 && !GetGlobalBoolean("k_vis_kashyyyk"))
            {
                nFLAG = TRUE;
                SetGlobalBoolean("k_vis_kashyyyk",1);
            }
            else if(nPlanet == 25 && !GetGlobalBoolean("k_vis_manaan"))
            {
                nFLAG = TRUE;
                SetGlobalBoolean("k_vis_manaan",1);
            }
            else if(nPlanet == 30 && !GetGlobalBoolean("k_vis_korriban"))
            {
                nFLAG = TRUE;
                SetGlobalBoolean("k_vis_korriban",1);
            }
            else if(nPlanet == 35 && !GetGlobalBoolean("k_vis_tatooine"))
            {
                nFLAG = TRUE;
                SetGlobalBoolean("k_vis_tatooine",1);
            }
            if(nFLAG == TRUE)
            {
                object oPC = GetFirstPC();
                AssignCommand(oBast, ActionStartConversation(oPC, "ebo_bast_vision", FALSE, CONVERSATION_TYPE_CINEMATIC, TRUE));
            }
        }
    }
}

int EBO_GetPlanetFrom2DA(int nPlanet)
{
    if(nPlanet == 0) { return 5; }
    else if(nPlanet == 1) { return 10; }
    else if(nPlanet == 2) { return 15; }
    else if(nPlanet == 3) { return 20; }
    else if(nPlanet == 4) { return 25; }
    else if(nPlanet == 5) { return 30; }
    else if(nPlanet == 6) { return 35; }
    else if(nPlanet == 7) { return 40; }
    else if(nPlanet == 8) { return 45; }
    else if(nPlanet == 9) { return 50; }
    return -1;
}
