void main()
{
 object oDoor=GetObjectByTag("dr_mazar001");

 ActionMoveToObject(oDoor,TRUE);
 DestroyObject(OBJECT_SELF,5.0);
}
