DROP TABLE IF EXISTS rooms;

CREATE TABLE rooms (
    room_id UNIQUE SERIAL PRIMARY KEY,
    room_status REFERENCES room_statuses(room_status),
    file_path VARCHAR(255) NOT NULL,
    creator_id REFERENCES users(user_id)
)