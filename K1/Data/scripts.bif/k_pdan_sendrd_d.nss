void main()
{
	int nEvent = GetUserDefinedEventNumber();
	switch (nEvent)
	{
		case 10:
			SetIsDestroyable(FALSE, FALSE, FALSE);
			ApplyEffectToObject(DURATION_TYPE_INSTANT, EffectDeath(), OBJECT_SELF);
			break;
	}
}
