/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2State98
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def box98 : Fin 2 → JetChecker.Box := ![![⟨(-777777149353 : ℚ) / 1152921504606846976, (777777149625 : ℚ) / 1152921504606846976⟩, ⟨(-43945170669 : ℚ) / 576460752303423488, (87890341337 : ℚ) / 1152921504606846976⟩, ⟨(-33357258429 : ℚ) / 576460752303423488, (16678629215 : ℚ) / 288230376151711744⟩], ![⟨(-3305524462047 : ℚ) / 576460752303423488, (6611048924719 : ℚ) / 1152921504606846976⟩, ⟨(-689958549035 : ℚ) / 1152921504606846976, (689958549045 : ℚ) / 1152921504606846976⟩, ⟨(-514182829537 : ℚ) / 1152921504606846976, (514182829531 : ℚ) / 1152921504606846976⟩]]

def state98 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q2.state98, box98⟩

end ABCFlow.Leg4Tangent.Q2
