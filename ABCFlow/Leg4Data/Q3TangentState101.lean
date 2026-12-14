/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3State101
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def box101 : Fin 2 → JetChecker.Box := ![![⟨(-12082457809 : ℚ) / 18014398509481984, (386638646829 : ℚ) / 576460752303423488⟩, ⟨(-106971791211 : ℚ) / 1152921504606846976, (6685736951 : ℚ) / 72057594037927936⟩, ⟨(-73174987031 : ℚ) / 1152921504606846976, (73174987029 : ℚ) / 1152921504606846976⟩], ![⟨(-6527505900619 : ℚ) / 1152921504606846976, (6527505904545 : ℚ) / 1152921504606846976⟩, ⟨(-799183580149 : ℚ) / 1152921504606846976, (399591790077 : ℚ) / 576460752303423488⟩, ⟨(-16360164461 : ℚ) / 36028797018963968, (523525262751 : ℚ) / 1152921504606846976⟩]]

def state101 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q3.state101, box101⟩

end ABCFlow.Leg4Tangent.Q3
