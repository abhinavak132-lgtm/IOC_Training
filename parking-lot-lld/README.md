# Parking Lot Low-Level Design

A single-level parking lot with car and motorcycle spots. The lot assigns the first available spot for the vehicle's type, issues a numbered ticket, and frees the spot when the ticket is used to leave. The Java 17 source uses in-memory storage, and ticket numbering starts at 1 for each lot instance.

## Class design

| Type | Responsibility |
| --- | --- |
| `ParkingLot` | Owns the ordered spot list, allocates spots, tracks active tickets, and reports availability. |
| `ParkingSpot` | Holds a unique spot ID within the lot and the vehicle type it accepts. |
| `Vehicle` | Holds the license plate and vehicle type. Plates are trimmed and converted to uppercase. |
| `ParkingTicket` | Records the ticket ID, vehicle, assigned spot, and entry time. |
| `VehicleType` | Defines `CAR` and `MOTORCYCLE`. |

```mermaid
classDiagram
    ParkingLot "1" o-- "0..*" ParkingSpot : has
    ParkingLot "1" o-- "0..*" ParkingTicket : tracks active
    ParkingTicket --> Vehicle : admits
    ParkingTicket --> ParkingSpot : reserves
    Vehicle --> VehicleType
    ParkingSpot --> VehicleType
```

## Operations

| Method | Result |
| --- | --- |
| `park(vehicle)` | Issues a ticket for the first free spot of the same type in the configured order. Returns an empty `Optional` if all matching spots are occupied and rejects an already parked plate with `IllegalStateException`. |
| `leave(ticketId)` | Removes and returns the active ticket, freeing its spot. Returns an empty `Optional` for an unknown or already closed ticket. |
| `availableSpots(type)` | Counts free spots for the specified vehicle type. |

Active tickets are the source of truth for occupancy. `ParkingLot` synchronizes all three operations so two arrivals cannot claim the same spot or park the same plate. Entry and availability scan the spot list and active tickets. Exit uses a map lookup by ticket ID.

## Example

```java
import java.util.List;
import parkinglot.*;

ParkingLot lot = new ParkingLot(List.of(
        new ParkingSpot(1, VehicleType.CAR),
        new ParkingSpot(2, VehicleType.MOTORCYCLE)
));

Vehicle car = new Vehicle("KA01AB1234", VehicleType.CAR);
ParkingTicket ticket = lot.park(car).orElseThrow();
lot.leave(ticket.id());
```
