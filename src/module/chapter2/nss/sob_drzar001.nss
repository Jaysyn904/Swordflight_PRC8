void main()
{
 object oPC=GetClickingObject();
 object oZar=GetObjectByTag("zarala001");
 int nZar=GetLocalInt(GetModule(),"ZARALA");
 int nQuest=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_zefsword");

 if (nZar==1 && GetAssociateType(oZar) != ASSOCIATE_TYPE_HENCHMAN)
  SpeakString("You should have Zarala with you before going further.");

 else if (nQuest < 4)
  SpeakString("You should insure you have dealt with everything important below before proceeding further.");

 else
  ExecuteScript("nw_g0_transition",OBJECT_SELF);
}
