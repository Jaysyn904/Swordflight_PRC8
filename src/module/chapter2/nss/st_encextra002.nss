void main()
{
 object oPC=GetEnteringObject();
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 object oSpwn=GetNearestObjectByTag("wp_mmorcspwn101",oPC);

 if (nDone==TRUE)
  return;

 if (!GetIsPC(oPC))
  return;

 FloatingTextStringOnCreature("You hear sounds of fighting to the south.",oPC);
 CreateObject(OBJECT_TYPE_CREATURE,"blzorcx001",GetLocation(oSpwn));
 SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
}
