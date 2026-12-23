const std = @import("std");

pub const Birthdate = struct {
    year: u16, // 1901..2099, excluding leap years
    month: u8, // 1..12
    day: u8, // 1..31
};

pub fn sharedBirthday(birthdates: []const Birthdate) bool {
    for (0..birthdates.len - 1) |i| {
        for (i + 1..birthdates.len) |j| {
            if (birthdates[i].month == birthdates[j].month and birthdates[i].day == birthdates[j].day) {
                return true;
            }
        }
    }
    return false;
}

/// Fills `buffer` with random birthdates.
pub fn randomBirthdates(random: std.Random, buffer: []Birthdate) void {
    for (buffer) |*birthday| {
        birthday.* = randomBirthdate(random);
    }
}

/// Generates a random birthdate.
fn randomBirthdate(random: std.Random) Birthdate {
    const month_lengths = [_]u8{ 31, 28, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31 };
    const year = while (true) {
        const year = random.intRangeAtMost(u16, 1901, 2099);
        if (year % 4 != 0) {
            break year;
        }
    };
    const month = random.intRangeAtMost(u8, 1, 12);
    const day = random.intRangeAtMost(u8, 1, month_lengths[month - 1]);
    return .{ .year = year, .month = month, .day = day };
}

/// Estimates the probability, as a percentage, that at least two people
/// in a group of `group_size` share a birthday.
pub fn estimatedProbabilityOfSharedBirthday(comptime group_size: usize, random: std.Random) f64 {
    _ = random;
    return 1 - std.math.pow(f64, 364.0 / 365.0, @as(f64, group_size * (group_size - 1)) / 2);
}
