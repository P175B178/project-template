#pragma once

/// Abstract buzzer interface.
class Buzzer {
public:
  // Used through base references: virtual destructor; copying or moving would slice.
  Buzzer()                          = default;
  virtual ~Buzzer()                 = default;
  Buzzer(const Buzzer &)            = delete;
  Buzzer &operator=(const Buzzer &) = delete;
  Buzzer(Buzzer &&)                 = delete;
  Buzzer &operator=(Buzzer &&)      = delete;

  virtual void shortBeep(unsigned int count) = 0;
  virtual void longBeep(unsigned int count)  = 0;
  virtual void turnOff()                     = 0;
};
