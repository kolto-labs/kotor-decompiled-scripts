#include "k_inc_debug"
#include "k_inc_generic"

string BoolToStr(int bVal)
{
	return IntToString(bVal);
}

object CUSTOM_GetSpacePortWay(int nCurrent_Planet)
{
	object oReturn;
	if (nCurrent_Planet == 10)
	{
		return GetWaypointByTag("tar02_sw02af");
	}
	else if (nCurrent_Planet == 15)
	{
		return GetWaypointByTag("K_DAN_EBON_HAWK_TRANSITION");
	}
	else if (nCurrent_Planet == 20)
	{
		return GetWaypointByTag("K_KAS_EBON_HAWK_TRANSITION");
	}
	else if (nCurrent_Planet == 25)
	{
		return GetWaypointByTag("K_MAN_EBON_HAWK_TRANSITION");
	}
	else if (nCurrent_Planet == 30)
	{
		return GetWaypointByTag("K_KOR_EBON_HAWK_TRANSITION");
	}
	else if (nCurrent_Planet == 35)
	{
		return GetWaypointByTag("K_TAT_EBON_HAWK_TRANSITION");
	}
	else if (nCurrent_Planet == 45)
	{
		return GetWaypointByTag("K_UNK_EBON_HAWK_TRANSITION");
	}
	return OBJECT_INVALID;
}

void main()
{
	int nPlanet = GetGlobalNumber("K_CURRENT_PLANET");
	object oEbonHawk = GetWaypointByTag("K_EBON_HAWK_LOCATION");
	object oApartment = GetWaypointByTag("K_TARIS_APARTMENT");
	object oSpacePort = CUSTOM_GetSpacePortWay(nPlanet);
	string sLastModule = GetGlobalString("K_LAST_MODULE");
	Db_PostString("Planet = " + BoolToStr(nPlanet), 5, 5, 5.0);
	Db_PostString("At Ebon = " + BoolToStr(GetIsObjectValid(oEbonHawk)), 5, 6, 5.0);
	Db_PostString("At Apartment = " + BoolToStr(GetIsObjectValid(oApartment)), 5, 7, 5.0);
	Db_PostString("Space Port Object = " + BoolToStr(GetIsObjectValid(oSpacePort)), 5, 8, 5.0);
	Db_PostString("Last Module = " + sLastModule, 5, 9, 5.0);
}
