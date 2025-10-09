void main()
{
 object oDoor=GetNearestObject(OBJECT_TYPE_DOOR);

 ActionMoveToObject(oDoor);
 DestroyObject(OBJECT_SELF,5.0);
}
