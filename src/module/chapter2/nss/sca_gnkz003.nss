void main()
{
 object oPC=GetPCSpeaker();
 object oDoor=GetObjectByTag("dr_darktown002");
 int nXP=GetJournalQuestExperience("j_bborcA");

 GiveXPToCreature(oPC,nXP);
 SetLocalInt(OBJECT_SELF,"PCTALK",2);
 SetLocalInt(oPC,"gunkruzelle001_HIRED",FALSE);
 SetLocalInt(oPC,"hrangarak001_HIRED",FALSE);
 SetLocked(oDoor,FALSE);
 ExecuteScript("sca_orcfire001",OBJECT_SELF);
}
