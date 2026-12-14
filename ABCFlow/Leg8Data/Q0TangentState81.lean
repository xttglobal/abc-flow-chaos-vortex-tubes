/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0State81
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def box81 : Fin 2 → JetChecker.Box := ![![⟨(-126386726517 : ℚ) / 1152921504606846976, (63193363125 : ℚ) / 576460752303423488⟩, ⟨(-55343705261 : ℚ) / 1152921504606846976, (55343705259 : ℚ) / 1152921504606846976⟩, ⟨(-9460893931 : ℚ) / 144115188075855872, (37843575721 : ℚ) / 576460752303423488⟩], ![⟨(-481182534431 : ℚ) / 576460752303423488, (481182535165 : ℚ) / 576460752303423488⟩, ⟨(-200092356211 : ℚ) / 576460752303423488, (400184712427 : ℚ) / 1152921504606846976⟩, ⟨(-68280757465 : ℚ) / 144115188075855872, (546246059721 : ℚ) / 1152921504606846976⟩]]

def state81 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q0.state81, box81⟩

end ABCFlow.Leg8Tangent.Q0
