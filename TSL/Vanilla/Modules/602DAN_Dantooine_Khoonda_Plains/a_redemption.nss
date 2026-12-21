void main()
{
	int nOutcome = GetScriptParameter(1);
	if (nOutcome == 0)
	{
		if (GetJournalEntry("redemption") > 0 && GetJournalEntry("redemption") < 90)
		{
			AddJournalQuestEntry("redemption", 90, TRUE);
		}
	}
	else if (nOutcome == 1)
	{
		if (GetJournalEntry("redemption") > 0 && GetJournalEntry("redemption") < 90)
		{
			AddJournalQuestEntry("redemption", 91, TRUE);
		}
	}
	AurPostString("Redemption Completed", 5, 5, 2.0);
}
