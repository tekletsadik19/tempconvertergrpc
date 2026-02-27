import grpc from "k6/net/grpc";
import { check, sleep } from "k6";

const client = new grpc.Client();
// Load the .proto so k6 knows the schema
client.load(["../proto"], "temperature.proto");

export const options = {
  vus: 100, // 100 virtual users
  duration: "30s", // for 30 seconds
};

export default () => {
  client.connect(`${__ENV.BACKEND_HOST}:50051`, { plaintext: true });

  // C2F test
  const c2fRes = client.invoke(
    "temperature.TemperatureService/CelsiusToFahrenheit",
    { value: Math.random() * 200 - 100 },
  );
  check(c2fRes, {
    "C2F status OK": (r) => r && r.status === grpc.StatusOK,
    "C2F has output": (r) => r && r.message.output !== undefined,
  });

  // F2C test
  const f2cRes = client.invoke(
    "temperature.TemperatureService/FahrenheitToCelsius",
    { value: Math.random() * 400 - 100 },
  );
  check(f2cRes, {
    "F2C status OK": (r) => r && r.status === grpc.StatusOK,
    "F2C has output": (r) => r && r.message.output !== undefined,
  });

  client.close();
  sleep(0.1);
};
