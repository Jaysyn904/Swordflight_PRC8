void main()
{
 object oPC=GetPCSpeaker();
 object oOrb=GetObjectByTag("pl_arcquest002");
 int nCount=GetLocalInt(oOrb,"SPELLCOUNT");

 SetLocalInt(OBJECT_SELF,"PCTALK",3);
 PlayAnimation(ANIMATION_PLACEABLE_ACTIVATE);
 SendMessageToPC(oPC,"The device has been activated.");
 GiveXPToCreature(oPC,30);

 if (nCount==5)
  SignalEvent(oOrb,EventUserDefined(100));
}
