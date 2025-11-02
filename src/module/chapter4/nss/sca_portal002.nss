void main()
{
 object oPC=GetPCSpeaker();
 object oStone=GetItemPossessedBy(oPC,"roguestone001");
 int nStack=GetItemStackSize(oStone);
 location lSparkA=GetLocation(GetObjectByTag("wp_portal005"));
 location lSparkB=GetLocation(GetObjectByTag("wp_portal006"));
 location lSparkC=GetLocation(GetObjectByTag("wp_portal007"));
 location lDest=GetLocation(GetObjectByTag("wp_portal004"));

 if (oStone==OBJECT_INVALID)
  {
   SpeakString("Rogue Stone required.");
   ActionPauseConversation();
  }

 else
  {
   if (nStack==1)
    DestroyObject(oStone);

   else
    SetItemStackSize(oStone,nStack-1);

   CreateObject(OBJECT_TYPE_PLACEABLE,"sparkmark001",lSparkA);
   CreateObject(OBJECT_TYPE_PLACEABLE,"sparkmark001",lSparkB);
   CreateObject(OBJECT_TYPE_PLACEABLE,"sparkmark001",lSparkC);
   GiveXPToCreature(oPC,50);
   AssignCommand(oPC,JumpToLocation(lDest));
  }
}
