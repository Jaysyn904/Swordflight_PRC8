void main()
{
 object oSpwn=GetObjectByTag("wp_zagdrspwn001");

 CreateObject(OBJECT_TYPE_PLACEABLE,"dr_scrtzag001",GetLocation(oSpwn));
 SetMapPinEnabled(oSpwn,1);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
}
