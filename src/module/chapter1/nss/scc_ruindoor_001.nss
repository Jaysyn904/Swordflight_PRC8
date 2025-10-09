int StartingConditional()
{
 object oPC=GetPCSpeaker();

 if(GetIsObjectValid(GetItemPossessedBy(oPC,"doornote002")))
    return TRUE;

 return FALSE;
}
