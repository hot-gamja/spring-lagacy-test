package chapter11;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ResponseBody;

@Controller
public class UserController {

	@GetMapping("/user/login")
	public String login() {
		return "user/login";
	}
	
	// 이 컨트롤러 메서드중 이메서드만 JSON으로 응답
	@GetMapping("/user/login2")
	@ResponseBody
	public UserVO login2() {
		return new UserVO();
	}
}
