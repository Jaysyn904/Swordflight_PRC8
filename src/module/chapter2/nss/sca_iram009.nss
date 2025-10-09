void main()
{
 object oNote=GetObjectByTag("wp_monktrain002");
 object oTrigger=GetObjectByTag("tg_monktrain002");

 SetMapPinEnabled(oNote,1);
 SetLocalInt(oTrigger,"STAGE",1);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
}
