/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State179
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box179 : Fin 2 → JetChecker.Box := ![![⟨(-2834649770081 : ℚ) / 576460752303423488, (5669299539291 : ℚ) / 1152921504606846976⟩, ⟨(-2694184703461 : ℚ) / 1152921504606846976, (2694184703445 : ℚ) / 1152921504606846976⟩, ⟨(-2516279136959 : ℚ) / 1152921504606846976, (2516279136989 : ℚ) / 1152921504606846976⟩], ![⟨(-4113716188287 : ℚ) / 144115188075855872, (32909729506103 : ℚ) / 1152921504606846976⟩, ⟨(-6779422323331 : ℚ) / 576460752303423488, (13558844646655 : ℚ) / 1152921504606846976⟩, ⟨(-1550335934985 : ℚ) / 144115188075855872, (193791991873 : ℚ) / 18014398509481984⟩]]

def state179 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state179, box179⟩

end ABCFlow.Leg6Tangent.Q3
