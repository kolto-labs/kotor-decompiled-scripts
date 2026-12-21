// Reconstructed debug helper from the earlier computer callers.
void Db_MyPrintString(string sString)
{
    PrintString(sString);
}

void Db_PostString(string sString = "", int x = 5, int y = 5, float fShow = 1.0)
{
    AurPostString(sString, x, y, fShow);
}
