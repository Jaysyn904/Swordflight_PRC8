void main()
{
 object oPC=GetPCSpeaker();
 object oItem=GetItemPossessedBy(oPC,"slavekey001");

 if (GetIsObjectValid(oItem))
  {
   GiveXPToCreature(oPC,50);
   AdjustAlignment(oPC,ALIGNMENT_GOOD,1);
   AdjustAlignment(oPC,ALIGNMENT_CHAOTIC,1);
   DestroyObject(oItem);
  }

 else
  {
   ActionSpeakString("What key? What are you talking about?");
  }
}
