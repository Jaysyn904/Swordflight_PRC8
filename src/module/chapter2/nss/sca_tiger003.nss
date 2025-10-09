void main()
{
 object oPC=GetPCSpeaker();
 object oDoor=GetObjectByTag("dr_ship101");
 object oPenguin=GetObjectByTag("penguin101");
 object oTiger=GetObjectByTag("diretiger101");

 SetLocked(oDoor,FALSE);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectDeath(),oPenguin);
 SetIsTemporaryFriend(oPC,oTiger);
 CreateItemOnObject("tigerdagger101",oPC);
 SetLocalInt(OBJECT_SELF,"PCTALK",2);
}
