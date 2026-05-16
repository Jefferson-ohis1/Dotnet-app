## Build stage
# Base image
FROM mcr.microsoft.com/dotnet/sdk:8.0 AS build

# work directory for the build image
WORKDIR /app

# Copy dependencies into work directory /app
COPY *.csproj /app

# install dependencies into work directory /app
RUN dotnet restore

# copy other files(source code) into work directory 
COPY . .

# build the artifacts
RUN dotnet publish -c Release -o out

## run stage
# Base image
FROM mcr.microsoft.com/dotnet/aspnet:8.0

# work directory for run stage
WORKDIR /app

# copy the build artifacts into the run stage work directory
COPY --from=build /app/out .

# expose dotnet port
EXPOSE 8080

# environment variable
ENV ASPNETCORE_URLS=http://+:8080


# command to start the application
ENTRYPOINT ["dotnet", "tech365dotnetapps.dll"]



