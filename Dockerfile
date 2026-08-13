FROM mcr.microsoft.com/dotnet/sdk:8.0
WORKDIR /api
COPY *.csproj ./
RUN dotnet restore
COPY . .
EXPOSE 5231
ENTRYPOINT [ "dotnet", "watch", "run", "--urls", "http://+:5231"]