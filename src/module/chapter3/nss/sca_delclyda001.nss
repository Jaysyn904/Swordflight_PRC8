void main()
{
 object oPC=GetPCSpeaker();
 object oArea=GetArea(OBJECT_SELF);

 SetLocalInt(oArea,"CONVODONE",TRUE);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
 GiveXPToCreature(oPC,150);
}
