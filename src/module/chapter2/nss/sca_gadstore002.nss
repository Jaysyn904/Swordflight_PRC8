void main()
{
 object oPC=GetPCSpeaker();
 object oItem=GetFirstItemInInventory(oPC);
 int nLetter=GetLocalInt(OBJECT_SELF,"LETTER");

 if(!GetIsObjectValid(GetItemPossessedBy(GetPCSpeaker(), "gadaranletter001")))
   {
    SpeakString("Where are the letters you are talking about?");
    ActionPauseConversation();
   }

 else
  {

   while (oItem != OBJECT_INVALID)
    {
     if (GetTag(oItem)=="gadaranletter001")
      {
       DestroyObject(oItem);
       nLetter=nLetter+1;
      }

     oItem=GetNextItemInInventory(oPC);
    }

   SetLocalInt(OBJECT_SELF,"LETTER",nLetter);
  }
}
