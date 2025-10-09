void main()
{
 object oPC=GetPCSpeaker();
 int nGold=GetGold(oPC);

 if (nGold >=100)
  {
   TakeGoldFromCreature(100,oPC,TRUE);
   GiveXPToCreature(oPC,25);
   SendMessageToPC(oPC,"You do not immediately notice that the bard pickpocketed some of your gold while distracting you with his songs.");
  }
}
