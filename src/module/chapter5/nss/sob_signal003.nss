void main()
{
 object oArea=GetArea(OBJECT_SELF);

 SignalEvent(oArea,EventUserDefined(150));
}
