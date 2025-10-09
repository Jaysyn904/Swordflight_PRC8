void main()
{
 object oPC=GetPCSpeaker();
 effect eUnlock=EffectVisualEffect(VFX_IMP_KNOCK);
 int nXP=GetLocalInt(OBJECT_SELF,"MYXP");
 string sMessage=GetLocalString(OBJECT_SELF,"MYMESSAGE");
 int nCount=GetLocalInt(OBJECT_SELF,"PCTALK");

 SetLocked(OBJECT_SELF,FALSE);
 DelayCommand(0.5,PlaySound("gui_picklockopen"));
 DelayCommand(0.5,ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,OBJECT_SELF));
 SendMessageToPC(oPC,sMessage);
 GiveXPToCreature(oPC,nXP);
 SetLocalInt(OBJECT_SELF,"PCTALK",nCount+1);
 ActionOpenDoor(OBJECT_SELF);
}
