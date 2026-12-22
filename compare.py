"""Calculate reductions from supplied baseline and optimized costs."""
import argparse
def reduction(before: float, after: float) -> float:
    if before <= 0 or after < 0:
        raise ValueError("before must be positive and after nonnegative")
    return (before - after) / before * 100

if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("before", type=float)
    parser.add_argument("after", type=float)
    args = parser.parse_args()
    print(f"Cost change: {reduction(args.before, args.after):.2f}% reduction")
