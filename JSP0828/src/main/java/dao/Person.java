package dao; // 여기 부분이 useBean03.jsp에서 사용되는 경로 예) <jsp:useBean id="person" class=dao.Person" scope="request" />

// 자바빈즈 만들기
// 1. 멤버변수
//	- private
// 2. 생성자(매개변수 없는 생성자 - 기본생성자)
// 3. getter/setter()메소드

public class Person {
	private int id=123456;
	private String name="홍길순";
	
	public Person() {
		
	}
	
	public int getId() {
		return id;
	}

	public String getName() {
		return name;
	}

	public void setName(String name) {
		this.name = name;
	}

	public void setId(int id) {
		this.id = id;
	}
}
