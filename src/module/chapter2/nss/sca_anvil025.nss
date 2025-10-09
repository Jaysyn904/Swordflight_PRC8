void main()
{
 object oPC=GetPCSpeaker();
 int nAmmo=GetLocalInt(OBJECT_SELF,"AMMOMADE")+1;

 CreateItemOnObject("bulletcft001",oPC,99);
 GiveXPToCreature(oPC,40);
 SetLocalInt(OBJECT_SELF,"AMMOMADE",nAmmo);
}
