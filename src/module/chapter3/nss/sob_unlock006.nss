//Gives PC experience for picking a lock.
//Also adjusts his alignment for illegitimate breaking and entering.

void main()
{
 object oPC=GetLastUnlocked();
 int nObj=GetObjectType(OBJECT_SELF);
 string sObj;
 int nGuild=GetLocalInt(GetFirstPC(),"NW_JOURNAL_ENTRYj_tguild");
 int nQuest=GetLocalInt(GetFirstPC(),"NW_JOURNAL_ENTRYj_rsinn");

 switch (nObj)
  {
   case OBJECT_TYPE_DOOR:
    sObj="a place where you have no business.";
    break;
   case OBJECT_TYPE_PLACEABLE:
    sObj="something with which you have no business.";
    break;
  }


 if (GetIsPC(oPC))
  {
   int nLevelXP=60/GetHitDice(oPC);
   int nDiff=GetLockUnlockDC(OBJECT_SELF);
   int nDiffXP=nDiff/3;
   int nXP=nLevelXP+nDiffXP;


   GiveXPToCreature(oPC,nXP);

   if (nDiff > 49 && nDiff < 60)
    {
     SendMessageToPC(oPC,"Only a highly skilled thief could pick a lock of this complexity.");
     SendMessageToPC(oPC,"Bonus Mastery XP:");
     GiveXPToCreature(oPC,nDiff/5);
    }

   else if (nDiff > 59)
    {
     SendMessageToPC(oPC,"Only a Master Thief could pick a lock of this complexity.");
     SendMessageToPC(oPC,"Bonus Mastery XP:");
     GiveXPToCreature(oPC,nDiff/4);
    }

   if (GetAlignmentLawChaos(oPC)==ALIGNMENT_LAWFUL && nGuild < 4 && nQuest < 3)
     {
      AdjustAlignment(oPC,ALIGNMENT_CHAOTIC,1);
      FloatingTextStringOnCreature("You break into "+sObj,oPC);
     }
  }

 else if (GetAssociateType(oPC) != ASSOCIATE_TYPE_NONE)
  {
   object oMaster=GetMaster(oPC);

   GiveXPToCreature(oMaster,GetLockUnlockDC(OBJECT_SELF)/10);

   if (GetAlignmentLawChaos(oMaster)==ALIGNMENT_LAWFUL && nGuild < 4 && nQuest < 3)
     {
      AdjustAlignment(oMaster,ALIGNMENT_CHAOTIC,1);
      FloatingTextStringOnCreature("You break into "+sObj,oMaster);
     }

   if (GetAlignmentGoodEvil(oPC)==ALIGNMENT_GOOD && GetAssociateType(oPC)==ASSOCIATE_TYPE_HENCHMAN)
    {
     AssignCommand(oPC,SpeakString("I have unlocked this for you, but I am not sure we have any business going in here."));
    }
  }
}
