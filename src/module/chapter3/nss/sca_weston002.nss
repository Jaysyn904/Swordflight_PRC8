void main()
{
 object oPC=GetPCSpeaker();
 string sItem=GetLocalString(OBJECT_SELF,"MYITEM");
 object oItem=GetItemPossessedBy(oPC,sItem);
 int nXP=GetJournalQuestExperience("j_mausorb");
 object oDoor=GetObjectByTag("dr_maus001");
 int nSpecCount=GetLocalInt(GetModule(),"SPECSTOLEN");

 if (oItem==OBJECT_INVALID)
  {
   ActionPauseConversation();
   SpeakString("You said you had it. Where is it?");
  }

 else
  {
   DestroyObject(oItem);
   GiveXPToCreature(oPC,nXP);
   GiveGoldToCreature(oPC,2000);
   SetLocalInt(OBJECT_SELF,"PCTALK",3);
   AssignCommand(oDoor,ActionCloseDoor(oDoor));
   SetLocked(oDoor,TRUE);
   SetLocalInt(oDoor,"PCTALK",2);

   if (nSpecCount==0)
    {
     SendMessageToPC(oPC,"You went to extraordinary lengths to respect property rights, stealing nothing nonessential from Maus Jarlzin.");
     AdjustAlignment(oPC,ALIGNMENT_LAWFUL,2);
     AdjustAlignment(oPC,ALIGNMENT_GOOD,2);
     GiveXPToCreature(oPC,125);
    }

   else if (nSpecCount < 5)
    {
     SendMessageToPC(oPC,"You went to great lengths to respect property rights, stealing little from Maus Jarlzin.");
     AdjustAlignment(oPC,ALIGNMENT_LAWFUL,1);
     AdjustAlignment(oPC,ALIGNMENT_GOOD,1);
     GiveXPToCreature(oPC,75);
    }
  }
}
