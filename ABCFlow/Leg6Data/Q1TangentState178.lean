/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State178
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box178 : Fin 2 → JetChecker.Box := ![![⟨(-2220844256453 : ℚ) / 576460752303423488, (4441688514829 : ℚ) / 1152921504606846976⟩, ⟨(-2741089462407 : ℚ) / 1152921504606846976, (2741089462443 : ℚ) / 1152921504606846976⟩, ⟨(-657369831819 : ℚ) / 288230376151711744, (164342457957 : ℚ) / 72057594037927936⟩], ![⟨(-13291274554223 : ℚ) / 576460752303423488, (26582549106479 : ℚ) / 1152921504606846976⟩, ⟨(-6894243193985 : ℚ) / 576460752303423488, (6894243193979 : ℚ) / 576460752303423488⟩, ⟨(-12921909543575 : ℚ) / 1152921504606846976, (6460954771769 : ℚ) / 576460752303423488⟩]]

def state178 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state178, box178⟩

end ABCFlow.Leg6Tangent.Q1
