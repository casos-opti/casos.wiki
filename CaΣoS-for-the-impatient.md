# CaΣoS for the Impatient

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

% to Casos
xc = casos.Indeterminates('x',2)
fPoly = fFun(xc(1),xc(2))

------------------
    fPoly =
    
        x1^2 + 5*x2
        x1^3 - 6*x2^4
```

> [!Tip] Working with indeterminates
> If you want to work with vectors of indeterminates in an intuitive way, simply define the polynomial
> `x = casos.PS('x',6)`.

### Higher dimensions and matrices
Finally, we can even define polynomial matrices with arbitrary degrees and symbolic coefficients. Let us define an indeterminate $x \in \mathbb{R}^2$.

```matlab
x = casos.Indeterminates('x',2)
------------------
    x = 

        (x_1, x_2)
```

We can now define a generic monomial of degrees from 0 to 2 with

```matlab
mon = monomials(x,0:2)

------------------
% Tip for displaying monomial patterns: Turn into polynomial

>> casos.PS(mon)

    ans = 
        1 + x_1 + x_2 + x_1^2 + x_1*x_2 + x_2^2
```

Putting it all together we can build a 2x2 symbolic polynomial matrix with monomial degrees 0 to 1 with
```matlab
polyMat = casos.PS.sym('c', monomials(x,0:1), [2, 2])
------------------
polyMat = 

[(c_0) + (c_1)*x_1 + (c_2)*x_2,   (c_6) + (c_7)*x_1 + (c_8)*x_2]
[(c_3) + (c_4)*x_1 + (c_5)*x_2, (c_9) + (c_10)*x_1 + (c_11)*x_2]
```