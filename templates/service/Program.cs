var builder = WebApplication.CreateBuilder(args);
builder.Services.AddHealthChecks();
var app = builder.Build();
app.MapHealthChecks("/health");
app.MapGet("/", () => Results.Ok(new { service = "ReliableApi" }));
app.Logger.LogInformation("Starting service {Service}", "ReliableApi");
app.Run();
