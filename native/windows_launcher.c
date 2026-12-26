#include <windows.h>
#include <shellapi.h>
#include <stddef.h>
#include "standalone_html.h"

static void show_error(const wchar_t *message) {
  MessageBoxW(NULL, message, L"Revolution Idle — фан-клон", MB_OK | MB_ICONERROR);
}

static int write_all(HANDLE file, const unsigned char *data, size_t length) {
  size_t offset = 0;
  while (offset < length) {
    DWORD written = 0;
    DWORD remaining = (DWORD)(length - offset);
    if (!WriteFile(file, data + offset, remaining, &written, NULL) || written == 0) return 0;
    offset += written;
  }
  return 1;
}

int WINAPI WinMain(HINSTANCE instance, HINSTANCE previous, LPSTR command, int show) {
  (void)instance; (void)previous; (void)command; (void)show;
  wchar_t temp[MAX_PATH];
  DWORD length = GetTempPathW(MAX_PATH, temp);
  if (length == 0 || length > MAX_PATH) {
    show_error(L"Не удалось определить временную папку Windows.");
    return 1;
  }

  wchar_t folder[MAX_PATH];
  wsprintfW(folder, L"%sRevolutionIdleFanClone", temp);
  if (!CreateDirectoryW(folder, NULL) && GetLastError() != ERROR_ALREADY_EXISTS) {
    show_error(L"Не удалось создать папку для встроенной версии игры.");
    return 1;
  }

  wchar_t filename[MAX_PATH];
  wsprintfW(filename, L"%sindex.html", folder);
  HANDLE file = CreateFileW(filename, GENERIC_WRITE, 0, NULL, CREATE_ALWAYS,
                            FILE_ATTRIBUTE_NORMAL, NULL);
  if (file == INVALID_HANDLE_VALUE) {
    show_error(L"Не удалось записать встроенную HTML-версию игры.");
    return 1;
  }
  int ok = write_all(file, STANDALONE_HTML, sizeof(STANDALONE_HTML));
  CloseHandle(file);
  if (!ok) {
    show_error(L"Не удалось завершить запись HTML-файла.");
    return 1;
  }

  HINSTANCE result = ShellExecuteW(NULL, L"open", filename, NULL, NULL, SW_SHOWNORMAL);
  if ((INT_PTR)result <= 32) {
    show_error(L"Windows не смогла открыть браузер. Установите браузер по умолчанию и повторите попытку.");
    return 1;
  }
  return 0;
}
