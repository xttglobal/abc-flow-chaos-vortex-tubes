/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0State52
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def box52 : Fin 2 → JetChecker.Box := ![![⟨(-601392599 : ℚ) / 1152921504606846976, (300696197 : ℚ) / 576460752303423488⟩, ⟨(-155454531 : ℚ) / 1152921504606846976, (38863631 : ℚ) / 288230376151711744⟩, ⟨(-67744687 : ℚ) / 576460752303423488, (135489375 : ℚ) / 1152921504606846976⟩], ![⟨(-49862279061 : ℚ) / 1152921504606846976, (49862279769 : ℚ) / 1152921504606846976⟩, ⟨(-364004335 : ℚ) / 144115188075855872, (2912034693 : ℚ) / 1152921504606846976⟩, ⟨(-2019040367 : ℚ) / 1152921504606846976, (2019040369 : ℚ) / 1152921504606846976⟩]]

def state52 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q0.state52, box52⟩

end ABCFlow.Leg3Tangent.Q0
