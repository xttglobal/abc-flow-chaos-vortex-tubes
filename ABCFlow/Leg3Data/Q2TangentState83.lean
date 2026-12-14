/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2State83
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def box83 : Fin 2 → JetChecker.Box := ![![⟨(-62937950349 : ℚ) / 576460752303423488, (15734487451 : ℚ) / 144115188075855872⟩, ⟨(-6362782085 : ℚ) / 144115188075855872, (50902256673 : ℚ) / 1152921504606846976⟩, ⟨(-26934815709 : ℚ) / 576460752303423488, (26934815711 : ℚ) / 576460752303423488⟩], ![⟨(-1190040590993 : ℚ) / 1152921504606846976, (1190040591107 : ℚ) / 1152921504606846976⟩, ⟨(-228107815675 : ℚ) / 576460752303423488, (456215631341 : ℚ) / 1152921504606846976⟩, ⟨(-482183330667 : ℚ) / 1152921504606846976, (482183330673 : ℚ) / 1152921504606846976⟩]]

def state83 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q2.state83, box83⟩

end ABCFlow.Leg3Tangent.Q2
