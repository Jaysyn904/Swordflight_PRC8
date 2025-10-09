void main()
{
 object oPC=GetPCSpeaker();
 int nGold=GetGold(oPC);
 int nExtra=GetLocalInt(OBJECT_SELF,"EXTRA");
 int nTotal=GetLocalInt(OBJECT_SELF,"TOTAL")+1;
 int nTalk=GetLocalInt(OBJECT_SELF,"PCTALK");

  if (nGold < 1)
  {
   SpeakString("Where is the gold?");
   ActionPauseConversation();
  }

 else if (nTalk > 0)
  {
   SendMessageToPC(oPC,"The coins no longer seem to have any effect.");
  }

 else
  {
   TakeGoldFromCreature(1,oPC,TRUE);
   SetLocalInt(OBJECT_SELF,"EXTRA",nExtra+1);

   if (nTotal >= 8000)
    {
     SpeakString("After throwing this gold in, the water seems to lose its glow. Perhaps you have used up whatever magic it contains.");
     SetLocalInt(OBJECT_SELF,"PCTALK",1);
    }

   else
    {
     SetLocalInt(OBJECT_SELF,"TOTAL",nTotal);
    }
  }
}
