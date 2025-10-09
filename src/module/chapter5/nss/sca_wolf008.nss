void main()
{
 object oPC=GetPCSpeaker();
 object oSpwn=GetObjectByTag("wp_drdquest007");
 location lSpwn=GetLocation(oSpwn);

 CreateObject(OBJECT_TYPE_PLACEABLE,"pl_treaschest007",lSpwn);
 CreateObject(OBJECT_TYPE_PLACEABLE,"sparkmark001",lSpwn);
 SetMapPinEnabled(oSpwn,1);
 SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
 SendMessageToPC(oPC,"You learned something useful.");
 GiveXPToCreature(oPC,50);
}
