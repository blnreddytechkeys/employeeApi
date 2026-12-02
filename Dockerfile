# =====================================
# STAGE 1: BUILD
# =====================================

FROM mcr.microsoft.com/dotnet/sdk:10.0 AS build

WORKDIR /src

COPY employeeApi.csproj .

RUN dotnet restore

COPY . .

RUN dotnet publish -c Release -o /app/publish


# =====================================
# STAGE 2: RUNTIME
# =====================================

FROM mcr.microsoft.com/dotnet/aspnet:10.0 AS final

WORKDIR /app

COPY --from=build /app/publish .

ENV ASPNETCORE_HTTP_PORTS=8080

EXPOSE 8080

ENTRYPOINT ["dotnet", "employeeApi.dll"]