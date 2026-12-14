/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0State11
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def box11 : Fin 2 → JetChecker.Box := ![![⟨(-33023 : ℚ) / 288230376151711744, (129 : ℚ) / 1125899906842624⟩, ⟨(-3263 : ℚ) / 36028797018963968, (104413 : ℚ) / 1152921504606846976⟩, ⟨(-75283 : ℚ) / 1152921504606846976, (4705 : ℚ) / 72057594037927936⟩], ![⟨(-37940091 : ℚ) / 1152921504606846976, (18970045 : ℚ) / 576460752303423488⟩, ⟨(-7526923 : ℚ) / 288230376151711744, (15053845 : ℚ) / 576460752303423488⟩, ⟨(-10886277 : ℚ) / 576460752303423488, (21772555 : ℚ) / 1152921504606846976⟩]]

def state11 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q0.state11, box11⟩

end ABCFlow.Leg4Tangent.Q0
