package parkinglot;

import java.time.Instant;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Objects;
import java.util.Optional;
import java.util.Set;

public final class ParkingLot {
    private final List<ParkingSpot> spots;
    private final Map<Long, ParkingTicket> activeTickets = new HashMap<>();
    private long nextTicketId = 1;

    public ParkingLot(List<ParkingSpot> spots) {
        this.spots = List.copyOf(spots);
        long distinctIds = this.spots.stream().map(ParkingSpot::id).distinct().count();
        if (distinctIds != this.spots.size()) {
            throw new IllegalArgumentException("Spot IDs must be unique.");
        }
    }

    public synchronized Optional<ParkingTicket> park(Vehicle vehicle) {
        Objects.requireNonNull(vehicle, "vehicle");

        Set<Integer> occupiedSpotIds = new HashSet<>();
        for (ParkingTicket ticket : activeTickets.values()) {
            if (ticket.vehicle().plate().equals(vehicle.plate())) {
                throw new IllegalStateException("This vehicle is already parked.");
            }
            occupiedSpotIds.add(ticket.spot().id());
        }

        Optional<ParkingSpot> availableSpot = spots.stream()
                .filter(spot -> spot.type() == vehicle.type())
                .filter(spot -> !occupiedSpotIds.contains(spot.id()))
                .findFirst();
        if (availableSpot.isEmpty()) {
            return Optional.empty();
        }

        ParkingTicket ticket = new ParkingTicket(nextTicketId++, vehicle, availableSpot.get(), Instant.now());
        activeTickets.put(ticket.id(), ticket);
        return Optional.of(ticket);
    }

    public synchronized Optional<ParkingTicket> leave(long ticketId) {
        return Optional.ofNullable(activeTickets.remove(ticketId));
    }

    public synchronized long availableSpots(VehicleType type) {
        Objects.requireNonNull(type, "type");

        long matchingSpots = spots.stream().filter(spot -> spot.type() == type).count();
        long occupiedSpots = activeTickets.values().stream()
                .filter(ticket -> ticket.spot().type() == type)
                .count();
        return matchingSpots - occupiedSpots;
    }
}
