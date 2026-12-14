/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2State67
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def box67 : Fin 2 → JetChecker.Box := ![![⟨(-5868375619 : ℚ) / 576460752303423488, (5868376357 : ℚ) / 576460752303423488⟩, ⟨(-6649822233 : ℚ) / 576460752303423488, (13299644467 : ℚ) / 1152921504606846976⟩, ⟨(-1512251281 : ℚ) / 144115188075855872, (3024502563 : ℚ) / 288230376151711744⟩], ![⟨(-192197578655 : ℚ) / 1152921504606846976, (48049394647 : ℚ) / 288230376151711744⟩, ⟨(-114365913805 : ℚ) / 1152921504606846976, (28591478451 : ℚ) / 288230376151711744⟩, ⟨(-103424160767 : ℚ) / 1152921504606846976, (25856040191 : ℚ) / 288230376151711744⟩]]

def state67 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q2.state67, box67⟩

end ABCFlow.Leg2Tangent.Q2
