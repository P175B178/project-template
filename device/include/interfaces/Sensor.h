#pragma once

#include "Reading.h"

#include <expected>

enum class SensorError {
  ReadFailure, ///< Could not read from the hardware (I/O error, device absent)
  InvalidData  ///< Reading outside the sensor's physical limits (hardware/driver error)
};

/// Abstract sensor interface.
///
/// Read errors are std::expected values, not exceptions: a failed read is expected and recoverable.
class Sensor {
public:
  // Used through base references: virtual destructor; copying or moving would slice.
  Sensor()                          = default;
  virtual ~Sensor()                 = default;
  Sensor(const Sensor &)            = delete;
  Sensor &operator=(const Sensor &) = delete;
  Sensor(Sensor &&)                 = delete;
  Sensor &operator=(Sensor &&)      = delete;

  [[nodiscard]] virtual std::expected<Reading, SensorError> read() = 0;
};
