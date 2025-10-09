void main()
{
 object oLam=GetObjectByTag("lamash001");

 SetLocalInt(oLam,"PCTALK",1);
 SetLocked(OBJECT_SELF,FALSE);
 PlaySound("gui_picklockopen");
}
