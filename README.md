# Spring Legacy 학습 프로젝트

## 프로젝트 개요
이 프로젝트는 **Spring Framework Legacy(3.x ~ 5.x)** 버전을 학습하기 위한 실습 예제 코드 모음입니다. Spring Boot가 아닌 전통적인 Spring Framework의 핵심 개념과 구조를 단계별로 학습하며, 토비의 스프링 3을 기반으로 한 체계적인 복습용 자료입니다.

## 개발 환경
- **Java Version**: 11
- **Spring Framework**: 5.2.25.RELEASE
- **AspectJ**: 1.9.25.1
- **MyBatis**: 3.5.19
- **Database**: MariaDB
- **Connection Pool**: HikariCP 7.0.2
- **Build Tool**: Maven
- **Packaging**: WAR

### 주요 의존성
- Spring Context, Spring WebMVC
- Spring JDBC, Spring TX
- MyBatis, MyBatis-Spring
- Lombok
- Jackson (API 처리용)
- Commons FileUpload
- Log4jdbc (SQL 로깅)

## Spring Framework 핵심 개념 정리

### Framework란?
- 일정한 구조와 규칙을 제공하여 개발자가 일관된 방식으로 애플리케이션을 개발할 수 있도록 돕는 틀
- 의존성 주입(DI)과 제어의 역전(IoC)을 통해 객체 간의 결합도를 낮추고, 테스트 용이성을 향상
- 다양한 모듈(Spring MVC, Spring Data, Spring Security 등)을 통해 엔터프라이즈급 기능 제공

**📖 토비 스프링 3 참조**: 1장 "오브젝트와 의존관계" (p.51~100)

### Spring Framework 특징

#### 1. 경량 컨테이너 (Lightweight Container)
- 기존 EJB와 같은 무거운 컴포넌트 대신 **POJO**(Plain Old Java Object)를 사용
- 애플리케이션의 객체 생명주기를 관리하고, 의존성 주입을 통해 객체 간의 관계를 설정
- **Bean**: Spring 컨테이너에 의해 생성되고 관리되는 객체 단위

**📖 토비 스프링 3 참조**: 1장 "IoC 컨테이너와 DI" (p.101~200)

#### 2. IoC (Inversion of Control, 제어의 역전)
- 객체의 생성과 관리를 개발자가 아닌 Spring 컨테이너가 담당
- 서블릿이나 빈 등을 개발자가 직접 생성하지 않고, 컨테이너가 대신 생성하고 주입
- 코드의 결합도를 낮추고 유연성을 높임

**📖 토비 스프링 3 참조**: 1장 "제어의 역전(IoC)" (p.101~115)

#### 3. DI (Dependency Injection, 의존성 주입)
- 객체 간의 의존성을 외부에서 주입하여 결합도를 낮춤
- 클래스 객체를 개발자가 코드에서 생성(`new`)하지 않고, 외부에서 주입받아 사용
- 주입 방식:
  - **Setter 주입**: `<property>` 태그 또는 setter 메서드
  - **Constructor 주입**: `<constructor-arg>` 태그 또는 생성자
  - **Field 주입**: `@Autowired` 어노테이션

**📖 토비 스프링 3 참조**: 1장 "의존관계 주입(DI)" (p.115~150)

#### 4. AOP (Aspect Oriented Programming, 관점 지향 프로그래밍)
- 횡단 관심사(Cross-cutting Concerns)를 모듈화하여 코드의 재사용성과 유지보수성 향상
- 핵심 기능 외 부수 기능들(로깅, 트랜잭션, 보안 등)을 분리 구현함으로써 모듈성 증가
- Advice, Pointcut, Aspect 등의 개념 활용

**📖 토비 스프링 3 참조**: 6장 "AOP" (p.401~490)

#### 5. 영속성 관련 서비스
- JDBC, MyBatis, JPA 등 다양한 데이터 액세스 기술 지원
- 트랜잭션 관리 추상화
- 예외 처리 일관성 제공

**📖 토비 스프링 3 참조**: 2장 "테스트", 3장 "템플릿" (p.151~280)

---

## Chapter별 학습 내용

### Chapter 01: Bean 설정, 생성, 사용
**학습 목표**: Spring IoC 컨테이너를 통한 Bean 생성 및 관리 방식 이해

#### 주요 내용
1. **XML 기반 설정 방식**
   - `beans.xml` 파일을 통한 Bean 정의
   - `ClassPathXmlApplicationContext`를 통한 컨텍스트 로딩
   - `<bean>` 태그로 객체 등록
   - Setter 주입: `<property>` 태그
   - Constructor 주입: `<constructor-arg>` 태그

2. **Java 기반 설정 방식**
   - `@Configuration` 어노테이션: 설정 클래스 선언
   - `@Bean` 어노테이션: 메서드 수준에서 Bean 등록
   - `AnnotationConfigApplicationContext`를 통한 컨텍스트 로딩

3. **Bean의 Singleton 특성**
   - 같은 ID로 조회한 Bean은 동일한 인스턴스 반환
   - `ctx.getBean("person", Person.class)` 활용

#### 핵심 코드
```java
// XML 방식
ClassPathXmlApplicationContext ctx =
    new ClassPathXmlApplicationContext("chapter01/beans.xml");
Person p = (Person)ctx.getBean("person");

// Java 방식
AnnotationConfigApplicationContext ctx =
    new AnnotationConfigApplicationContext(Beans.class);
Person p = ctx.getBean("person", Person.class);
```

**📖 토비 스프링 3 참조**:
- 1장 "1.5 스프링의 IoC" (p.101~115)
- 1장 "1.8 XML을 이용한 설정" (p.144~165)

**학습 포인트**:
- IoC 컨테이너의 역할
- Bean 생성과 관리의 책임이 개발자에서 컨테이너로 이전
- Singleton 패턴의 자동 적용

---

### Chapter 02: Bean 의존성 주입 (DI)
**학습 목표**: 객체 간 의존관계를 외부에서 주입하는 DI 개념 습득

#### 주요 내용
1. **의존성 주입의 필요성**
   - 기존 방식: `MemberDAO memberDao = new MemberDAO();` (강한 결합)
   - DI 방식: 외부에서 주입받아 사용 (느슨한 결합)

2. **Setter 기반 주입**
   - XML에서 `<property name="memberDao" ref="memberDAO"/>` 설정
   - Service에서 setter 메서드 정의: `setMemberDao(MemberDAO dao)`

3. **계층 구조**
   ```
   Service ← (주입) ← DAO
   ```
   - 추후 SpringMVC에서 `Controller ← Service ← DAO ← DB` 구조로 확장

#### 핵심 코드
```xml
<!-- beans.xml -->
<bean id="memberDAO" class="chapter02.MemberDAO"/>
<bean id="memberService" class="chapter02.MemberServiceImpl">
    <property name="memberDao" ref="memberDAO"/>
</bean>
```

```java
// MemberServiceImpl.java
private MemberDAO memberDao;
public void setMemberDao(MemberDAO dao) {
    this.memberDao = dao;
}
```

**📖 토비 스프링 3 참조**:
- 1장 "1.7 의존관계 주입(DI)" (p.115~143)
- 2장 "2.3 개발자를 위한 테스트 프레임워크 JUnit" (p.180~210)

**학습 포인트**:
- DI를 통한 결합도 감소
- 인터페이스를 통한 유연한 구조
- 테스트 용이성 향상

---

### Chapter 03: 자동 주입 (@Autowired)
**학습 목표**: 어노테이션 기반 자동 의존성 주입 이해

#### 주요 내용
1. **@Autowired 어노테이션**
   - **타입 기반 자동 주입**: 동일한 타입(또는 자동 형변환 가능한 타입)의 Bean을 자동으로 주입
   - Setter 메서드 불필요 (Field 주입 가능)
   - XML 설정에서 `<property>` 태그 불필요

2. **@Qualifier 어노테이션**
   - 같은 타입의 Bean이 여러 개 있을 경우 Bean 이름으로 구분
   - `@Qualifier("bbb")`: id가 "bbb"인 Bean 주입

3. **Java Config 방식**
   - `@Configuration`과 `@Bean`을 통한 설정
   - `@ComponentScan`을 통한 자동 스캔 준비

#### 핵심 코드
```java
@Autowired
@Qualifier("bbb")
private MemberDAO dao;
```

**📖 토비 스프링 3 참조**:
- 1장 "1.9 빈 스캐닝과 자동와이어링" (p.165~180)
- 7장 "7.5 애노테이션 설정" (p.520~550)

**학습 포인트**:
- 어노테이션 기반 설정의 편리함
- 타입 기반 자동 주입의 장단점
- @Qualifier를 통한 명시적 Bean 선택

---

### Chapter 04: Bean 자동 생성 (@Component 계열)
**학습 목표**: Component Scan을 통한 Bean 자동 등록 이해

#### 주요 내용
1. **@Component 계열 어노테이션**
   - `@Component`: 일반 컴포넌트
   - `@Controller`: MVC 패턴에서 컨트롤러 역할 (프레젠테이션 계층)
   - `@Service`: 비즈니스 로직을 처리하는 서비스 역할 (비즈니스 계층)
   - `@Repository`: 데이터 액세스 계층에서 사용 (퍼시스턴스 계층)

2. **자동 Bean 등록 규칙**
   - 클래스명의 첫 글자를 소문자로 변경하여 Bean ID로 사용
   - 예: `BoardController` → `boardController`

3. **ComponentScan 활성화**
   - `@ComponentScan(basePackages = "패키지명")` 설정
   - XML 방식: `<context:component-scan base-package="패키지명"/>`

#### 핵심 코드
```java
@Repository
public class BoardDAO {
    public void list() {
        System.out.println("게시판 조회");
    }
}

@Service
public class BoardServiceImpl implements BoardService {
    @Autowired
    private BoardDAO boardDao;
}

@Controller
public class BoardController {
    @Autowired
    private BoardService boardService;
}
```

**📖 토비 스프링 3 참조**:
- 1장 "1.9 빈 스캐닝과 자동와이어링" (p.165~180)
- 7장 "7.5.2 컴포넌트 스캔" (p.540~550)

**학습 포인트**:
- Stereotype 어노테이션의 역할 구분
- ComponentScan의 동작 원리
- 계층별 어노테이션 사용 관례

---

### Chapter 05: Spring MVC Controller
**학습 목표**: Spring MVC에서 HTTP 요청 처리 및 파라미터 바인딩 방법 학습

#### 주요 내용

#### 1. URL 매핑
- `@GetMapping`: HTTP GET 요청 매핑
- `@PostMapping`: HTTP POST 요청 매핑
- `@RequestMapping`: 모든 HTTP 메서드 매핑 가능

#### 2. 파라미터 받는 방법

**방법 1: HttpServletRequest**
```java
@GetMapping("/param.do")
public String param(HttpServletRequest request) {
    String id = request.getParameter("id");
    return "test";
}
```

**방법 2: @RequestParam**
- 파라미터 존재 여부, 기본값 설정 가능
```java
@GetMapping("/param2.do")
public String param2(@RequestParam(name="idx", required=false, defaultValue="0") String id) {
    return "test";
}
```

**방법 3: @ModelAttribute (커맨드 객체)**
- 파라미터명과 필드명이 일치하면 자동으로 저장 (setter 호출)
- 자동으로 `request.setAttribute()` 처리되어 JSP에서 바로 사용 가능
```java
public String regist(MemberVo vo, HttpServletRequest req) {
    // JSP에서 ${memberVo.name}으로 접근 가능
    return "member/regist";
}
```

**방법 4: @PathVariable (경로 변수)**
```java
@GetMapping("/view/{id}")
public String view(@PathVariable String id) {
    System.out.println("ID: " + id);
}
```

#### 3. 응답 처리

**void 반환**
- 요청 경로 그대로 JSP 경로로 포워딩
- `/member/test2.do` → `/member/test2.jsp`

**redirect**
```java
@GetMapping("/test4.do")
public String test4() {
    return "redirect:/member/test3.do";
}
```

#### 4. 데이터 전달 (Model)
```java
@GetMapping("/test5.do")
public String test5(Model model) {
    model.addAttribute("email", "hong@gmail.com");
    return "member/test5";
}
```

**ModelAndView 방식**
```java
@GetMapping("/test6.do")
public ModelAndView test6() {
    ModelAndView mav = new ModelAndView();
    mav.addObject("addr", "서울시 마포구");
    mav.setViewName("member/test6");
    return mav;
}
```

**📖 토비 스프링 3 참조**:
- 4장 "4.1 스프링 @MVC" (p.285~320)
- 4장 "4.2 컨트롤러" (p.320~380)

**학습 포인트**:
- Spring MVC의 요청 처리 흐름
- 파라미터 바인딩의 다양한 방법
- Model과 ModelAndView의 차이

---

### Chapter 06: AOP (Aspect Oriented Programming)
**학습 목표**: 관점 지향 프로그래밍을 통한 횡단 관심사 분리

#### 주요 내용

#### 1. AOP의 필요성
- 계산기 예제에서 모든 메서드에 중복되는 로깅, 실행 시간 측정 코드
- 핵심 기능(사칙연산)과 부가 기능(로깅)의 분리 필요

#### 2. AOP 구현 방식

**XML 방식 (chapter06)**
- `MethodInterceptor` 인터페이스 구현
- `beans.xml`에서 AOP 설정
```java
public class LoggingAdvice implements MethodInterceptor {
    @Override
    public Object invoke(MethodInvocation invocation) throws Throwable {
        System.out.println("메서드 호출 전");
        Object object = invocation.proceed(); // 주기능 실행
        System.out.println("메서드 호출 후");
        return object;
    }
}
```

**Java Config 방식 (chapter06_1)**
- `@Aspect`, `@Around`, `@Before`, `@After` 등 어노테이션 활용
- `@EnableAspectJAutoProxy` 설정 필요

#### 3. AOP 주요 용어
- **Aspect**: 횡단 관심사를 모듈화한 것
- **Advice**: 실제로 적용할 기능 (Before, After, Around 등)
- **Pointcut**: Advice를 적용할 위치 지정
- **JoinPoint**: Advice가 적용될 수 있는 지점

**📖 토비 스프링 3 참조**:
- 6장 "6.1 트랜잭션 코드의 분리" (p.401~420)
- 6장 "6.5 스프링 AOP" (p.460~490)

**학습 포인트**:
- 횡단 관심사와 핵심 관심사의 분리
- 프록시 패턴의 이해
- AOP의 활용 사례 (트랜잭션, 로깅, 보안 등)

---

### Chapter 07: MyBatis 연동 (SqlSessionTemplate)
**학습 목표**: Spring과 MyBatis 연동을 통한 데이터베이스 접근

#### 주요 내용

#### 1. MyBatis란?
- SQL 매핑 프레임워크
- 자바 객체와 SQL 문장을 매핑하여 데이터베이스와의 상호작용 간소화
- XML 파일이나 어노테이션으로 SQL 정의

#### 2. Spring-MyBatis 연동 구조
```
Controller → Service → DAO → SqlSessionTemplate → MyBatis → DB
```

#### 3. 주요 설정
- **SqlSessionFactoryBean**: MyBatis SqlSessionFactory 생성
- **SqlSessionTemplate**: MyBatis SqlSession 관리
- DAO에서 SqlSessionTemplate 주입받아 사용

#### 4. DAO 구현
```java
@Repository
public class StudentDAO {
    @Autowired
    private SqlSessionTemplate sst;

    public List<StudentVO> all(StudentVO vo) {
        return sst.selectList("student.all", vo);
    }

    public StudentVO view(int studno) {
        return sst.selectOne("student.view", studno);
    }
}
```

#### 5. MyBatis 주요 메서드
- `selectList()`: 여러 개 조회 (List 반환)
- `selectOne()`: 한 건 조회
- `insert()`, `update()`, `delete()`: DML 실행

#### 6. 파라미터 매핑
- `#{변수명}`: PreparedStatement 방식 (권장) - SQL Injection 방어
- `${변수명}`: Statement 방식 (동적 컬럼명 등 특수한 경우만 사용)

**📖 토비 스프링 3 참조**:
- 2장 "2.5 학습 테스트로 배우는 스프링" (p.210~230)
- 3장 "3.6 스프링의 JdbcTemplate" (p.270~280)

**학습 포인트**:
- MyBatis의 SQL 중심 접근 방식
- SqlSessionTemplate의 역할
- PreparedStatement의 중요성 (보안)

---

### Chapter 08: MyBatis Mapper 인터페이스 방식
**학습 목표**: MyBatis 3.0 이상의 Mapper 인터페이스 활용

#### 주요 내용

#### 1. Mapper 인터페이스 방식의 장점
- DAO 클래스 작성 불필요
- 인터페이스만 정의하면 MyBatis가 자동으로 구현체 생성
- 타입 안정성 향상

#### 2. Mapper 인터페이스 정의
```java
@Mapper
public interface StudentMapper {
    List<StudentVO> all(StudentVO vo); // 메서드명 = XML의 id
    StudentVO view(int studno);
}
```

#### 3. XML Mapper 작성
```xml
<mapper namespace="chapter08.StudentMapper">
    <select id="all" resultType="chapter08.StudentVO" parameterType="chapter08.StudentVO">
        SELECT * FROM student
        <include refid="whereSql"/>
    </select>
</mapper>
```

#### 4. 동적 SQL
- `<where>`: 동적 WHERE 절 생성
- `<if>`: 조건부 쿼리
- `<foreach>`: 반복문 (IN 절 등)
- `<sql>`, `<include>`: SQL 재사용

```xml
<sql id="whereSql">
    <where>
        <if test="searchWord != null and searchWord != ''">
            name LIKE '%${searchWord}%'
        </if>
        <if test="searchGrade > 0">
            AND grade = #{searchGrade}
        </if>
    </where>
</sql>
```

#### 5. log4jdbc 활용
- MyBatis SQL 실행 로그 확인
- 실제 실행되는 SQL문 디버깅 가능

**📖 토비 스프링 3 참조**:
- 3장 "3.5 템플릿과 콜백" (p.250~270)
- MyBatis는 토비 스프링 3 이후의 기술이므로 MyBatis 공식 문서 참조 권장

**학습 포인트**:
- Mapper 인터페이스의 동작 원리 (프록시 패턴)
- 동적 SQL의 활용
- namespace와 메서드명 매핑 규칙

---

### Chapter 09: 파일 업로드 및 RedirectAttributes
**학습 목표**: 파일 업로드 처리 및 리다이렉트 시 데이터 전달 방법

#### 주요 내용

#### 1. 파일 업로드
- **MultipartFile** 사용
- `commons-fileupload` 라이브러리 필요
- `MultipartResolver` Bean 설정 필요

```java
@PostMapping("/user/insert")
public String insert(UserVO vo,
        @RequestParam MultipartFile profile) throws Exception {
    int r = userService.insert(vo, profile);
    return "redirect:insert";
}
```

#### 2. RedirectAttributes
- 리다이렉트 시 일회성 데이터 전달
- `addFlashAttribute()`: Flash Scope에 저장 (일회성)
- `addAttribute()`: URL 파라미터로 전달

```java
@PostMapping("/user/insert")
public String insert(UserVO vo, RedirectAttributes ra) {
    if (r > 0) {
        ra.addFlashAttribute("msg", "회원가입되었습니다.");
    } else {
        ra.addFlashAttribute("msg", "회원가입오류.");
    }
    return "redirect:insert";
}
```

#### 3. @RequiredArgsConstructor (Lombok)
- 모든 final 필드를 파라미터로 받는 생성자 자동 생성
- 생성자 주입 방식으로 의존성 주입

```java
@Controller
@RequiredArgsConstructor
public class UserController {
    private final UserService userService;
}
```

**📖 토비 스프링 3 참조**:
- 4장 "4.3 뷰" (p.380~400)
- Redirect와 Flash Scope는 Spring 3.1 이후 기능

**학습 포인트**:
- MultipartFile 처리 방법
- Flash Scope의 활용
- 생성자 주입의 장점 (불변성, 테스트 용이성)

---

### Chapter 10: 로그인 및 Interceptor
**학습 목표**: 세션 기반 로그인 처리 및 인터셉터를 통한 권한 검증

#### 주요 내용

#### 1. 로그인 처리
- **HttpSession** 활용
- 로그인 성공 시 세션에 사용자 정보 저장

```java
@PostMapping("/user/login")
public String login(UserVO vo, HttpSession sess) {
    UserVO userVo = userService.login(vo);
    if (userVo == null) {
        // 로그인 실패
        return "common/return";
    } else {
        sess.setAttribute("loginSess", userVo);
        return "redirect:/user";
    }
}
```

#### 2. 로그아웃
- `sess.invalidate()`: 세션 전체 초기화
- `sess.removeAttribute("loginSess")`: 특정 세션만 삭제

#### 3. Interceptor
- **HandlerInterceptor** 인터페이스 구현
- `preHandle()`: 컨트롤러 실행 전 처리
- `postHandle()`: 컨트롤러 실행 후 처리
- `afterCompletion()`: 뷰 렌더링 후 처리

```java
public class LoginInterceptor implements HandlerInterceptor {
    @Override
    public boolean preHandle(HttpServletRequest request,
                             HttpServletResponse response,
                             Object handler) throws Exception {
        HttpSession sess = request.getSession();
        UserVO vo = (UserVO)sess.getAttribute("loginSess");
        if (vo == null) {
            // 로그인 안 됨 - 리다이렉트
            response.setContentType("text/html;charset=utf-8");
            PrintWriter out = response.getWriter();
            out.print("<script>alert('로그인후 이용가능합니다.'); location.href='/test/user';</script>");
            return false; // 컨트롤러 진입 차단
        }
        return true; // 컨트롤러 진입 허용
    }
}
```

#### 4. MvcConfig에서 Interceptor 등록
```java
@Override
public void addInterceptors(InterceptorRegistry registry) {
    registry.addInterceptor(new LoginInterceptor())
            .addPathPatterns("/user/mypage"); // 특정 경로에만 적용
}
```

**📖 토비 스프링 3 참조**:
- 4장 "4.2.5 핸들러 인터셉터" (p.360~370)
- 6장 "6.6 트랜잭션 속성" (p.490~510)

**학습 포인트**:
- Interceptor와 Filter의 차이
- preHandle의 반환값 의미 (true/false)
- AOP와 Interceptor의 차이

---

### Chapter 11: REST API 개발
**학습 목표**: JSON 기반 REST API 개발 방법 학습

#### 주요 내용

#### 1. @RestController
- 모든 메서드가 JSON 응답
- `@Controller` + `@ResponseBody`의 조합

```java
@RestController
public class ApiController {
    @GetMapping("/api/user")
    public UserVO user() {
        UserVO vo = new UserVO();
        vo.setId("hong");
        return vo; // 자동으로 JSON 변환
    }
}
```

#### 2. @ResponseBody
- 특정 메서드만 JSON 응답

```java
@Controller
public class UserController {
    @GetMapping("/user/login2")
    @ResponseBody
    public UserVO login2() {
        return new UserVO();
    }
}
```

#### 3. @RequestBody
- 요청 본문의 JSON을 자바 객체로 변환
- Content-Type: application/json

```java
@PostMapping("/api/userLogin2")
public UserVO userLogin2(@RequestBody UserVO vo) {
    return mapper.login(vo);
}
```

#### 4. ResponseEntity
- HTTP 응답 코드 제어 가능
- 헤더, 상태 코드, 본문 모두 제어

```java
@GetMapping("/api/index3")
public ResponseEntity<UserVO> index3() {
    UserVO vo = new UserVO();
    vo.setId("hong");
    return ResponseEntity.status(HttpStatus.NOT_FOUND).body(vo);
}
```

#### 5. CORS (Cross-Origin Resource Sharing)
- 출처가 다른 도메인 간의 자원 공유를 허용하는 메커니즘
- `@CrossOrigin` 어노테이션 또는 `WebMvcConfigurer` 설정

```java
@CrossOrigin(origins = "http://localhost:3000")
@RestController
public class ApiController {
    // ...
}
```

**📖 토비 스프링 3 참조**:
- 4장 "4.3.3 메시지 컨버터" (p.390~400)
- REST API는 토비 스프링 3 이후의 트렌드로, Spring 공식 문서 참조 권장

**학습 포인트**:
- REST API의 설계 원칙
- JSON 변환 메커니즘 (Jackson)
- ResponseEntity의 활용

---

## 패키지 구조 설계

프로젝트에서는 세 가지 패키지 구조 방식을 고려할 수 있습니다:

### 1. 계층 구조 (Layer-based)
```
kr.co.test
  ├── controller
  │   ├── MemberController
  │   └── NoticeController
  ├── service
  │   ├── MemberService
  │   └── NoticeService
  └── dao
      ├── MemberDao
      └── NoticeDao
```
- 장점: 역할별로 명확히 구분
- 단점: 도메인별 응집도 낮음

### 2. 도메인 구조 (Domain-based)
```
kr.co.test
  ├── member
  │   ├── MemberController
  │   ├── MemberService
  │   └── MemberDao
  └── notice
      ├── NoticeController
      ├── NoticeService
      └── NoticeDao
```
- 장점: 도메인별 응집도 높음
- 단점: 공통 기능 관리 어려움

### 3. 혼합 구조
```
kr.co.test
  ├── member
  │   └── MemberController
  ├── notice
  │   └── NoticeController
  ├── service
  │   ├── MemberService
  │   └── NoticeService
  └── dao
      ├── MemberDao
      └── NoticeDao
```

**📖 토비 스프링 3 참조**:
- 7장 "7.6 스프링 3.1의 DI" (p.550~580) - 모듈화와 패키지 구조

**협업 시 권장**: 팀 컨벤션에 따라 결정하되, 일관성 유지가 중요

---

## 추가 개념 정리

### MyBatis 핵심 정리
- **Namespace**: Mapper 인터페이스의 전체 경로 (패키지명.인터페이스명)
- **동적 SQL**: `<if>`, `<where>`, `<foreach>` 등으로 조건부 쿼리 생성
- **캐싱**: 1차 캐시(SqlSession 레벨), 2차 캐시(Mapper 레벨)
- **페이징**: `LIMIT`, `OFFSET` 또는 RowBounds 활용

### 목록 페이지 구현 (페이징 처리)
1. 총 개수 조회 (검색 조건 포함)
2. 총 페이지 수 계산: `총 개수 / 페이지당 개수`
3. 해당 페이지 목록 조회 (검색 조건 + LIMIT)

```sql
-- 총 개수
SELECT COUNT(*) FROM student WHERE ...

-- 해당 페이지 목록
SELECT * FROM student WHERE ... LIMIT #{offset}, #{limit}
```

---

## 부족한 점 및 개선 사항

### 1. 트랜잭션 관리
- **부족한 점**: 프로젝트에서 `@Transactional` 사용 예제 부재
- **개선 방향**: Service 계층에서 트랜잭션 처리 예제 추가 필요
- **📖 토비 스프링 3 참조**: 6장 "6.6 트랜잭션 속성" (p.490~510), 6장 "6.7 애노테이션 트랜잭션 속성과 포인트컷" (p.510~520)

### 2. 예외 처리
- **부족한 점**: 통일된 예외 처리 전략 부재
- **개선 방향**:
  - `@ControllerAdvice`를 통한 전역 예외 처리
  - 커스텀 Exception 클래스 정의
  - REST API에서 일관된 에러 응답 구조
- **📖 토비 스프링 3 참조**: 4장 "4.2.7 @ExceptionHandler" (p.370~380)

### 3. 유효성 검증 (Validation)
- **부족한 점**: 입력값 검증 로직 부재
- **개선 방향**:
  - `@Valid`, `@NotNull`, `@Size` 등 Bean Validation 활용
  - BindingResult를 통한 에러 처리
```java
@PostMapping("/user/insert")
public String insert(@Valid UserVO vo, BindingResult result) {
    if (result.hasErrors()) {
        return "user/insert";
    }
    // ...
}
```
- **📖 토비 스프링 3 참조**: 4장 "4.2.4 모델 바인딩과 검증" (p.350~360)

### 4. 테스트 코드
- **부족한 점**: 단위 테스트 및 통합 테스트 부재
- **개선 방향**:
  - JUnit을 통한 단위 테스트
  - MockMvc를 통한 Controller 테스트
  - `@SpringBootTest`, `@DataJpaTest` 활용
- **📖 토비 스프링 3 참조**: 2장 "테스트" (p.151~230) - 전체 챕터 필독

### 5. 보안 (Spring Security)
- **부족한 점**: 인증/인가가 Session과 Interceptor로만 처리
- **개선 방향**:
  - Spring Security 도입
  - Password Encoder (BCrypt 등)
  - CSRF 방어
  - Remember-Me 기능
- **📖 토비 스프링 3 참조**: Spring Security는 별도 학습 필요 (토비 스프링 3에는 간략히 소개)

### 6. 로깅 전략
- **부족한 점**: System.out.println 사용, 체계적인 로깅 부재
- **개선 방향**:
  - SLF4J + Logback/Log4j2 활용
  - 로그 레벨 구분 (DEBUG, INFO, WARN, ERROR)
  - 로그 파일 관리 및 로테이션
```java
private static final Logger log = LoggerFactory.getLogger(UserController.class);
log.info("사용자 등록: {}", vo.getId());
```

### 7. DTO와 Entity 분리
- **부족한 점**: VO 객체가 모든 계층에서 사용됨
- **개선 방향**:
  - Controller/Service: DTO 사용
  - DAO/DB: Entity 사용
  - Mapper 클래스로 변환
- **📖 토비 스프링 3 참조**: 3장 "3.4 컨텍스트와 DI" (p.240~250) - 관심사의 분리

### 8. AOP 활용 확장
- **부족한 점**: 단순 로깅 예제만 존재
- **개선 방향**:
  - 실행 시간 측정
  - 파라미터 로깅
  - 권한 체크
  - 트랜잭션 로깅
- **📖 토비 스프링 3 참조**: 6장 "6.5 스프링 AOP" (p.460~490)

### 9. RESTful API 설계 원칙
- **부족한 점**: REST API 명명 규칙 불일치
- **개선 방향**:
  - HTTP Method 활용 (GET, POST, PUT, DELETE)
  - 적절한 HTTP 상태 코드 반환
  - HATEOAS 적용 고려
  - API 버저닝 전략

### 10. 설정 외부화
- **부족한 점**: DB 정보 등이 설정 파일에 하드코딩
- **개선 방향**:
  - Environment 변수 활용
  - Profile별 설정 분리 (dev, prod)
  - application.properties 활용 (Spring Boot의 경우)

---

## 추가 학습 권장 항목

### 1. Spring Boot로의 전환
- Spring Legacy에서 Spring Boot로 마이그레이션
- 자동 설정(Auto Configuration)의 이해
- Starter 의존성 활용

### 2. JPA/Hibernate
- MyBatis 대신 JPA를 통한 ORM 학습
- Entity 관계 매핑
- JPQL, QueryDSL

### 3. REST API 고도화
- Swagger/OpenAPI를 통한 API 문서화
- API 버저닝
- GraphQL 도입 검토

### 4. 비동기 처리
- `@Async` 어노테이션
- CompletableFuture
- WebFlux (Reactive Programming)

### 5. 캐싱 전략
- Spring Cache Abstraction
- Redis 연동
- Ehcache, Caffeine

### 6. 메시징
- Spring AMQP (RabbitMQ)
- Kafka
- 비동기 이벤트 처리

---

## 학습 순서 가이드

### 단계 1: Spring 기초 (Chapter 01~04)
1. IoC/DI 개념 확립
2. Bean 생성 및 주입 방식 이해
3. 어노테이션 기반 설정

**📖 토비 스프링 3**: 1장 전체 (p.51~200)

### 단계 2: Spring MVC (Chapter 05)
1. HTTP 요청/응답 처리
2. 파라미터 바인딩
3. View 처리

**📖 토비 스프링 3**: 4장 전체 (p.285~400)

### 단계 3: AOP (Chapter 06)
1. 횡단 관심사의 이해
2. Proxy 패턴
3. Advice, Pointcut

**📖 토비 스프링 3**: 6장 전체 (p.401~520)

### 단계 4: 데이터 액세스 (Chapter 07~08)
1. MyBatis 연동
2. Mapper 인터페이스
3. 동적 SQL

**📖 토비 스프링 3**: 2장, 3장 (p.151~280) - JDBC 기초

### 단계 5: 실전 기능 (Chapter 09~11)
1. 파일 업로드
2. 인터셉터
3. REST API

**📖 토비 스프링 3**: 4장, 7장 추가 읽기

---

## 참고 자료

### 필수 도서
- **토비의 스프링 3.1 Vol.1**: Spring 핵심 원리 (IoC/DI, AOP, 트랜잭션)
- **토비의 스프링 3.1 Vol.2**: Spring 애플리케이션 개발 (MVC, 데이터 액세스)

### 추천 학습 자료
- **Spring 공식 문서**: https://docs.spring.io/spring-framework/docs/5.2.x/spring-framework-reference/
- **MyBatis 공식 문서**: https://mybatis.org/mybatis-3/ko/index.html
- **Baeldung Spring Tutorials**: https://www.baeldung.com/spring-tutorial

---

## 프로젝트 실행 방법

### 1. 사전 준비
- JDK 11 설치
- Maven 설치
- MariaDB 설치 및 실행
- IDE (Eclipse, IntelliJ IDEA 등)

### 2. 데이터베이스 설정
```sql
CREATE DATABASE test_db;
USE test_db;
-- 테이블 생성 스크립트 실행
```

### 3. 프로젝트 빌드
```bash
mvn clean install
```

### 4. 서버 실행
- WAS (Tomcat 등)에 WAR 파일 배포
- 또는 IDE에서 직접 실행

---

## 마무리

이 프로젝트는 Spring Legacy의 핵심 개념을 단계별로 학습하기 위한 자료입니다. 각 Chapter를 순차적으로 학습하며, 토비의 스프링 3을 참조하여 이론적 배경을 탄탄히 하는 것을 권장합니다.

**학습 팁**:
1. 각 Chapter의 코드를 직접 타이핑하며 실행해보기
2. 토비 스프링 3의 해당 챕터를 읽고 개념 정리
3. 예제 코드를 변형하며 동작 원리 이해
4. 부족한 점을 개선하는 미니 프로젝트 진행

**다음 단계**:
- Spring Boot로 전환하여 현대적인 Spring 개발 방식 학습
- JPA/Hibernate로 데이터 액세스 계층 개선
- Spring Security로 보안 강화
- 테스트 코드 작성 습관화
