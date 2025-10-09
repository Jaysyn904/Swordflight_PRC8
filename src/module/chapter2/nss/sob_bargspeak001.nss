//Has a placeable start a conversation when the player interacts with it.
//Place in OnUsed Slot.

void main()
{
 object oPC=GetLastUsedBy();
 object oBar=GetObjectByTag("barghun001");
 int nAsc=GetAssociateType(oBar);

 if (nAsc==ASSOCIATE_TYPE_HENCHMAN)
  {
   ActionStartConversation(oPC);
  }

 else
  {
   ExecuteScript("x0_o2_use_portal",OBJECT_SELF);
  }
}
