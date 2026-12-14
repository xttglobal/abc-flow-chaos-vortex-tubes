/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State41
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box41 : Fin 2 → JetChecker.Box := ![![⟨(-125185289 : ℚ) / 1152921504606846976, (62592643 : ℚ) / 576460752303423488⟩, ⟨(-72216537 : ℚ) / 1152921504606846976, (9027067 : ℚ) / 144115188075855872⟩, ⟨(-64511185 : ℚ) / 1152921504606846976, (16127795 : ℚ) / 288230376151711744⟩], ![⟨(-1816694871 : ℚ) / 576460752303423488, (1816694867 : ℚ) / 576460752303423488⟩, ⟨(-2149292921 : ℚ) / 1152921504606846976, (2149292909 : ℚ) / 1152921504606846976⟩, ⟨(-1999049561 : ℚ) / 1152921504606846976, (499762389 : ℚ) / 288230376151711744⟩]]

def state41 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state41, box41⟩

end ABCFlow.Leg6Tangent.Q0
