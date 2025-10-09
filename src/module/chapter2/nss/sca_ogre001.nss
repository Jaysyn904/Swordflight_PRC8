void main()
{
 object oPC=GetPCSpeaker();

 SendMessageToPC(oPC,"You have avoided a fight with this ogre.");
 GiveXPToCreature(oPC,200);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
 SetPlotFlag(OBJECT_SELF,TRUE);
}
