/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1State20
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def box20 : Fin 2 → JetChecker.Box := ![![⟨(-563257 : ℚ) / 1152921504606846976, (70407 : ℚ) / 144115188075855872⟩, ⟨(-228475 : ℚ) / 576460752303423488, (228481 : ℚ) / 576460752303423488⟩, ⟨(-24947 : ℚ) / 288230376151711744, (99789 : ℚ) / 1152921504606846976⟩], ![⟨(-79750671 : ℚ) / 576460752303423488, (39875335 : ℚ) / 288230376151711744⟩, ⟨(-129482127 : ℚ) / 1152921504606846976, (129482115 : ℚ) / 1152921504606846976⟩, ⟨(-13553547 : ℚ) / 576460752303423488, (27107091 : ℚ) / 1152921504606846976⟩]]

def state20 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q1.state20, box20⟩

end ABCFlow.Leg4Tangent.Q1
