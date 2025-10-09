int StartingConditional()
{
 object oPC=GetPCSpeaker();
 object oMap=GetItemPossessedBy(oPC,"swampmap001");
 int nQuestA=GetLocalInt(GetModule(),"GOBLINQUEST");
 int nQuestB=GetLocalInt(GetModule(),"MMORCQUEST");

 if (nQuestA < 3)
  return FALSE;

 if (nQuestB < 5)
  return FALSE;

 if (GetIsObjectValid(oMap))
  return TRUE;

 return FALSE;
}
