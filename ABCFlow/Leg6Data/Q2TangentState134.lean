/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State134
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box134 : Fin 2 → JetChecker.Box := ![![⟨(-405025121285 : ℚ) / 1152921504606846976, (405025124053 : ℚ) / 1152921504606846976⟩, ⟨(-145525011391 : ℚ) / 1152921504606846976, (36381252925 : ℚ) / 288230376151711744⟩, ⟨(-45695230953 : ℚ) / 576460752303423488, (91390461903 : ℚ) / 1152921504606846976⟩], ![⟨(-5581278751991 : ℚ) / 1152921504606846976, (5581278753649 : ℚ) / 1152921504606846976⟩, ⟨(-288855063439 : ℚ) / 288230376151711744, (577710126963 : ℚ) / 576460752303423488⟩, ⟨(-71886369713 : ℚ) / 144115188075855872, (575090957703 : ℚ) / 1152921504606846976⟩]]

def state134 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state134, box134⟩

end ABCFlow.Leg6Tangent.Q2
