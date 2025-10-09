void main()
{
 /*object oKrzb=GetObjectByTag("korzob001");
 int nAsc=GetAssociateType(oKrzb);

 if (nAsc != ASSOCIATE_TYPE_HENCHMAN)*/
 object oPC=GetClickingObject();
 int nQuest=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_ogredungeon");

 if (nQuest < 4)
  SpeakString("You should speak to Korzob before proceeding.");

 else
  ExecuteScript("nw_g0_transition",OBJECT_SELF);
}
