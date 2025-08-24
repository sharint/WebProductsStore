using Microsoft.AspNetCore.Mvc;
using Microsoft.AspNetCore.Mvc.Filters;

namespace WebProductsStore.Filters
{
    [AttributeUsage(AttributeTargets.Method)]
    public class BusinessHoursOnlyAttribute : Attribute, IAsyncActionFilter
    {
        public async Task OnActionExecutionAsync(ActionExecutingContext context, ActionExecutionDelegate next)
        {
            var currentTime = DateTime.Now.TimeOfDay;
            var startTime = new TimeSpan(8, 0, 0);
            var endTime = new TimeSpan(20, 0, 0);

            if (currentTime < startTime || currentTime > endTime)
            {
                context.Result = new ObjectResult("Работа с продуктами доступна только с 8:00 до 20:00")
                {
                    StatusCode = StatusCodes.Status403Forbidden
                };
                return;
            }

            await next();
        }
    }
}
