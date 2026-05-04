# BUILDING 
# Get .NET SDK image to compile the code
FROM mcr.microsoft.com/dotnet/sdk:10.0 AS build
WORKDIR /src


# Copy everything and build the app
COPY . .
RUN dotnet publish "SampleApi.csproj" -c Release -o /app/publish

# RUNTIME
# Switch to the ASP.NET  image for the final container
FROM mcr.microsoft.com/dotnet/aspnet:10.0 AS final
WORKDIR /app
COPY --from=build /app/publish .

# Tell Docker to run my API when the container starts
ENTRYPOINT ["dotnet", "SampleApi.dll"]
