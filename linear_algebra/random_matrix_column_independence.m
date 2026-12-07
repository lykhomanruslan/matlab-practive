N = 10000;
count = 0;

for i = 1:N

    A = rand(5,5);

    if independentColumns(A) == 0
        count = count + 1;
    end

end

function result = independentColumns(A)

    [R, pivotColumns] = rref(A);

    [rows, columns] = size(A);

    if size(pivotColumns, 2) == columns
        result = 1;
    else
        result = 0;
    end

end
