with Host; use Host;

procedure Features is

   Size : constant := 100;

   type Numbers_Type is array (Positive range <>) of Integer;
   type Pair is record
      Number : Integer;
      Letter : Character;
   end record;
   type Pairs_Type is array (1 .. 4) of Pair;

   Line    : String (1 .. 20);
   Numbers : Numbers_Type (1 .. Size);
   Pairs   : Pairs_Type;
   Length  : Integer := 0;
   B       : Integer;
   Before  : Character;

   procedure Put_Number (N : Integer) is
      M : Integer := N;
   begin
      if M < 0 then
         Put_Byte (45);
         M := -M;
      end if;
      if M > 9 then
         Put_Number (M / 10);
      end if;
      Put_Byte (48 + M mod 10);
   end Put_Number;

   procedure Put_Text (Text : String) is
   begin
      for I in Text'Range loop
         Put_Byte (Character'Pos (Text (I)));
      end loop;
   end Put_Text;

   function Sum (A : Numbers_Type) return Integer is
      S : Integer := 0;
   begin
      for I in A'Range loop
         S := S + A (I);
      end loop;
      return S;
   end Sum;

begin
   loop
      B := Get_Byte;
      exit when B < 0 or else B = 10;
      Length := Length + 1;
      Line (Length) := Character'Val (B);
   end loop;
   for I in 1 .. Length loop
      for J in I + 1 .. Length loop
         if Line (J) < Line (I) then
            Before := Line (I);
            Line (I) := Line (J);
            Line (J) := Before;
         end if;
      end loop;
   end loop;
   for I in 1 .. Length loop
      Put_Byte (Character'Pos (Line (I)));
   end loop;
   for I in 1 .. Size loop
      Numbers (I) := I * I - 50;
   end loop;
   Put_Byte (32);
   Put_Number (Sum (Numbers));
   Put_Byte (32);
   Put_Number ((-7) / 2);
   Put_Number ((-7) mod 3);
   Put_Number ((-7) rem 3);
   Pairs (3).Number := 12;
   Pairs (3).Letter := 'z';
   Put_Number (Pairs (3).Number);
   Put_Byte (Character'Pos (Pairs (3).Letter));
   case Length is
      when 0 =>
         Put_Text ("empty");
      when 7 =>
         Put_Text (" seven ");
      when others =>
         Put_Text ("other");
   end case;
   Put_Byte (10);
   Stop (0);
end Features;
