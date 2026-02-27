package main
 
import (
  "context"
  "log"
  "net"
 
  "google.golang.org/grpc"
  "google.golang.org/grpc/reflection"
 
  pb "tempconv/backend/gen"
)
 
// server implements the generated TemperatureServiceServer interface
type server struct {
  pb.UnimplementedTemperatureServiceServer
}
 
// CelsiusToFahrenheit converts °C → °F
func (s *server) CelsiusToFahrenheit(
  _ context.Context,
  req *pb.TempRequest,
) (*pb.TempResponse, error) {
  result := req.Value*9/5 + 32
  return &pb.TempResponse{Input: req.Value, Output: result}, nil
}
 
// FahrenheitToCelsius converts °F → °C
func (s *server) FahrenheitToCelsius(
  _ context.Context,
  req *pb.TempRequest,
) (*pb.TempResponse, error) {
  result := (req.Value - 32) * 5 / 9
  return &pb.TempResponse{Input: req.Value, Output: result}, nil
}
 
func main() {
  lis, err := net.Listen("tcp", "0.0.0.0:50051")
  if err != nil {
    log.Fatalf("failed to listen: %v", err)
  }
 
  s := grpc.NewServer()
  pb.RegisterTemperatureServiceServer(s, &server{})
  reflection.Register(s)   // enables grpcurl introspection
 
  log.Println("gRPC server listening on :50051")
  if err := s.Serve(lis); err != nil {
    log.Fatalf("failed to serve: %v", err)
  }
}
