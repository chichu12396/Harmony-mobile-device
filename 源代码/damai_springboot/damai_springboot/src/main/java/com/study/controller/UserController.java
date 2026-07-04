package com.study.controller;
import java.util.Map;
import java.util.HashMap;
import com.study.entity.Result;
import com.study.entity.User;
import com.study.service.UserService;
import com.study.utils.JwtUtil;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/user")
public class UserController {

    @Autowired
    private UserService userService;
    @Autowired
    private JwtUtil jwtUtil;

    // 手机号快捷登录
    @PostMapping("/login")
    public Result<Map<String, Object>> login(@RequestParam String phone) {
        User user = userService.loginByPhone(phone);
        if (user != null) {
            // 👇 1. 登录成功，生成 Token（一般将用户的 ID 存入 Token 中）[cite: 1978]
            String token = jwtUtil.createToken(user.getUserId()); // 注意：方法名看你 JwtUtil 里是怎么写的

            // 👇 2. 将用户信息和 Token 打包一起返回给前端
            Map<String, Object> data = new HashMap<>();
            data.put("user", user);
            data.put("token", token);

            return Result.success(data);
        } else {
            return Result.error("用户不存在，请先注册");
        }
    }

    // 获取用户信息
    @GetMapping("/info")
    public Result<User> getUserInfo(@RequestParam Integer userId) {
        return Result.success(userService.getUserById(userId));
    }
}