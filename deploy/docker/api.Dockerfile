# syntax=docker/dockerfile:1.8

FROM mcr.microsoft.com/dotnet/sdk:10.0.404-noble AS build
WORKDIR /src

COPY red-hawks/services/backend/src/RedHawks.Domain/RedHawks.Domain.csproj src/RedHawks.Domain/
COPY red-hawks/services/backend/src/RedHawks.Application/RedHawks.Application.csproj src/RedHawks.Application/
COPY red-hawks/services/backend/src/RedHawks.Infrastructure/RedHawks.Infrastructure.csproj src/RedHawks.Infrastructure/
COPY red-hawks/services/backend/src/RedHawks.Api/RedHawks.Api.csproj src/RedHawks.Api/
RUN dotnet restore src/RedHawks.Api/RedHawks.Api.csproj

COPY red-hawks/services/backend/src/ src/
RUN dotnet publish src/RedHawks.Api/RedHawks.Api.csproj \
    --configuration Release \
    --no-restore \
    --output /app/publish \
    /p:ContinuousIntegrationBuild=true \
    /p:UseAppHost=false

FROM mcr.microsoft.com/dotnet/aspnet:10.0.10-noble-chiseled-extra AS runtime
ARG APP_UID=1654
WORKDIR /app
COPY --from=build --chown=${APP_UID}:${APP_UID} /app/publish .

ENV ASPNETCORE_HTTP_PORTS=8080 \
    ASPNETCORE_FORWARDEDHEADERS_ENABLED=true \
    DOTNET_EnableDiagnostics=0 \
    DOTNET_SYSTEM_GLOBALIZATION_INVARIANT=false
EXPOSE 8080
USER ${APP_UID}
ENTRYPOINT ["dotnet", "RedHawks.Api.dll"]
