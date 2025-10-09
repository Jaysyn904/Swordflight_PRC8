void main()
{
 object oPC=GetPCSpeaker();
 int nGold=GetGold(oPC);
 int nCharity=GetLocalInt(GetModule(),"CHARITY")+100;
 int nAlign=GetGoodEvilValue(oPC);

 if (nGold < 100)
  {
   SpeakString("Where is the gold?");
   ActionPauseConversation();
  }

 else
  {
   TakeGoldFromCreature(100,oPC,TRUE);

   if (nCharity >= 1000)
    {
     AdjustAlignment(oPC,ALIGNMENT_GOOD,1);
     SendMessageToPC(oPC,"You have given substantial sums to charity.");
     SetLocalInt(GetModule(),"CHARITY",nCharity-1000);

     if (nAlign==100)
      {
       GiveXPToCreature(oPC,5+d6());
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
