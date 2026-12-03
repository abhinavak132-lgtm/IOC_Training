package parkinglot;

import java.util.Locale;
import java.util.Objects;

public record Vehicle(String plate, VehicleType type) {
    public Vehicle {
        plate = Objects.requireNonNull(plate, "plate").strip().toUpperCase(Locale.ROOT);
        if (plate.isEmpty()) {
            throw new IllegalArgumentException("License plate must not be blank.");
        }
        Objects.requireNonNull(type, "type");
    }
}
