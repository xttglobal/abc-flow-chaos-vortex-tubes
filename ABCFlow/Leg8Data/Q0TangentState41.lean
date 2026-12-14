/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0State41
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def box41 : Fin 2 → JetChecker.Box := ![![⟨(-32115633 : ℚ) / 576460752303423488, (64231223 : ℚ) / 1152921504606846976⟩, ⟨(-16499621 : ℚ) / 1152921504606846976, (16499615 : ℚ) / 1152921504606846976⟩, ⟨(-9686543 : ℚ) / 1152921504606846976, (605409 : ℚ) / 72057594037927936⟩], ![⟨(-976009119 : ℚ) / 144115188075855872, (7808073197 : ℚ) / 1152921504606846976⟩, ⟨(-153666047 : ℚ) / 144115188075855872, (1229328399 : ℚ) / 1152921504606846976⟩, ⟨(-424777607 : ℚ) / 1152921504606846976, (424777607 : ℚ) / 1152921504606846976⟩]]

def state41 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q0.state41, box41⟩

end ABCFlow.Leg8Tangent.Q0
