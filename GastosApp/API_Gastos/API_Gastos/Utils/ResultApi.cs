namespace API_Gastos.Utils
{
    public class ResultApi
    {
        public bool Success { get; }
        public string[] Messages { get; }
        protected ResultApi(bool success, string[] messages)
        {
            Success = success;
            Messages = messages ?? Array.Empty<string>();
        }

        public static ResultApi Complete(string message)
        {
            return new ResultApi(true, new[] { message });
        }
        public static ResultApi Failure(string message)
        {
            return new ResultApi(false, new[] { message });
        }

        public static ResultApi Failure(IEnumerable<string> messages)
        {
            return new ResultApi(false, messages.ToArray());
        }
    }
    public class ResultApi<T> : ResultApi
    {
        public T? Data { get; }

        private ResultApi(T? data, bool success, string[] messages) : base(success, messages)
        {
            Data = data;
        }
        public static ResultApi<T> Complete(T data)
        {
            return new ResultApi<T>(data, true, Array.Empty<string>());
        }

        public static ResultApi<T> Complete(T data, string message)
        {
            return new ResultApi<T>(data, true, new[] { message });
        }

        public new static ResultApi<T> Failure(string message)
        {
            return new ResultApi<T>(default, false, new[] { message });
        }

        public new static ResultApi<T> Failure(IEnumerable<string> messages)
        {
            return new ResultApi<T>(default, false, messages.ToArray());
        }
    }
}
