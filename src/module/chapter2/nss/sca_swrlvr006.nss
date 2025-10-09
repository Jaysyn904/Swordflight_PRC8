void main()
{
 object oPC=GetPCSpeaker();
 object oItem=GetItemPossessedBy(oPC,"leverpart001");
 int nTry=GetLocalInt(OBJECT_SELF,"ATTEMPTS");
 int nPenalty=nTry * 10;
 int nXP=100-nPenalty;

 if (nXP < 25)
  {
   nXP=25;
  }

 if (!GetIsObjectValid(oItem))
  {
   ActionPauseConversation();
   SpeakString("Part is missing!");
  }

 else
  {
   DestroyObject(oItem);
   SetLocalInt(OBJECT_SELF,"REPAIR",TRUE);
   SetLocalInt(OBJECT_SELF,"PCTALK",2);
   GiveXPToCreature(oPC,nXP);
  }
}
