void main()
{
 object oPC=GetPCSpeaker();

 ExecuteScript("s_summon001",oPC);
 GiveXPToCreature(oPC,50);
 SetLocalInt(OBJECT_SELF,"PCTALK",2);
}
