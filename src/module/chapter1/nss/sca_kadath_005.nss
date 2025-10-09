void main()
{
 object oPC=GetPCSpeaker();
 object oItem=GetItemPossessedBy(GetPCSpeaker(),"plotbag001");

 if(GetIsObjectValid(oItem))
  {
   DestroyObject(oItem);
   SetLocalInt(OBJECT_SELF,"PCTALK",3);
  }

 else
  {
   ActionPauseConversation();
   ActionSpeakString("You said you had the bag. Where is it?");
  }
}
