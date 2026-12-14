/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State140
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box140 : Fin 2 → JetChecker.Box := ![![⟨(-36346760527 : ℚ) / 72057594037927936, (581548170727 : ℚ) / 1152921504606846976⟩, ⟨(-19478576891 : ℚ) / 144115188075855872, (77914307641 : ℚ) / 576460752303423488⟩, ⟨(-100797808697 : ℚ) / 576460752303423488, (25199452173 : ℚ) / 144115188075855872⟩], ![⟨(-6586562165411 : ℚ) / 1152921504606846976, (6586562166797 : ℚ) / 1152921504606846976⟩, ⟨(-551284216391 : ℚ) / 576460752303423488, (1102568432869 : ℚ) / 1152921504606846976⟩, ⟨(-1268187416021 : ℚ) / 1152921504606846976, (317046854005 : ℚ) / 288230376151711744⟩]]

def state140 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state140, box140⟩

end ABCFlow.Leg6Tangent.Q2
