void main()
{
 string sDoor=GetLocalString(OBJECT_SELF,"MYDOOR");
 object oDoor=GetObjectByTag(sDoor);

 ActionMoveToObject(oDoor,TRUE);
 DestroyObject(OBJECT_SELF,7.5);
}
