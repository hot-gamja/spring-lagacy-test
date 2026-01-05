# spring legacy
spring legacy는 Spring Framework의 이전 버전을 의미합니다. Spring Framework는 자바 플랫폼을 위한 오픈 소스 애플리케이션 프레임워크로, 엔터프라이즈급 애플리케이션 개발을 용이하게 합니다. Spring legacy는 주로 Spring 3.x 및 4.x 버전을 포함하며, 이후 버전인 Spring 5.x 및 Spring Boot로의 전환 이전의 기능과 구조를 나타냅니다.

- 개발환경

- 포워딩
    /WEB-INF/views/home.jsp

    /

## framework
- 일정한 구조와 규칙을 제공하여 개발자가 일관된 방식으로 애플리케이션을 개발할 수 있도록 돕습니다.
- 의존성 주입(DI)과 제어의 역전(IoC)을 통해 객체 간의 결합도를 낮추고, 테스트 용이성을 향상시킵니다.
- 다양한 모듈(예: Spring MVC, Spring Data, Spring Security 등)을 통해 웹 애플리케이션, 데이터 액세스, 보안 등 다양한 기능을 제공합니다.

## spring framework
- 기존 frameworks에 비해 경량화되고 유연한 구조를 가지고 있어, 개발자가 필요에 따라 모듈을 선택하여 사용할 수 있습니다.
- lightweight 컨테이너로서, 애플리케이션의 객체 생명주기를 관리하고, 의존성 주입을 통해 객체 간의 관계를 설정합니다.
- bean
    - 객체를 정의하고 관리하는 단위로, Spring 컨테이너에 의해 생성되고 관리됩니다.
- spring 특징
    - EJB와 같은 무거운 컴포넌트 대신 POJO(Plain Old Java Object)를 사용하여 개발의 복잡성을 줄입니다.
    - Ioc
        -> 객체의 생성과 관리를 개발자가 아닌 Spring 컨테이너가 담당하여, 코드의 결합도를 낮추고 유연성을 높입니다.
        -> 서블릿이나 빈 등을 개발자가 직접 생성하지 않고, 컨테이너가 대신 생성하고 주입합니다.
    - DI (Dependency Injection)
        -> 객체 간의 의존성을 외부에서 주입하여 결합도를 낮추고, 테스트와 유지보수를 용이하게 합니다.
        -> 주사 같이
        -> 클래스 객체를 개발자가 코드에서 생성하지 않고, 외부에서 주입받아 사용합니다.
    - AOP(Aspect Oriented Programming)
        -> 횡단 관심사를 모듈화하여 코드의 재사용성과 유지보수성을 향상시킵니다.
        -> 핵심 기능 외 부수 기능들을 분리 구현함으로써 모듈성 증가
    - 영속성과 관련도니 다양한 서비스 지원
    - 수많은 라이브러리와 연동가능

## ch01 : bean(object) setting creation and usage
### configuration
- xml configuration
- java configuration


#### web.xml과

## ch02 : injection Bean 

### 그림
    bean
    |
service   <---bean--- dao <---bean--- db
dependency injection

###
후에 SpringMVC에서 controller가 service를 주입받는 형태로 확장됨
Controller - Service - DAO - DB
View

package 구조?
자기 마음 그러나 협업할때 유일한 방법
kr.co.test
회원, 공지사항
// 계층구조
.Controller
    MemberController
    NoticeController
.Service
    MemberService
    NoticeService
.Dao
    MemberDao
    NoticeDao
--------------
// 도메인구조
.member
    MemberController
    MemberService
    MemberDao
.notice
    NoticeController
    NoticeService
    NoticeDao
--------------
// 혼합구조
.member
    MemberController
.notice
    NoticeController
.service
    MemberService
    NoticeService
.dao
    MemberDao
    NoticeDao


-------------
## mybatis
- SQL 매핑 프레임워크로, 자바 객체와 SQL 문장을 매핑하여 데이터베이스와의 상호작용을 간소화
- SQL 문장을 XML 파일이나 애노테이션으로 정의하고, 자바 객체와 매핑하여 데이터베이스 작업을 수행
- Spring과 통합하여 DAO 계층에서 MyBatis를 사용하여 데이터베이스 작업을 수행
- SqlSessionFactoryBean을 통해 MyBatis SqlSessionFactory를 생성
- SqlSessionTemplate을 통해 MyBatis SqlSession을 관리하고, DAO에서 이를 사용하여 데이터베이스 작업 수행
- 트랜잭션 관리, 예외 처리 등 Spring의 기능과 연동하여 일관된 데이터 액세스 계층 구현 가능
- Mapper 인터페이스와 XML 매퍼 파일을 통해 SQL 문장과 자바 메서드를 매핑
- 동적 SQL 지원, 캐싱, 페이징 등 다양한 기능 제공
- Spring Boot와의 통합을 통해 설정과 구성이 간소화되어 빠른 개발 가능

## ch03 : 자동주입
### @Autowired
- 동일한 타입(자동형변환 포함) 주입

## ch04 : bean 생성
- @Component(Controller, Service, Repository 가 있음)
    - @Component : 일반 컴포넌트
    - @Controller : MVC 패턴에서 컨트롤러 역할
    - @Service : 비즈니스 로직을 처리하는 서비스 역할
    - @Repository : 데이터 액세스 계층에서 사용되는 컴포넌트 역할
- @Configuration : 설정 클래스를 나타내며, 빈 정의와 설정을 포함
- @Bean : 메서드 수준에서 사용되며, 해당 메서드가 반환하는 객체를 빈으로 등록

## ch05 : 컨트롤러
- 요청받기
- 

url Mapping
- GetMapping : HTTP GET 요청 매핑
    ```java
    @GetMapping("/example")
    public String exampleGet() {
        return "exampleView";
    }
    ```
- PostMapping : HTTP POST 요청 매핑
    ```java
    @PostMapping("/example")
    public String examplePost() {
        return "exampleView";
    }
    ```
- RequestMapping : HTTP 요청 매핑 (GET, POST 등 모두 가능)



### 파라미터 받는 방법
1. HttpServletRequest
```java
@GetMapping("/param.do")
public String param(HttpServletRequest request) {
    String id = request.getParameter("id");
    System.out.println("ID: " + id);
    return "test";
}
```
2. @RequestParam
반드시 파리미터() 존재, 이름이 일치
```java
@GetMapping("/param2.do")
public String param2(@RequestParam(name="idx", required=false, defaultValue="0") String id) {
    System.out.println("ID: " + id);
    return "test";
}
```
3. @ModelAtribute(커맨드 객체)
파라미터명과 필드명이 일치하면 자동으로 저장(setter호출)
자동으로 request.setAttribute("memberVo", vo); 처리, w즉 jsp에서 ${memberVo.name} 으로 사용 가능
```java
@ModelAttribute("/regist.do")
//public String regist(@ModelAttribute MemberVo vo, HttpServletRequest req){
public String regist(MemberVo vo, HttpServletRequest req){
    System.out.println(vo);
    return "member/regist";
}
```
```jsp
${memberVo.name}
```
4. @PathVariable
경로변수?
/member/view/hong -> hong이 변수로 저장
```java
@GetMapping("/viww/{id}")
public String view(@PathVariable String id) {
    System.out.println("ID: " + id);
}
@GetMapping("/test2.do")
public void test22(){
    //void인 경우 경롤 그대로 해당 jsp를 forwarding
    // /member/test2.do -> /member/test2 리턴
}
@GetMapping("/test3.do")
public void test3(HttpServletResponse res) throws IOException {
    PrintWriter out = res.getWriter();
    out.getWriter().print("hello");
}
// 리다이렉트
// test4.do -> test3.do
@GetMapping("/test4.do")
public String test4() {

    return "redirect:/member/test3.do";
}
```
5. 값저장
HttpServletRequest
HttpSession
Model
궁금한점 : request담는거랑 model담는거랑 뭐가다름? -> request는 jsp에서 ${}로 바로 접근 가능, model은 model.addAttribute("key","value")로 담고 jsp에서 ${key}로 접근 가능 결론 동일
그래서 대부분 model씀
```java
@GetMapping("/test5.do")
public String test5()
public String test5(HttpServletRequest req, HttpSession sess, Model model){
   req.setAttribute("email", "hong@gmail.com");
   //session(같은브라우저)
   sess.setAttribute("id","hong");
       return "member/test5";
}
```
6. modelAndView
```java
@GetMapping("/test6.do")
public ModelAndView test6() {
    ModelAndView mav = new ModelAndView();
    mav.addObject("addr", "서울시 마포구");//값을 저장
    mav.setViewName("member/test6");// 포워딩할 경로 지정

    return mav;
}

## ch06 : AOP
- xml 방식
- java 방식
```java
public class Calculator {
	public int add(int a, int b) {
        int result = a + b;
        System.out.println("결과": result);
    }
    public int sub(int a, int b) {
        int result = a - b;
        System.out.println("결과": result);
    }
    public int mul(int a, int b) {
        int result = a * b;
        System.out.println("결과": result);
    }
    public int div(int a, int b) {
        int result = a / b;
        System.out.println("결과": result);
    }
}
```


## ch11
API
- json으로 응답하는 컨트롤러(모든 메서드)
    : @RestController
- json으로 응답하는 메서드
    : @ResponseBody


## 추가
dao에서 sql 실행 할때 namespace.id

메서드 :
selectList() : 여러개일때 (List)
selectOne() : 하나일때 ()
insert(),update(), delete()

.메서드명(namespace.id[파라미터])

파라미터 매핑
#{변수명} : PreparedStatement (?)
${변수명} : 


목록페이지(페이징처리)
- 총개수
- 총페이지수 : 총개수 /페이지당개수

총2개의 sql실행
1. 총개수 조회(검색조건)
2. 해당페이지 목록 조회(검색조건)
```xml
INSERT INTO studnt(xx,xx,xx,xx)
VALUES(#{name}, #{id}, #{email}, #{xx}..)

UPDATE student SET name=#{name}, email=#{email}, xx=xx
WHERE id=#{id}
...
```
## chapter08 : Maybatis(mapper interface 방식 / 3.0이상)
- DAO 대신 Mapper 인터페이스 사용

log4jdbc
- mybatis sql실행 로그 확인


aop
인터셉터

CORS 개념
: Cross-Origin Resource Sharing
- 출처가 다른 도메인 간의 자원 공유를 허용하는 메커니즘
- 웹 브라우저에서 보안상의 이유로 동일 출처 정책(Same-Origin Policy)을 적용
- CORS는 서버가 특정 출처에서 오는 요청을 허용하도록 설정할 수 있게 함
- HTTP 헤더를 통해 출처 간의 요청을 제어
- 서버는 Access-Control-Allow-Origin 헤더를 사용하여 허용된 출처를 지정
- CORS 설정을 통해 웹 애플리케이션이 외부 API와 통신하거나, 다른 도메인의 리소스를 사용할 수 있도록 허용
- CORS 설정은 서버 측에서 구성
- Spring에서는 @CrossOrigin 애노테이션이나 WebMvcConfigurer를 통해 CORS 설정 가능
