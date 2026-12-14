/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State7
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box7 : Fin 2 → JetChecker.Box := ![![⟨(-64313 : ℚ) / 1152921504606846976, (8039 : ℚ) / 144115188075855872⟩, ⟨(-32307 : ℚ) / 576460752303423488, (64617 : ℚ) / 1152921504606846976⟩, ⟨(-9079 : ℚ) / 288230376151711744, (36315 : ℚ) / 1152921504606846976⟩], ![⟨(-75367 : ℚ) / 144115188075855872, (301469 : ℚ) / 576460752303423488⟩, ⟨(-303159 : ℚ) / 576460752303423488, (303159 : ℚ) / 576460752303423488⟩, ⟨(-86731 : ℚ) / 288230376151711744, (346923 : ℚ) / 1152921504606846976⟩]]

def state7 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state7, box7⟩

end ABCFlow.Leg6Tangent.Q3
