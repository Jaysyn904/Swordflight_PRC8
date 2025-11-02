void main()
{
 object oPC=GetPCSpeaker();
 int nAmmo=GetLocalInt(OBJECT_SELF,"AMMOMADE")+1;

 CreateItemOnObject("boltcft002",oPC,99);
 GiveXPToCreature(oPC,60);
 SetLocalInt(OBJECT_SELF,"AMMOMADE",nAmmo);
}
