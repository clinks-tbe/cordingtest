package main

import (
	"testing"
)

func TestCalculateServerCost(t *testing.T) {
	testCases := []struct {
		name       string
		cpuCores   int
		memoryGB   int
		diskType   string
		expected   float64
	}{
		{"1 core, 1GB memory, SSD disk", 1, 1, "SSD", 7665},
		{"2 cores, 4GB memory, SSD disk", 2, 4, "SSD", 11760},
		{"4 cores, 8GB memory, HDD disk", 4, 8, "HDD", 15120},
		{"8 cores, 16GB memory, HDD disk", 8, 16, "HDD", 28140},
		{"0 cores, 0 memory, SSD disk", 0, 0, "SSD", 5250},
		{"1 core, 1GB memory, invalid disk", 1, 1, "invalid", 2415},
		{"0 cores, 0 memory, empty disk", 0, 0, "", 0},
	}

	for _, tc := range testCases {
		t.Run(tc.name, func(t *testing.T) {
			actual := CalculateServerCost(tc.cpuCores, tc.memoryGB, tc.diskType)
			if actual != tc.expected {
				t.Errorf("expected %f, but got %f", tc.expected, actual)
			}
		})
	}
}
