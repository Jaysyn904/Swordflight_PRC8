//Adjusts alignments towards Chaotic Evil
void main()
{
 object oPC = GetPCSpeaker();
 int nAlignA=GetGoodEvilValue(oPC);
 int nAlignB=GetLawChaosValue(oPC);
 int nDone=GetLocalInt(OBJECT_SELF,"REWARDDONE");

 if (nDone==FALSE)
  {
   if (nAlignA==0)
    {
     GiveXPToCreature(oPC,6);
     SendMessageToPC(oPC,"XP Boost for reinforcing a perfectly evil alignment.");
    }

   if (nAlignB==0)
    {
     GiveXPToCreature(oPC,6);
     SendMessageToPC(oPC,"XP Boost for reinforcing a perfectly chaotic alignment.");
    }
  }

 AdjustAlignment(oPC,ALIGNMENT_EVIL,2);
 AdjustAlignment(oPC,ALIGNMENT_CHAOTIC,2);
 SetLocalInt(OBJECT_SELF,"REWARDDONE",TRUE);
}
