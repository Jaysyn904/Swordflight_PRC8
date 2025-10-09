void main()
{
 object oPC=GetPCSpeaker();
 object oLetter=GetItemPossessedBy(oPC,"rajarnote001");

 if (!GetIsObjectValid(oLetter))
  {
   ActionPauseConversation();
   SpeakString("What letter? What are you talking about?");
  }

 else
  {
   SetLocalInt(GetModule(),"SWRHIDEOUTAREA",TRUE);
   SetLocalInt(OBJECT_SELF,"RNOTE",TRUE);
   GiveXPToCreature(oPC,100);
   DestroyObject(oLetter);
  }
}
