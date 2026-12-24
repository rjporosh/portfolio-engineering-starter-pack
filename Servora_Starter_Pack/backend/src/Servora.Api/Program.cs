var builder = WebApplication.CreateBuilder(args);
builder.Services.AddProblemDetails();
builder.Services.AddOpenApi();
var app = builder.Build();
if (app.Environment.IsDevelopment()) app.MapOpenApi();
app.MapGet("/health", () => Results.Ok(new { status = "healthy", service = "servora-api" }));
app.MapGet("/api/v1/meta", () => Results.Ok(new { name = "Servora API", version = "v1", status = "starter" }));
app.Run();
