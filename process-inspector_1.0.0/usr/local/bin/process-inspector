#!/usr/bin/env python3
import os
import sys

def main():
    print("=== Инспектор процессов ===")
    print(f"PID | Имя процесса")
    print("-" * 40)
    
    try:
        for pid in os.listdir('/proc'):
            if pid.isdigit():
                try:
                    with open(f'/proc/{pid}/comm', 'r') as f:
                        name = f.read().strip()
                    print(f"{pid:6} | {name}")
                except:
                    pass
    except PermissionError:
        print("Ошибка: Нет прав доступа к некоторым процессам")
    except Exception as e:
        print(f"Ошибка: {e}")

if __name__ == "__main__":
    main()
