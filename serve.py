"""로컬 실행용 서버. python -m http.server 와 같지만 브라우저가 옛 파일을 캐시해 두지 않게 한다.
(예전 버전의 화면이 계속 뜨는 문제를 막기 위함. 사진 인식이 localhost:8000 에서만 되므로 포트는 8000 고정)"""
import functools
import http.server
import os

PORT = 8000
HERE = os.path.dirname(os.path.abspath(__file__))


class NoCacheHandler(http.server.SimpleHTTPRequestHandler):
    def end_headers(self):
        self.send_header("Cache-Control", "no-store")
        super().end_headers()


if __name__ == "__main__":
    handler = functools.partial(NoCacheHandler, directory=HERE)
    with http.server.ThreadingHTTPServer(("", PORT), handler) as httpd:
        print(f"http://localhost:{PORT}  (Ctrl+C 로 종료)")
        httpd.serve_forever()
