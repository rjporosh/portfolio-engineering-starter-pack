namespace Servora.Application;
public sealed record AppError(string Code, string Message, string? Field = null);
public sealed record Result<T>(bool IsSuccess, T? Data, IReadOnlyList<AppError> Errors, string? CorrelationId = null)
{
    public static Result<T> Success(T data, string? correlationId = null) =>
        new(true, data, Array.Empty<AppError>(), correlationId);
    public static Result<T> Failure(IEnumerable<AppError> errors, string? correlationId = null) =>
        new(false, default, errors.ToArray(), correlationId);
}
