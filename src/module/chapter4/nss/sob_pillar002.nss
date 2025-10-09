void main()
{
 object oPC=GetLastUsedBy();
 string sPort=GetLocalString(OBJECT_SELF,"MYPORT");
 string sBase=GetLocalString(OBJECT_SELF,"MYBASE");
 object oPort=GetNearestObjectByTag(sPort);
 object oBase=GetObjectByTag(sBase);
 int nStatus=GetLocalInt(oBase,"ORBSTATUS");
 string sJournal=GetLocalString(OBJECT_SELF,"MYJOURNAL");
 int nXP=GetJournalQuestExperience(sJournal);
 int nActive=GetLocalInt(OBJECT_SELF,"ACTIVE");

 if (nActive==TRUE)
  {
   ActionPlayAnimation(ANIMATION_PLACEABLE_ACTIVATE);
   PlaySound("as_mg_telepout1");

   if (nStatus==0)
    AddJournalQuestEntry(sJournal,2,oPC);

   else if (nStatus==1)
    AddJournalQuestEntry(sJournal,3,oPC);

   else if (nStatus==2)
    AddJournalQuestEntry(sJournal,4,oPC);

   SetLocalInt(oBase,"ORBSTATUS",nStatus+1);
   SetLocalInt(OBJECT_SELF,"ACTIVE",FALSE);
   GiveXPToCreature(oPC,nXP/4);
   SpeakString("This pillar has been shut down.");
  }

 else
  {
   SpeakString("This pillar has already been shut down. Nothing more need be done with it.");
  }
}
