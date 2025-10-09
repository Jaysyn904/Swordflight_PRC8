void main()
{
 object oPC=GetPCSpeaker();
 int nGold=GetGold(oPC);
 int nCharity=GetLocalInt(GetModule(),"CHARITY")+500;
 int nAlign=GetGoodEvilValue(oPC);

 if (nGold < 1)
  {
   SpeakString("Where is the gold?");
   ActionPauseConversation();
  }

 else
  {
   TakeGoldFromCreature(500,oPC,TRUE);

   if (nCharity >= 500)
    {
     AdjustAlignment(oPC,ALIGNMENT_GOOD,1);
     SendMessageToPC(oPC,"You have given substantial sums to charity.");
     SetLocalInt(GetModule(),"CHARITY",nCharity-500);

     if (nAlign==100)
      {
       GiveXPToCreature(oPC,5);
       SendMessageToPC(oPC,"XP Boost for reinforcing a perfectly good alignment.");
      }
    }

   else
    {
     SetLocalInt(GetModule(),"CHARITY",nCharity);
    }

   //SetLocalInt(OBJECT_SELF,"PCTALK",1);
  }
}
