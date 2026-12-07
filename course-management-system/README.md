# Course Management System

A Spring Boot app for creating, viewing, updating, and deleting courses from a browser. Courses are stored in memory and reset when the application stops.

## Run locally

With Java 17 or newer and Maven 3.6.3 or newer installed, run `mvn spring-boot:run` from this folder. Open [the course management page](http://localhost:8080/) in your browser. The JSON API is also available at `http://localhost:8080/api/courses`.

## Endpoints

| Method | Path | Result |
| --- | --- | --- |
| `GET` | `/api/courses` | List courses (`200`) |
| `GET` | `/api/courses/{id}` | View a course (`200`) |
| `POST` | `/api/courses` | Create a course (`201`) |
| `PUT` | `/api/courses/{id}` | Replace a course's details (`200`) |
| `DELETE` | `/api/courses/{id}` | Delete a course (`204`) |

The server assigns IDs. `POST` and `PUT` accept `application/json` with a required `title` and `instructor` (up to 120 characters each) and an optional `description` (up to 1,000 characters). Invalid requests return `400`. Requests for a missing course ID return `404`.

```json
{
  "title": "Introduction to Java",
  "instructor": "Anita Rao",
  "description": "Learn Java fundamentals and object-oriented programming."
}
```
