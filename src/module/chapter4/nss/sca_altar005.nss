void main()
{
 object oPC=GetPCSpeaker();
 object oStain=GetObjectByTag("pl_altarstain101");
 int nXP=GetJournalQuestExperience("j_tyrshrine");
 int nAlign=GetGoodEvilValue(oPC);

 if (nAlign==0)
  {
   GiveXPToCreature(oPC,3);
   SendMessageToPC(oPC,"XP Boost for reinforcing a perfectly evil alignment.");
  }

 AdjustAlignment(oPC,ALIGNMENT_EVIL,1);

 DestroyObject(oStain);
 GiveXPToCreature(oPC,nXP/4);
}
