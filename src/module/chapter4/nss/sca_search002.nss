void main()
{
 object oPC=GetPCSpeaker();
 int nLevel=GetHitDice(oPC);
 int nRnd=Random(5)+1;
 int nXP=(400/nLevel)+40+d6();
 location lTreas=GetLocation(GetNearestObjectByTag("wp_searchspwn001"));

 CreateObject(OBJECT_TYPE_PLACEABLE,"pl_uncover001",lTreas);
 CreateObject(OBJECT_TYPE_PLACEABLE,"sparkmark001",lTreas);
 GiveXPToCreature(oPC,nXP);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
}
