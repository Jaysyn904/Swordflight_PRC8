void main()
{
 object oPC=GetPCSpeaker();
 int nReward=GetLocalInt(OBJECT_SELF,"REWARD");
 object oFlame=GetNearestObjectByTag("ruinflame201");

 if (nReward == FALSE)
  {
   GiveXPToCreature(oPC,75);
   CreateItemOnObject("firesummon001",oPC,1);
   SetLocalInt(OBJECT_SELF,"REWARD",TRUE);
   SpeakString("Here is a reward for raising me. I must be on my way now.");
   ActionMoveToObject(oFlame);
   ActionInteractObject(oFlame);
  }

 else
  {
   SpeakString("Farewell.");
   ActionMoveToObject(oFlame);
   ActionInteractObject(oFlame);
  }

 SetLocalInt(OBJECT_SELF,"PCTALK",1);
}
