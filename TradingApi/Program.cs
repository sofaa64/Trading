using MongoDB.Bson;
using MongoDB.Driver;

var builder = WebApplication.CreateBuilder(args);

// Swagger для теста (опционально)
builder.Services.AddEndpointsApiExplorer();
builder.Services.AddSwaggerGen();

// Добавляем CORS, чтобы Flutter Web мог обращаться к API
builder.Services.AddCors(options =>
{
    options.AddDefaultPolicy(policy =>
    {
        policy.AllowAnyOrigin()
              .AllowAnyHeader()
              .AllowAnyMethod();
    });
});

var app = builder.Build();


app.UseCors();


app.UseSwagger();
app.UseSwaggerUI();


var client = new MongoClient("mongodb://localhost:27017");
var database = client.GetDatabase("chatdb");
var collection = database.GetCollection<BsonDocument>("messages");

app.MapPost("/api/messages", async (MessageDto message) =>
{
    if (string.IsNullOrWhiteSpace(message.Text))
        return Results.BadRequest(new { error = "Text cannot be empty" });

    var doc = new BsonDocument { { "text", message.Text }, { "createdAt", DateTime.UtcNow } };
    await collection.InsertOneAsync(doc);

    Console.WriteLine("Saved: " + message.Text);
    return Results.Ok(new { received = message.Text });
});

app.Run();

public record MessageDto(string Text);
