void main()
{
 object oPC=GetEnteringObject();
 string sID=GetStringRight(GetTag(OBJECT_SELF),3);
 object oLever=GetObjectByTag("pl_xerxlvr"+sID);
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 int nLevel=GetHitDice(oPC);
 int nXP=2000/nLevel;
 int nXerxA=GetLocalInt(GetModule(),"XERXBEGUN");
 int nXerxB=GetLocalInt(GetModule(),"XERXLAIR")+1;
 int nJRXP=GetJournalQuestExperience("j_xerxlair");

 if (nLevel < 24)
  nXP=nXP*2;

 if (nLevel > 25)
  nXP=nXP/2;

 if (nDone==TRUE)
   return;

 if (!GetIsPC(oPC))
  return;

 SendMessageToPC(oPC,"You have discovered one of Xerxkatun's lairs.");
 GiveXPToCreature(oPC,nXP);
 SignalEvent(oLever,EventUserDefined(100));
 SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
 SetLocalInt(GetModule(),"XERXLAIR",nXerxB);

 if (nXerxA < 2)
  SetLocalInt(GetModule(),"XERXBEGUN",2);

 if (nXerxB==1)
  AddJournalQuestEntry("j_xerxlair",1,oPC);

 if (nXerxB==2)
  AddJournalQuestEntry("j_xerxlair",2,oPC);

 if (nXerxB==3)
  AddJournalQuestEntry("j_xerxlair",3,oPC);

 if (nXerxB==4)
  AddJournalQuestEntry("j_xerxlair",4,oPC);

 if (nXerxB==5)
  AddJournalQuestEntry("j_xerxlair",5,oPC);

 if (nXerxB==6)
  {
   AddJournalQuestEntry("j_xerxlair",6,oPC);
   GiveXPToCreature(oPC,nJRXP/nLevel);
  }

}
