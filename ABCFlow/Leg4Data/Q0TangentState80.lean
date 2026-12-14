/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0State80
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def box80 : Fin 2 → JetChecker.Box := ![![⟨(-75556038185 : ℚ) / 1152921504606846976, (75556037577 : ℚ) / 1152921504606846976⟩, ⟨(-37411514895 : ℚ) / 1152921504606846976, (37411514883 : ℚ) / 1152921504606846976⟩, ⟨(-29529374241 : ℚ) / 576460752303423488, (14764687123 : ℚ) / 288230376151711744⟩], ![⟨(-663814348703 : ℚ) / 1152921504606846976, (663814348411 : ℚ) / 1152921504606846976⟩, ⟨(-305920127713 : ℚ) / 1152921504606846976, (305920127717 : ℚ) / 1152921504606846976⟩, ⟨(-30079683611 : ℚ) / 72057594037927936, (481274937743 : ℚ) / 1152921504606846976⟩]]

def state80 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q0.state80, box80⟩

end ABCFlow.Leg4Tangent.Q0
