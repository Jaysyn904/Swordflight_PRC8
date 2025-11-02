void main()
{
 object oDoor=GetNearestObject(OBJECT_TYPE_DOOR);

 ActionMoveToObject(oDoor);
 SetImmortal(OBJECT_SELF,FALSE);
 DestroyObject(OBJECT_SELF,5.0);
}
