void main()
{
 object oPC=GetPCSpeaker();
 object oLetter=GetItemPossessedBy(oPC,"zarqnote001");

 if (!GetIsObjectValid(oLetter))
  {
   ActionPauseConversation();
   SpeakString("What note? What are you talking about?");
  }

 else
  {
   GiveXPToCreature(oPC,50);
   DestroyObject(oLetter);
  }
}
