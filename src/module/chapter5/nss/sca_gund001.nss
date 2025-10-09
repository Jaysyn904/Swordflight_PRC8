void main()
{
 object oPC=GetPCSpeaker();

 GiveXPToCreature(oPC,80);
 SetLocalInt(GetModule(),"GUNDSTR",1);
}
