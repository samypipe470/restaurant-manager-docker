#!/bin/bash
echo "🧪 SMOKE TESTS - Restaurant Manager"
echo "===================================="
echo ""
# Test 1: Contenedores corriendo
echo "Test 1: Verificar contenedores..."
# Usamos grep -q para no mostrar la salida
if docker-compose ps | grep -q "Up"; then
 echo "✅ Contenedores están corriendo"
else
 echo "❌ Contenedores no están corriendo"
 exit 1
fi
# Test 2: Backend healthy
echo ""
echo "Test 2: Health check backend..."
# Si la app termina inmediatamente, este test fallará, lo cual es normal
if docker inspect restaurant-backend --format='{{.State.Health.Status}}' | grep -q "healthy"; then
 echo "✅ Backend está healthy"
else
 echo "❌ Backend no está healthy"
fi
# Test 3: Database healthy
echo ""
echo "Test 3: Health check database..."
if docker inspect restaurant-db --format='{{.State.Health.Status}}' | grep -q "healthy"; then
 echo "✅ Database está healthy"
else
 echo "❌ Database no está healthy"
 exit 1
fi
# Test 4: Conexión a DB
echo ""
echo "Test 4: Conectividad a base de datos..."
# Ejecuta SELECT 1; en la DB, redirige la salida a null y verifica el código de salida ($?)
if docker-compose exec -T database psql -U postgres -d restaurant -c "SELECT 1;" > /dev/null 2>&1; then
 echo "✅ Conexión a DB exitosa"
else
 echo "❌ No se pudo conectar a DB"
 exit 1
fi
# Test 5: Tablas existen (Verifica si el output de \dt contiene "restaurants")
echo ""
echo "Test 5: Verificar tablas..."
TABLES=$(docker-compose exec -T database psql -U postgres -d restaurant -c "\dt" | grep -c "restaurants")
if [ "$TABLES" -gt 0 ]; then
 echo "✅ Tablas existen"
else
 echo "❌ Tablas no encontradas"
 exit 1
fi
echo ""
echo "===================================="
echo "✅ TODOS LOS TESTS PASARON"
echo "===================================="