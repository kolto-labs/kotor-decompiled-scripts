void main()
{
	int nAlign = GetRunScriptVar();
	if (nAlign == 1)
	{
		AdjustAlignment(GetFirstPC(), ALIGNMENT_LIGHT_SIDE, 25);
	}
	else if (nAlign == 2)
	{
		AdjustAlignment(GetFirstPC(), ALIGNMENT_DARK_SIDE, 25);
	}
}
