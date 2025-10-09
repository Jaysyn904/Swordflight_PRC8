void main()
{
 object oPC=GetPCSpeaker();
 //int nAmmo=GetLocalInt(OBJECT_SELF,"AMMOMADE")+1;

 CreateItemOnObject("throwaxecft002",oPC,50);
 GiveXPToCreature(oPC,80);
 //SetLocalInt(OBJECT_SELF,"AMMOMADE",nAmmo);
}
