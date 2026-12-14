/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2State10
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def box10 : Fin 2 → JetChecker.Box := ![![⟨(-134269 : ℚ) / 1152921504606846976, (33567 : ℚ) / 288230376151711744⟩, ⟨(-114735 : ℚ) / 1152921504606846976, (114735 : ℚ) / 1152921504606846976⟩, ⟨(-85619 : ℚ) / 1152921504606846976, (85619 : ℚ) / 1152921504606846976⟩], ![⟨(-1840375 : ℚ) / 72057594037927936, (29446005 : ℚ) / 1152921504606846976⟩, ⟨(-3158871 : ℚ) / 144115188075855872, (25270963 : ℚ) / 1152921504606846976⟩, ⟨(-18909353 : ℚ) / 1152921504606846976, (4727339 : ℚ) / 288230376151711744⟩]]

def state10 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q2.state10, box10⟩

end ABCFlow.Leg8Tangent.Q2
