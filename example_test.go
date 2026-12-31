package main

import "testing"

// Простая функция для тестирования
func Add(a, b int) int {
	return a + b
}

// Тест функции Add
func TestAdd(t *testing.T) {
	tests := []struct {
		name     string
		a, b     int
		expected int
	}{
		{"positive numbers", 2, 3, 5},
		{"negative numbers", -1, -1, -2},
		{"zero", 0, 0, 0},
	}

	for _, tt := range tests {
		t.Run(tt.name, func(t *testing.T) {
			result := Add(tt.a, tt.b)
			if result != tt.expected {
				t.Errorf("Add(%d, %d) = %d; want %d", tt.a, tt.b, result, tt.expected)
			}
		})
	}
}

// Еще один простой тест
func TestMultiply(t *testing.T) {
	result := 2 * 3
	expected := 6
	if result != expected {
		t.Errorf("2 * 3 = %d; want %d", result, expected)
	}
}
