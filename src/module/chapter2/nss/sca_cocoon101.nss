void main()
{
 object oPC=GetPCSpeaker();
 location lSelf=GetLocation(OBJECT_SELF);
 int nXP=GetJournalQuestExperience("j_bborcA");

 CreateObject(OBJECT_TYPE_CREATURE,"hrangarak001",lSelf);
 FloatingTextStringOnCreature("To your surprise, as you cut the webbing away, an orc struggles free.",oPC);
 GiveXPToCreature(oPC,nXP/4);
 SetPlotFlag(OBJECT_SELF,FALSE);
 DestroyObject(OBJECT_SELF,0.5);
}
