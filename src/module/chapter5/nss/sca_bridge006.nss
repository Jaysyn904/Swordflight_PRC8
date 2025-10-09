void main()
{
 object oPC=GetPCSpeaker();
 object oZar=GetObjectByTag("zarala001");
 object oArea=GetArea(OBJECT_SELF);
 object oRopeA=GetItemPossessedBy(oPC,"rope001");
 object oRopeB=GetItemPossessedBy(oZar,"rope001");
 location lRopeA=GetLocation(GetObjectByTag("wp_brkbridge004"));
 location lRopeB=GetLocation(GetObjectByTag("wp_brkbridge005"));
 object oBridgeB=GetObjectByTag("pl_brkbridge002");
 int nDone=GetLocalInt(oArea,"BRIDGEREWARD");

 if (!GetIsObjectValid(oRopeA) && !GetIsObjectValid(oRopeB))
  {
   ActionPauseConversation();
   AssignCommand(oZar,SpeakString("Umm, what did you do with the rope?"));
  }

 else
  {
   CreateObject(OBJECT_TYPE_PLACEABLE,"pl_udrope003",lRopeA);
   CreateObject(OBJECT_TYPE_PLACEABLE,"pl_udrope003",lRopeB);
   SetLocalInt(OBJECT_SELF,"PCTALK",1);
   SetLocalInt(oBridgeB,"PCTALK",1);

   if (GetIsObjectValid(oRopeA))
    DestroyObject(oRopeA);

   else
    DestroyObject(oRopeB);

   if (nDone==FALSE)
    {
     GiveXPToCreature(oPC,25);
     SetLocalInt(oArea,"BRIDGEREWARD",TRUE);
    }
   }
}
