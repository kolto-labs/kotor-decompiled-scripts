// Earlier Star Map diagnostics omit the version prefix.
#include "k_inc_utility"

void UT_StarMap1VariableSetEarly()
{
    int nStar = GetGlobalNumber("K_STAR_MAP");
    int nBast = GetGlobalNumber("K_SWG_BASTILA");
    int nBool = GetLocalBoolean(OBJECT_SELF, SW_PLOT_HAS_TALKED_TO);

    if(nBool == FALSE)
    {
        //REMOVE THIS BEFORE SHIP
        AurPostString("K_STAR_MAP Before = " + IntToString(nStar), 5, 5, 5.0);

        nStar = nStar + 10;
        SetGlobalNumber("K_STAR_MAP",nStar);

        //REMOVE THIS BEFORE SHIP
        AurPostString("K_STAR_MAP After = " + IntToString(nStar), 5, 7, 5.0);

        if(nStar == 30)
        {
            if(nBast < 3)
            {
                SetGlobalNumber("K_SWG_BASTILA", 99);
            }
        }
        else if(nStar == 40)
        {
            //The player should now be captured by the Leviathan
            SetGlobalNumber("K_CAPTURED_LEV", 5);
            if(nBast < 5)
            {
                SetGlobalNumber("K_SWG_BASTILA", 99);
            }
        }
        else if(nStar == 50)
        {
            //The player should now have access to the unknown world.
            SetGlobalNumber("K_KOTOR_MASTER", 30);
        }
        SetLocalBoolean(OBJECT_SELF, SW_PLOT_HAS_TALKED_TO, TRUE);
        UT_SetStarmapJournal();
        AurPostString("Manaan Starmap = " + IntToString(GetGlobalBoolean("K_STAR_MAP_MANAAN")), 5, 9, 4.0);
        AurPostString("Kashyyyk Starmap = " + IntToString(GetGlobalBoolean("K_STAR_MAP_KASHYYYK")), 5, 11, 4.0);
        AurPostString("Korriban Starmap = " + IntToString(GetGlobalBoolean("K_STAR_MAP_KORRIBAN")), 5, 13, 4.0);
        AurPostString("Tatooine Starmap = " + IntToString(GetGlobalBoolean("K_STAR_MAP_TATOOINE")), 5, 15, 4.0);
    }
}

void UT_StarMap4RunStarMapEarly()
{
    UT_StarMap2PlayAnimation();
    UT_StarMap1VariableSetEarly();
}
