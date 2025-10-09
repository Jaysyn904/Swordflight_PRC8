void main()
{
 object oPC=GetClickingObject();
 object oHran=GetObjectByTag("hrangarak001");
 object oGun=GetObjectByTag("gunkruzelle001");
 int nAscA=GetAssociateType(oHran);
 int nAscB=GetAssociateType(oGun);
 int nTalk=GetLocalInt(OBJECT_SELF,"PCTALK");
 int nJournal=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_bborcA");

 if (nJournal >= 6)
  return;

 if (nAscA != ASSOCIATE_TYPE_HENCHMAN && nAscB != ASSOCIATE_TYPE_HENCHMAN)
  {
   SpeakString("You should have both Hrangarak and Gunkruzelle with you before going further.");

  }

 else if (nTalk < 1)
  {
   ActionStartConversation(oPC);
  }

 else
  {
   ExecuteScript("nw_g0_transition",OBJECT_SELF);
  }
}
