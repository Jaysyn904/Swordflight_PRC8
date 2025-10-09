void main()
{
 object oPC=GetPCSpeaker();
 int nAmmo=GetLocalInt(OBJECT_SELF,"AMMOMADE")+1;

 CreateItemOnObject("throwaxecft001",oPC,50);
 GiveXPToCreature(oPC,40);
 SetLocalInt(OBJECT_SELF,"AMMOMADE",nAmmo);
}
