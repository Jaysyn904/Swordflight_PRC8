void main()
{
 object oPC=GetPCSpeaker();
 int nGold=GetGold(oPC);
 int nCost=GetLocalInt(OBJECT_SELF,"GOLDTAKE");
 object oSpawn=GetObjectByTag("wp_horsespwn001");
 int nRnd=Random(4)+1;
 string sRnd=IntToString(nRnd);
 //int nCount=GetLocalInt(OBJECT_SELF,"HORSECOUNT");

 if (nGold < nCost)
  {
   SpeakString("Sorry. Looks like you don't actually have enough gold.");
   ActionPauseConversation();
  }

 else
  {
   FadeToBlack(oPC);
   TakeGoldFromCreature(nCost,oPC);
   CreateObject(OBJECT_TYPE_CREATURE,"horsemount00"+sRnd,GetLocation(oSpawn));
   DelayCommand(2.5,FadeFromBlack(oPC,FADE_SPEED_SLOW));
   //SetLocalInt(OBJECT_SELF,"HORSECOUNT",nCount+1);
  }
}
