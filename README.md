# GraceJ's Class Manager 온라인 설치

## 1. Supabase 만들기
1. https://supabase.com/dashboard 접속
2. New project 선택
3. 프로젝트 이름 예: gracej-class-manager
4. 데이터베이스 비밀번호 설정 후 프로젝트 생성

## 2. 데이터베이스 설정
1. Supabase 왼쪽 메뉴에서 SQL Editor
2. New query
3. `supabase_setup.sql` 전체 내용을 붙여넣기
4. Run 실행

## 3. 로그인 설정
1. Authentication → Providers → Email
2. Email provider 활성화
3. 혼자 사용할 경우 Confirm email을 꺼도 됩니다.
   켜두면 가입 확인 메일 후 로그인해야 합니다.

## 4. config.js 입력
1. Project Settings → API
2. Project URL 복사
3. anon public key 복사
4. `config.js`의 URL과 key를 교체

## 5. GitHub에 업로드
저장소 첫 화면에서 Add file → Upload files를 누르고 아래 파일을 올립니다.
- index.html
- config.js
- supabase_setup.sql
- README.md

## 6. GitHub Pages 켜기
1. 저장소 Settings
2. 왼쪽 Pages
3. Build and deployment → Source: Deploy from a branch
4. Branch: main / (root)
5. Save
6. 잠시 후 표시되는 인터넷 주소로 접속

## 7. 기존 학생 데이터 넣기
학생 개인정보 파일은 GitHub에 절대 올리지 마세요.
온라인 프로그램 로그인 후 데이터 관리 → 백업파일 불러오기에서
`GraceJ_Class_Initial_Data_PRIVATE.json`을 불러오면 됩니다.

## 보안
- GitHub에는 프로그램 코드만 올라갑니다.
- 학생 명단과 연락처는 로그인한 사용자 본인의 Supabase 데이터로만 저장됩니다.
- 초기 데이터 JSON은 개인 컴퓨터에만 보관하세요.
