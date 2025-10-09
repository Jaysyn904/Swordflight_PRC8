void main()
{
 object oPC=GetEnteringObject();
 object oArea=OBJECT_SELF;
 location lOrb=GetLocation(GetObjectByTag("pl_tombd004"));
 int nDone=GetLocalInt(oArea,"ONCEDONE");

 if (!GetIsPC(oPC))
  return;

 if (nDone==TRUE)
  return;

 CreateObject(OBJECT_TYPE_PLACEABLE,"sparkpurple001",lOrb,FALSE,"pl_tombd006");
 SetLocalInt(oArea,"ONCEDONE",TRUE);
}
