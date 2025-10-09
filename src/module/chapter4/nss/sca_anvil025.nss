void main()
{
 object oPC=GetPCSpeaker();
 //int nAmmo=GetLocalInt(OBJECT_SELF,"AMMOMADE")+1;

 CreateItemOnObject("bulletcft002",oPC,99);
 GiveXPToCreature(oPC,80);
 //SetLocalInt(OBJECT_SELF,"AMMOMADE",nAmmo);
}
