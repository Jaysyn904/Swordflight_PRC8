void main()
{
 object oPC=GetPCSpeaker();
 object oPartA=GetItemPossessedBy(oPC,"truthseal002");
 object oPartB=GetItemPossessedBy(oPC,"truthseal003");
 object oPartC=GetItemPossessedBy(oPC,"truthseal004");
 object oPartD=GetItemPossessedBy(oPC,"truthseal005");
 object oGhost=GetObjectByTag("hhghost001");
 object oJump=GetObjectByTag("wp_hhghost002");
 int nTry=GetLocalInt(OBJECT_SELF,"ATTEMPTS");
 //int nXP=GetJournalQuestExperience("j_haunt");

 if (!GetIsObjectValid(oPartA) || !GetIsObjectValid(oPartB) || !GetIsObjectValid(oPartC)
     || !GetIsObjectValid(oPartD))
  {
   SpeakString("You need to have all the parts.");
   ActionPauseConversation();
  }

 else
  {
   DestroyObject(oPartA);
   DestroyObject(oPartB);
   DestroyObject(oPartC);
   DestroyObject(oPartD);
   CreateItemOnObject("truthseal001",oPC);
   SetLocalInt(OBJECT_SELF,"PCTALK",1);

   if (nTry < 1)
    {
     GiveXPToCreature(oPC,150);
    }

   else
    {
     GiveXPToCreature(oPC,50);
    }

   AssignCommand(oGhost,SpeakString("Well done. I will await you by the portal"));
   SetLocalInt(oGhost,"PCTALK",2);
   DelayCommand(0.5,AssignCommand(oGhost,JumpToObject(oJump)));
  }
}
