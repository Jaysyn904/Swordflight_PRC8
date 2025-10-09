void main()
{
 object oPC=GetPCSpeaker();
 object oLetter=GetItemPossessedBy(oPC,"hamadletter001");

 if (!GetIsObjectValid(oLetter))
  {
   ActionPauseConversation();
   SpeakString("What letter? What are you talking about?");
  }

 else
  {
   DestroyObject(oLetter);
  }
}
