void main()
{
 object oPC=GetPCSpeaker();
 object oSelf=OBJECT_SELF;
 int nXP=GetJournalQuestExperience("j_wildquest");

 GiveXPToCreature(oPC,nXP);
 GiveGoldToCreature(oPC,500+d100()+d10());
 CreateItemOnObject("sadrshkey001",oPC);
 SetPlotFlag(oSelf,TRUE);
 SetLocalInt(GetModule(),"WILDQUEST",3);
 SetLocalInt(oSelf,"PCTALK",2);
}
