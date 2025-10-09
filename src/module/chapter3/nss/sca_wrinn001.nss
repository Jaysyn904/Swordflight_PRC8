void main()
{
 object oPC=GetPCSpeaker();
 int nGold=GetGold(oPC);
 int nPrice=GetLocalInt(OBJECT_SELF,"GOLDTAKE");
 int nCount=GetLocalInt(OBJECT_SELF,"ROOMPURCHASE");
 location lAsn=GetLocation(GetObjectByTag("wp_assassin001"));
 object oNote=GetObjectByTag("wp_innroom001");

 if (nGold < nPrice)
  {
   ActionPauseConversation();
   SpeakString("Where's the gold?");
  }

 else
  {
   TakeGoldFromCreature(nPrice,oPC);
   CreateItemOnObject("wrinnkey001",oPC);

   if (nCount < 1)
    {
     SetMapPinEnabled(oNote,1);
    }

   if (nCount==1)
    {
     CreateObject(OBJECT_TYPE_CREATURE,"assassin001",lAsn);
    }

   SetLocalInt(OBJECT_SELF,"ROOMPURCHASE",nCount+1);
  }
}
