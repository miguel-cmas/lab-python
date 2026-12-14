# Ejercicio extra: más tamaños

En 3.3 c) solo probé 10$^7$ y 10$^8$ y dije que solo Numba empeoraba con el tamaño. Para comprobarlo he lanzado el mismo notebook con `sbatch` con más tamaños (10$^6$, 3·10$^6$, 2·10$^7$ y 5·10$^7$) y he repetido varios tres veces. Las salidas están en esta carpeta.

Tiempo por elemento en ns (mediana de las medidas de cada tamaño):

|Método|10$^6$|3·10$^6$|10$^7$|2·10$^7$|5·10$^7$|10$^8$|
|---|---|---|---|---|---|---|
|Lista, bucle for|13,50|12,43|12,45|13,07|13,67|12,40|
|np.sum()|0,11|0,14|0,33|0,35|0,34|0,33|
|Numba, bucle|0,29|0,29|0,48|1,57|0,45|1,57|

Lo que veo:

- El bucle de Python tarda casi lo mismo por elemento en todos los tamaños.
    
- `np.sum()` tarda menos por elemento con tamaños pequeños (10$^6$ y 3·10$^6$) que con los grandes.
    
- Numba no empeora poco a poco: a veces tarda más y a veces menos por elemento, y no sé por qué.
    
- Numba y `np.sum()` siguen siendo mucho más rápidos que el bucle de Python en todos los tamaños.
    

Corrección: en 3.3 c) dije que solo Numba empeoraba con el tamaño, y con más tamaños no es cierto. Antes tenía solo dos puntos.