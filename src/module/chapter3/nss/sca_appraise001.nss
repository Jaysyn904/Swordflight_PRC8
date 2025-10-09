void main()
{
 object oPC=GetPCSpeaker();

 GiveXPToCreature(oPC,50);
 CreateItemOnObject("appraisesword001",oPC);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
}
