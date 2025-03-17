# CaΣoS-for-the-impatient

## Polynomials

Define your **indeterminate variable** with

```matlab
x = casos.Indeterminates('x')
```

which you can now use to define a polynomial (with constant coefficients)

```matlab
y = 5*x + 7*x^2
-----------------
    y = 

        5*x + 7*x^2
```

It is also possible to define a polynomial with symbolic coefficients. Either, you can define them explicitly with

```matlab
c = casos.PS.sym('c',2)
-----------------
    c = 

        [(c_0)]
        [(c_1)]
``` 

```matlab
y = c(1)*x + c(2)*x^2
-----------------
    y = 

        (c_0)*x + (c_1)*x^2
```

or you can directly add symbolic coefficients to a monomial pattern to obtain the same result with 

```matlab
y = casos.PS.sym('c', monomials(x,1:2))
-----------------
    y = 

        (c_0)*x + (c_1)*x^2
```

Here we built a polynomial with degrees from 1 to 2.

We can even use Matlabs [Symbolic Math Toolbox](https://de.mathworks.com/products/symbolic.html) to define constant polynomial expressions, for example:

```matlab
x = sym('x', [2,1]);
f = [x(1)^2 + 5*x(2);
    x(1)^3 - 6*x(2)^4];
fFun = matlabFunction(f);

fPoly = fFun(x(1),x(2))

------------------
    fPoly =
    
        x1^2 + 5*x2
        x1^3 - 6*x2^4
```

> [!Tip] Working with indeterminates
> If you want to work with vectors of indeterminates in an intuitive way, simply define the polynomial
> `x = casos.PS('x',6)`.