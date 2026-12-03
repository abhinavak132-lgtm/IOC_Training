package parkinglot;

import java.time.Instant;

public record ParkingTicket(long id, Vehicle vehicle, ParkingSpot spot, Instant enteredAt) {
}
