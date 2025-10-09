void main()
{
 object oPC=GetPCSpeaker();
 int nGold=GetGold(oPC);
 int nPrice=GetLocalInt(OBJECT_SELF,"GOLDTAKE");
 int nCount=GetLocalInt(OBJECT_SELF,"ROOMPURCHASE");
 object oNote=GetObjectByTag("wp_innroom002");

 if (nGold < nPrice)
  {
   ActionPauseConversation();
   SpeakString("Where's the gold?");
  }

 else
  {
   TakeGoldFromCreature(nPrice,oPC);
   CreateItemOnObject("innkey002",oPC);

   if (nCount < 1)
    {
     SetMapPinEnabled(oNote,1);
     SetLocalInt(OBJECT_SELF,"ROOMPURCHASE",nCount+1);
    }
  }
}
