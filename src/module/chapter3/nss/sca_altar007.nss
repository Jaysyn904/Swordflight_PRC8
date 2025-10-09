void main()
{
 object oPC=GetPCSpeaker();
 string sItem=GetLocalString(OBJECT_SELF,"MYITEM");
 object oItem=GetItemPossessedBy(oPC,sItem);
 location lSelf=GetLocation(OBJECT_SELF);
 //effect eVis=EffectVisualEffect(VFX_FNF_STRIKE_HOLY);
 effect eVis=EffectVisualEffect(VFX_IMP_SUNSTRIKE);

 if (oItem==OBJECT_INVALID)
  {
   ActionPauseConversation();
   SpeakString("You need to have the rune in your inventory.");
  }

 else
  {
   DestroyObject(oItem);
   ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lSelf);
   CreateItemOnObject("palrune003",oPC);
   GiveXPToCreature(oPC,100);
  }
}
