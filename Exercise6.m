L = 4;
l = zeros(L);
x=2;
disp("The element is: ")
for c = 1:L
    for r = 1:L
        l(r,c) = r+ L*(c-1);
    end
end

disp(l)

prompt = "Insert the x-axis? ";
x1 = input(prompt)
prompt = "Insert the y-axis? ";
x2 = input(prompt)


for i = 1:x1
    for j = 1:x2
        x=l(i,j);
    end
end

disp(x)
disp("Showing index of a element")
prompt = "Insert the element ";
element = input(prompt)
disp("Element's index")
for a = 1:L
    for b = 1:L
        if (element == l(a,b))
            disp(a); disp(b);
        end
    end 
end
disp("Neighbor's index")
for a = 1:L
    for b = 1:L
        if (element == l(a,b))
            disp([a+1,b]);
            disp([a,b+1]);
            disp([a-1,b]);
            disp([a,b-1]);
        end
    end 
end
