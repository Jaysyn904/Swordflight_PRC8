void main()
{
 object oPC=GetPCSpeaker();
 object oRope=GetItemPossessedBy(oPC,"rope001");
 object oDrop=GetObjectByTag("wp_vehlarr002");
 location lDrop=GetLocation(oDrop);

 if (!GetIsObjectValid(oRope))
  {
   SpeakString("Rope is needed.");
   ActionPauseConversation();
  }

 else
  {
   CreateObject(OBJECT_TYPE_PLACEABLE,"pl_vehlrope001",lDrop);
   SetLocalInt(OBJECT_SELF,"PCTALK",1);
   SetMapPinEnabled(oDrop,1);
   GiveXPToCreature(oPC,50);
   DestroyObject(oRope);
  }
}
