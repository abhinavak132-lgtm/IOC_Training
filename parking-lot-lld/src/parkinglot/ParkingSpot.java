package parkinglot;

import java.util.Objects;

public record ParkingSpot(int id, VehicleType type) {
    public ParkingSpot {
        if (id <= 0) {
            throw new IllegalArgumentException("Spot ID must be positive.");
        }
        Objects.requireNonNull(type, "type");
    }
}
