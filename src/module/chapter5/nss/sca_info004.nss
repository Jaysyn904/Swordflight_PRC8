void main()
{
 object oPC=GetPCSpeaker();
 int nDone=GetLocalInt(OBJECT_SELF,"INFODONE");
 object oArea=GetArea(OBJECT_SELF);

 SetLocalInt(oArea,"INFODONE",nDone+1);
}
