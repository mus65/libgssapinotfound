FROM mcr.microsoft.com/dotnet/sdk:11.0.100-preview.2 AS build
WORKDIR /build
COPY . .
RUN dotnet publish -o /app libgssapinotfound.csproj

FROM mcr.microsoft.com/dotnet/runtime:11.0.0-preview.2-resolute-chiseled
COPY --from=build /app /app
ENTRYPOINT ["/app/libgssapinotfound"]
