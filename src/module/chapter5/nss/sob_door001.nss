//Auto-close & lock a door a few seconds after it is opened, by whatever means
void main()
{
 DelayCommand(6.10,ActionCloseDoor(OBJECT_SELF));
 DelayCommand(6.11,SetLocked(OBJECT_SELF,TRUE));
}
