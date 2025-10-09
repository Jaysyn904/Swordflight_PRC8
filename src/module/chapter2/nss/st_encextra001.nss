void main()
{
 object oPC=GetEnteringObject();
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 object oSpwn=GetNearestObjectByTag("wp_mmaraneaspwn001",oPC);

 if (nDone==TRUE)
  return;

 if (!GetIsPC(oPC))
  return;

 CreateObject(OBJECT_TYPE_CREATURE,"aranea003",GetLocation(oSpwn));
 SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
}
