void main()
{
 object oPC=GetExitingObject();
 object oGund=GetObjectByTag("gund001");
 object oMod=GetModule();
 float fQuest=GetLocalFloat(oMod,"MAINQUEST");
 int nJournal=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_gund");
 location lDump=GetLocation(GetObjectByTag("wp_dump001"));
 int nDone=GetLocalInt(OBJECT_SELF,"GUNDDONE");

 if (!GetIsPC(oPC))
  return;

 if (GetAssociateType(oGund)==ASSOCIATE_TYPE_HENCHMAN)
  return;

 if (fQuest > 2.0 && nDone==FALSE)
  {
   AssignCommand(oGund,JumpToLocation(lDump));
   SetLocalInt(OBJECT_SELF,"GUNDDONE",TRUE);

   if (nJournal==3)
   SetLocalInt(oMod,"GUNDQUEST",1);

   else if (nJournal==5)
    SetLocalInt(oMod,"GUNDQUEST",2);
  }
}
