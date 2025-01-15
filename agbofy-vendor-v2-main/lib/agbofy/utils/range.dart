part of '../agbofy.dart';

num _defStep = 1;
num _defStop = 0;
class Range<T extends num> extends IterableBase<T> {
  factory Range(T start, [T? stop, T? step]) {
    if (stop == null) {
      // reverse stop and start making start 0
      stop = start;
      start = _defStop as T;
    }
    if (step == _defStop) {
      throw ArgumentError("step must not be 0");
    }
    return Range<T>._(start, stop, step ?? (_defStep as T));
  }

  Range._(this.start, this.stop, this.step);

  @override
  Iterator<T> get iterator => RangeIterator<T>(start, stop, step);

  @override
  int get length {
    if ((step > _defStop && start > stop) || (step < 0 && start < stop)) {
      return _defStop.toInt();
    }
    return ((stop - start) / step).ceil();
  }

  @override
  bool get isEmpty => length == 0;

  @override
  int get hashCode  => Object.hashAll([
    start,
    stop,
    step
  ]);

  @override
  String toString() =>
      step == _defStep ? "Range($start, $stop)" : "Range($start, $stop, $step)";

  @override
  bool operator ==(other) => other is Range &&
      start == other.start &&
      stop == other.stop &&
      step == other.step;

  final T start;
  final T stop;
  final T step;
}

class RangeIterator<T extends num> implements Iterator<T> {
  T _pos;
  final T _stop;
  final T _step;

  RangeIterator(T pos, T stop, T step)
      : _stop = stop,
        _pos = pos - step as T,
        _step = step;

  @override
  T get current => _pos;

  @override
  bool moveNext() {
    if (_step > 0 ? _pos + _step > _stop - 1 : _pos + _step < _stop + 1) {
      return false;
    }
    _pos = _pos  + _step as T;
    return true;
  }
}

Range<T> range<T extends num>(T startInclusive, [T? stopExclusive, T? step ]) =>
    Range<T>(startInclusive, stopExclusive, step ?? _defStep as T);

Range<int> indices(lengthable) => Range<int>(0, lengthable.length);