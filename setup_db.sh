#!/bin/bash

echo "=== Konfiguracja Połączenia z Bazą Danych ==="
read -p "Podaj użytkownika SQL (domyślnie 'sa'): " db_user
db_user=${db_user:-sa}

read -s -p "Podaj hasło SQL: " db_pass
echo ""

read -p "Podaj nazwę bazy danych (domyślnie 'SchoolRegisterDB'): " db_name
db_name=${db_name:-SchoolRegisterDB}

echo "[1/4] Generowanie SchoolRegister.Web/appsettings.json..."
cat <<JSON > SchoolRegister.Web/appsettings.json
{
  "Logging": {
    "LogLevel": {
      "Default": "Information",
      "Microsoft.AspNetCore": "Warning"
    }
  },
  "AllowedHosts": "*",
  "ConnectionStrings": {
    "DefaultConnection": "Server=localhost,1433;Database=${db_name};User Id=${db_user};Password=${db_pass};TrustServerCertificate=True;MultipleActiveResultSets=true"
  }
}
JSON

echo "[2/4] Dodawanie referencji i narzędzi do projektu Web..."
dotnet add SchoolRegister.Web/SchoolRegister.Web.csproj reference SchoolRegister.DAL/SchoolRegister.DAL.csproj
dotnet add SchoolRegister.Web/SchoolRegister.Web.csproj package Microsoft.EntityFrameworkCore.Design --version 8.0.2

echo "[3/4] Wstrzykiwanie konfiguracji DbContext do Program.cs..."
if ! grep -q "using Microsoft.EntityFrameworkCore;" SchoolRegister.Web/Program.cs; then
    sed -i '1i using Microsoft.EntityFrameworkCore;\nusing SchoolRegister.DAL;' SchoolRegister.Web/Program.cs
fi

if ! grep -q "AddDbContext" SchoolRegister.Web/Program.cs; then
    sed -i '/var builder = WebApplication.CreateBuilder(args);/a \
builder.Services.AddDbContext<ApplicationDbContext>(options => \
    options.UseSqlServer(builder.Configuration.GetConnectionString("DefaultConnection")));' SchoolRegister.Web/Program.cs
fi

echo "[4/4] Instalacja dotnet-ef i wykonanie pierwszej migracji..."
dotnet tool install --global dotnet-ef --version 8.0.2 2>/dev/null || true
export PATH="$PATH:$HOME/.dotnet/tools"

dotnet build
dotnet ef migrations add Init -p SchoolRegister.DAL/SchoolRegister.DAL.csproj -s SchoolRegister.Web/SchoolRegister.Web.csproj

echo "=== GOTOWE ==="
