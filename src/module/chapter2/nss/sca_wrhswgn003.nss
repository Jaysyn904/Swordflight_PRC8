void main()
{
 object oPC=GetPCSpeaker();
 object oSelf=OBJECT_SELF;

 CreateItemOnObject("workgloves001",oPC);
 GiveXPToCreature(oPC,75);
 SetLocalInt(oSelf,"SEARCHDONE",TRUE);
 SetLocalInt(oSelf,"DIRECT",FALSE);
}
