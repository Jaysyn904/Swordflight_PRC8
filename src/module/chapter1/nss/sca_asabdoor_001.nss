void main()
{
 object oDoorA=GetObjectByTag("ACDoor08");
 object oDoorB=GetObjectByTag("ACDoor09");

 SetLocked(oDoorA,FALSE);
 SetLocked(oDoorB,FALSE);
 ActionOpenDoor(OBJECT_SELF);
}
