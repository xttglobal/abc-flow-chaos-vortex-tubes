/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2State59
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def box59 : Fin 2 → JetChecker.Box := ![![⟨(-4635559067 : ℚ) / 1152921504606846976, (289722355 : ℚ) / 72057594037927936⟩, ⟨(-2309051141 : ℚ) / 1152921504606846976, (2309051133 : ℚ) / 1152921504606846976⟩, ⟨(-67308897 : ℚ) / 36028797018963968, (2153884701 : ℚ) / 1152921504606846976⟩], ![⟨(-75355810109 : ℚ) / 576460752303423488, (75355809885 : ℚ) / 576460752303423488⟩, ⟨(-5290826645 : ℚ) / 288230376151711744, (21163306573 : ℚ) / 1152921504606846976⟩, ⟨(-19297573417 : ℚ) / 1152921504606846976, (9648786709 : ℚ) / 576460752303423488⟩]]

def state59 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q2.state59, box59⟩

end ABCFlow.Leg8Tangent.Q2
