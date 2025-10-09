//Check if PC is a paladin, but with less than three levels
//(i.e., unable to turn undead)

int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nPal=GetLevelByClass(CLASS_TYPE_PALADIN,oPC);

 if(GetLevelByClass(CLASS_TYPE_PALADIN, oPC) >= 3)
    return FALSE;

 if(GetLevelByClass(CLASS_TYPE_PALADIN, oPC) >= 1)
    return TRUE;

 return FALSE;
}
