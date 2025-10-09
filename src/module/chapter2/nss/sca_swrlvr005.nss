void main()
{
 object oPC=GetPCSpeaker();
 object oLvr=GetObjectByTag("pl_swrlvr502");

 SetLocalInt(oLvr,"REPAIR",FALSE);
 GiveXPToCreature(oPC,50);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
}
