void main()
{
 object oNote=GetObjectByTag("wp_monktrain001");
 object oTrigger=GetObjectByTag("tg_monktrain001");

 SetMapPinEnabled(oNote,1);
 SetLocalInt(oTrigger,"STAGE",1);
}
