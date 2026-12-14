/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State59
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box59 : Fin 2 → JetChecker.Box := ![![⟨(-212143813 : ℚ) / 144115188075855872, (424287607 : ℚ) / 288230376151711744⟩, ⟨(-36135961 : ℚ) / 576460752303423488, (72271923 : ℚ) / 1152921504606846976⟩, ⟨(-39324327 : ℚ) / 576460752303423488, (78648649 : ℚ) / 1152921504606846976⟩], ![⟨(-12778614407 : ℚ) / 288230376151711744, (51114457535 : ℚ) / 1152921504606846976⟩, ⟨(-1974863869 : ℚ) / 1152921504606846976, (246857983 : ℚ) / 144115188075855872⟩, ⟨(-2183395919 : ℚ) / 1152921504606846976, (2183395913 : ℚ) / 1152921504606846976⟩]]

def state59 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state59, box59⟩

end ABCFlow.Leg6Tangent.Q0
