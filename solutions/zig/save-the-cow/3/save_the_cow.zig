const std = @import("std");
const mem = std.mem;

pub const State = enum {
    ongoing,
    win,
    lose,
};

pub const Error = error{ GameAlreadyWon, GameAlreadyLost };

pub const Game = struct {
    state: State,
    remaining_failures: u32,
    secret: []const u8,
    masked_word: []u8,
    guesses: std.bit_set.ArrayBitSet(usize, std.math.maxInt(u8)),

    /// Initializes a game with a copy of the given word, 9 remaining failures
    /// and every letter hidden.
    pub fn init(allocator: mem.Allocator, word: []const u8) mem.Allocator.Error!Game {
        const mask = try allocator.alloc(u8, word.len);
        errdefer allocator.free(mask);
        const secret = try allocator.dupe(u8, word);
        @memset(mask, '_');
        return .{
            .state = .ongoing,
            .remaining_failures = 9,
            .masked_word = mask,
            .secret = secret,
            .guesses = .empty,
        };
    }

    /// Frees the game.
    pub fn deinit(self: *Game, allocator: mem.Allocator) void {
        allocator.free(self.secret);
        allocator.free(self.masked_word);
    }

    /// Processes one guessed letter.
    pub fn guess(self: *Game, letter: u8) Error!void {
        return switch (self.state) {
            .win => Error.GameAlreadyWon,
            .lose => Error.GameAlreadyLost,
            .ongoing => {
                if (self.guesses.isSet(@as(usize, letter))) {
                    if (self.remaining_failures > 0) {
                        self.remaining_failures -= 1;
                    } else {
                        self.state = .lose;
                    }
                } else {
                    self.guesses.set(@as(usize, letter));
                    var found = false;
                    for (self.secret, self.masked_word) |c, *x| {
                        if (c == letter) {
                            x.* = letter;
                            found = true;
                        }
                    }
                    if (!found) {
                        if (self.remaining_failures > 0) {
                            self.remaining_failures -= 1;
                        } else {
                            self.state = .lose;
                        }
                    } else if (mem.countScalar(u8, self.masked_word, '_') == 0) {
                        self.state = .win;
                    }
                }
            },
        };
    }

    /// Returns the word with every unguessed letter replaced by an underscore.
    pub fn maskedWord(self: *const Game) []const u8 {
        return self.masked_word;
    }
};
