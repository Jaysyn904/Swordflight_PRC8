void main()
{
 object oPC=GetLastOpenedBy();
 int nNote=GetLocalInt(GetModule(),"TITANCOUNT");
 int nJournal=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_ilmtA");
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");

 if (nDone==TRUE)
  return;

 if (GetIsPC(oPC) && nNote==1)
  {
   if (nJournal==2)
    {
     AddJournalQuestEntry("j_ilmtA",3,oPC);
    }

   FloatingTextStringOnCreature("You have found part of a password you may need.",oPC);
   GiveXPToCreature(oPC,50);
   SetLocalInt(GetModule(),"TITANCOUNT",2);
  }

 else if (GetIsPC(oPC) && nNote < 2)
  {
   if (nJournal==1)
    {
     AddJournalQuestEntry("j_ilmtA",2,oPC);
    }

   FloatingTextStringOnCreature("You have found part of a password you may need.",oPC);
   GiveXPToCreature(oPC,50);
   SetLocalInt(GetModule(),"TITANCOUNT",1);
  }

 SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
}
