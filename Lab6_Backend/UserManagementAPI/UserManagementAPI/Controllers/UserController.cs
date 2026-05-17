using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;

namespace UserManagementAPI.Controllers
{
    [Authorize(Roles = "User")] 
    [Route("api/[controller]")]
    [ApiController]
    public class UserController : ControllerBase
    {
        [HttpGet]
        public IActionResult Get()
        {
            return Ok("Chào bạn User bình thường! Đây là dữ liệu của bạn.");
        }
    }
}