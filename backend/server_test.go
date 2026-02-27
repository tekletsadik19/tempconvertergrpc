package main
 
import (
  "context"
  "math"
  "testing"
 
  pb "tempconv/backend/gen"
)
 
func TestCelsiusToFahrenheit(t *testing.T) {
  s := &server{}
  tests := []struct{ c, f float64 }{
    {0, 32}, {100, 212}, {-40, -40}, {37, 98.6},
  }
  for _, tt := range tests {
    resp, err := s.CelsiusToFahrenheit(context.Background(), &pb.TempRequest{Value: tt.c})
    if err != nil {
      t.Fatalf("error: %v", err)
    }
    if math.Abs(resp.Output - tt.f) > 0.01 {
      t.Errorf("C2F(%v) = %v, want %v", tt.c, resp.Output, tt.f)
    }
  }
}
 
func TestFahrenheitToCelsius(t *testing.T) {
  s := &server{}
  tests := []struct{ f, c float64 }{
    {32, 0}, {212, 100}, {-40, -40}, {98.6, 37},
  }
  for _, tt := range tests {
    resp, err := s.FahrenheitToCelsius(context.Background(), &pb.TempRequest{Value: tt.f})
    if err != nil {
      t.Fatalf("error: %v", err)
    }
    if math.Abs(resp.Output - tt.c) > 0.01 {
      t.Errorf("F2C(%v) = %v, want %v", tt.f, resp.Output, tt.c)
    }
  }
}
