FROM mcr.microsoft.com/dotnet/sdk:8.0 AS build
WORKDIR /App

# Copy everything
COPY . ./
# Restore as distinct layers
RUN dotnet restore
# Build and publish a release
RUN dotnet publish -o out

# Build runtime image
FROM mcr.microsoft.com/dotnet/aspnet:8.0 AS prod
WORKDIR /App

# Check the base image for your .NET app. If it's a slim image, you'll likely need to install curl.
# For Debian/Ubuntu-based images:
RUN apt-get update && apt-get install -y curl

COPY --from=build /App/out .

EXPOSE 5135

ENTRYPOINT ["dotnet", "ECommerceNextjs.dll"]