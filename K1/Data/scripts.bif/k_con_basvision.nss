string GetPlanetCode()
{
	int nPlanet = GetGlobalNumber("K_CURRENT_PLANET");
	if (nPlanet == 20)
	{
		return "0C";
	}
	else if (nPlanet == 25)
	{
		return "0B";
	}
	else if (nPlanet == 30)
	{
		return "0D";
	}
	else if (nPlanet == 35)
	{
		return "0A";
	}
	return "NULL";
}

int StartingConditional()
{
	string sCode = GetPlanetCode();
	if (sCode != "")
	{
		return TRUE;
	}
	return FALSE;
}
