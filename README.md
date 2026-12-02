# 냉장고 레시피

가지고 있는 재료를 입력하면, 가장 적게 더 사서 만들 수 있는 요리부터 보여주는 웹사이트입니다.

- 순수 HTML/CSS/JS (빌드 과정 없음)
- 레시피 데이터: 식품의약품안전처 「조리식품의 레시피 DB」(공공데이터). 재료 정리는 자동 처리 결과라 일부 부정확할 수 있습니다.

## 내 컴퓨터에서 실행하기
1. 이 저장소를 받습니다 (`git clone https://github.com/snowinsummer1/fridge-recipe.git` 또는 GitHub의 Code → Download ZIP 후 **반드시 압축을 푼 다음**, 풀린 폴더 안에서 실행. ZIP 안에서 바로 실행하면 안 됩니다).
2. [Python](https://www.python.org/downloads/)이 없으면 설치합니다 (Windows는 설치할 때 "Add python.exe to PATH" 체크).
3. 실행 파일을 엽니다. 서버가 켜지고 브라우저에 사이트가 자동으로 뜹니다.
   - **Windows:** `run.bat` 더블클릭
   - **macOS:** `run.command` 더블클릭 (안 열리면 터미널에서 `chmod +x run.command` 후 다시)
   - **직접:** 이 폴더에서 `python serve.py` 실행 후 http://localhost:8000 접속
4. 끝낼 때는 검은 창(터미널)을 닫습니다.

`index.html`을 그냥 더블클릭하면 레시피 데이터를 못 읽어서 화면이 비어 보입니다. 꼭 위 방법으로 서버를 거쳐 여세요. 사진 인식은 주소가 `localhost:8000`일 때만 동작합니다.

## 검색 방식
- **입력한 재료 모두 포함**(기본): 입력한 재료가 전부 들어간 요리만 보여줍니다.
- **하나라도 포함(기존)**: 입력한 재료를 하나라도 쓰는 요리를 보여줍니다.
- 두 방식 모두 추가로 필요한 재료가 적은 순서로 정렬합니다.

## 냉장고 사진 인식 (선택)
- 사진을 올리면 Gemini가 재료를 찾아 입력창에 넣어 줍니다.
- Gemini API 키는 사이트 코드에 없습니다. 사이트(`app.js`의 `VISION_URL`)는 사진만 **Cloudflare Worker**로 보내고, Worker가 서버에 보관한 키(`GEMINI_API_KEY`, Secret)로 Gemini를 대신 호출합니다.
- Worker 코드는 이 저장소의 `worker/fridge-vision.js` 에 있으며, Cloudflare 대시보드의 Worker 코드에 붙여 넣어 배포합니다. 모델은 Worker의 `MODEL` 변수로 바꿉니다.
- Worker는 `ALLOWED`에 적은 주소(GitHub Pages, localhost:8000)에서 온 요청만 받습니다. 키를 코드·README·커밋에 **절대 적지 마세요.**
- 남용 방지: 사람(IP)당 1분 5회·하루 30회, 사이트 전체 하루 300회로 제한합니다(한국 시간 0시 초기화). 하루 횟수는 KV 저장소(바인딩 이름 `LIMITS`)에 세고, IP는 해시로만 저장합니다. 한도는 Worker 변수 `PER_MIN`, `PER_IP_DAY`, `GLOBAL_DAY`로 코드 수정 없이 바꿀 수 있습니다.
