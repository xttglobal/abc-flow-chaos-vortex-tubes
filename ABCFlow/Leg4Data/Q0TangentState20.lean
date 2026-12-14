/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0State20
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def box20 : Fin 2 → JetChecker.Box := ![![⟨(-281629 : ℚ) / 576460752303423488, (563261 : ℚ) / 1152921504606846976⟩, ⟨(-457001 : ℚ) / 1152921504606846976, (14281 : ℚ) / 36028797018963968⟩, ⟨(-99789 : ℚ) / 1152921504606846976, (49893 : ℚ) / 576460752303423488⟩], ![⟨(-19937909 : ℚ) / 144115188075855872, (19937909 : ℚ) / 144115188075855872⟩, ⟨(-129494995 : ℚ) / 1152921504606846976, (129494991 : ℚ) / 1152921504606846976⟩, ⟨(-27105027 : ℚ) / 1152921504606846976, (27105027 : ℚ) / 1152921504606846976⟩]]

def state20 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q0.state20, box20⟩

end ABCFlow.Leg4Tangent.Q0
