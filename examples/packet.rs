use std::thread;
use std::sync::Mutex;

// The view borrows its caller’s bytes.
struct Payload<'a> {
    bytes: &'a [u8],
}

fn payload(packet: &[u8]) -> Payload<'_> {
    // Caller checked for a header.
    Payload { bytes: &packet[1..] }
}

fn zeros(bytes: &[u8]) -> usize {
    let mut count = 0;
    for &byte in bytes {
        if byte == 0 {
            // One exclusive writer.
            let next = &mut count;
            *next += 1;
        }
    }
    count
}

struct Packet {
    bytes: [u8; 4],
    checked: bool,
}

fn mark(mut packet: Packet) -> Packet {
    // Packet does not implement Copy.
    packet.checked = true;
    packet
}

fn inspect(packet: &Packet) {
    thread::scope(|s| {
        // Both borrow the packet.
        s.spawn(|| assert_eq!(packet.bytes[0], 1));
        s.spawn(|| assert!(packet.checked));
    }); // Rust joins both threads here.
}

fn parallel_count(bytes: &[u8]) -> usize {
    let (left, right) = bytes.split_at(bytes.len() / 2);
    thread::scope(|s| {
        let a = s.spawn(|| zeros(left));
        let b = s.spawn(|| zeros(right));
        // Rethrow worker panics.
        a.join().unwrap() + b.join().unwrap()
    })
}

fn record(counter: &Mutex<u64>) {
    let mut guard = counter.lock().unwrap();
    *guard += 1;
    // Drop the guard to unlock.
}

fn recorded() -> u64 {
    let counter = Mutex::new(0);
    thread::scope(|s| {
        s.spawn(|| record(&counter));
        s.spawn(|| record(&counter));
    });
    counter.into_inner().unwrap()
}

fn main() {
    let packet = Packet {
        bytes: [1, 0, 7, 0],
        checked: false,
    };
    let body = payload(&packet.bytes);
    assert_eq!(zeros(body.bytes), 2);
    assert_eq!(parallel_count(&packet.bytes), 2);
    let checked = mark(packet);
    inspect(&checked);
    assert_eq!(recorded(), 2);
}
