void main()
{
 object oPC=GetPCSpeaker();
 object oKol=GetObjectByTag("kolanu001");
 int nOpen=GetLocalInt(GetModule(),"DOCKAREA");
 int nXP=GetJournalQuestExperience("j_hasin");

 if (nOpen==FALSE)
  {
   SetLocalInt(GetModule(),"DOCKAREA",TRUE);
   SendMessageToPC(oPC,"You now have access to the Docks District.");
  }

 SendMessageToPC(oPC,"You have furthered the investigation.");
 GiveXPToCreature(oPC,nXP/5);
 SetLocalInt(oKol,"PCTALK",1);
 SetLocalInt(OBJECT_SELF,"PCTALK",2);
}
