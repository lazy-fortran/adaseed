with Host; use Host;

procedure Stopped_Overflow is
begin
   Put_Byte (2000000000 + Get_Byte + 2000000000);
end Stopped_Overflow;
