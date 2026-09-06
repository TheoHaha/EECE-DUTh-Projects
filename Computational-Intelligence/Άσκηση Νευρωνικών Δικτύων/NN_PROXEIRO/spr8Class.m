function C = spr8Class(data, x)

     C = [];

     for i = 1:size(data, 1)
         if data(i, 1) == x
            C = [C; data(i, :)];
         end
     end
end