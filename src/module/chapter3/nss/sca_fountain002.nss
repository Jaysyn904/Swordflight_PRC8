void main()
{
 object oPC=GetPCSpeaker();
 int nGold=GetGold(oPC);
 int nTotal=GetLocalInt(OBJECT_SELF,"TOTAL")+1000;
 int nExtra=GetLocalInt(OBJECT_SELF,"EXTRA")/2;
 effect eVis=EffectVisualEffect(VFX_IMP_HOLY_AID);
 int nXP;
 int nTalk=GetLocalInt(OBJECT_SELF,"PCTALK");

 if (nExtra < 1)
  {
   nXP=500+d20();
  }

 else
  {
   SetLocalInt(OBJECT_SELF,"EXTRA",0);
   nXP==500+d20()+nExtra;
  }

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
   TakeGoldFromCreature(1000,oPC,TRUE);
   GiveXPToCreature(oPC,nXP);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oPC);
   SendMessageToPC(oPC,"Your gold disappears, and you gain knowledge and skill, the equivalent of hard-earned adventuring experience.");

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
