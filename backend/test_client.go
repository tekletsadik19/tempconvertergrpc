package main

import (
	"context"
	"fmt"
	"log"
	"time"

	pb "tempconv/gen/temperature"
	"google.golang.org/grpc"
	"google.golang.org/grpc/credentials/insecure"
)

func main() {
	conn, err := grpc.Dial("localhost:50051", grpc.WithTransportCredentials(insecure.NewCredentials()))
	if err != nil {
		log.Fatalf("did not connect: %v", err)
	}
	defer conn.Close()
	c := pb.NewTemperatureServiceClient(conn)

	ctx, cancel := context.WithTimeout(context.Background(), time.Second)
	defer cancel()
	r, err := c.CelsiusToFahrenheit(ctx, &pb.TemperatureRequest{Temperature: 100})
	if err != nil {
		log.Fatalf("could not convert: %v", err)
	}
	fmt.Printf("100 C = %f F\n", r.GetTemperature())
}
