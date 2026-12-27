with Host; use Host;

procedure Stopped_Index is
   type T is array (1 .. 4) of Integer;
   A : T;
begin
   A (Get_Byte + 6) := 1;
end Stopped_Index;
