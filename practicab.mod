# Conjuntos
set INTERSECTIONS;
set PATHS;
set PROHIBITED within INTERSECTIONS;
set FIXED within INTERSECTIONS;
set path_intersections within {PATHS, INTERSECTIONS};
set intersection_neighborhood within {INTERSECTIONS, INTERSECTIONS};

# Parámetros
param path_flow{PATHS};

# Variables
var x{i in INTERSECTIONS} binary;  # 1 si colocamos sensor en la intersección i
var y{c in PATHS} binary;          # 1 si el camino c está sensorizado (mínimo 2 sensores)

# Función objetivo: Maximizar el flujo detectado
maximize flujo_total:
    sum {c in PATHS} path_flow[c] * y[c];

# Restricciones

# Relacionar sensores con caminos: si un camino está sensorizado, tiene al menos 2 sensores en sus intersecciones
subject to SensorPorCamino{c in PATHS}:
    sum {(c,i) in path_intersections} x[i] >= 2 * y[c];

# Intersecciones prohibidas: no se puede instalar sensor
subject to InterseccionesProhibidas{p in PROHIBITED}:
    x[p] = 0;

# Intersecciones fijas: se debe instalar sensor
subject to InterseccionesObligatorias{s in FIXED}:
    x[s] = 1;

# Máximo número de sensores permitidos
subject to MaximoSensores:
    sum {i in INTERSECTIONS} x[i] <= 15;

# Evitar solapamiento de sensores a menos de 300 metros
subject to VecinosNoSimultaneos {(i,j) in intersection_neighborhood: i < j}:
    x[i] + x[j] <= 1;

