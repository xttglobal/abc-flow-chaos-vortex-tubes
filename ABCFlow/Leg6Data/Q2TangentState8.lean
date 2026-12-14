/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State8
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box8 : Fin 2 → JetChecker.Box := ![![⟨(-40785 : ℚ) / 576460752303423488, (2549 : ℚ) / 36028797018963968⟩, ⟨(-45739 : ℚ) / 576460752303423488, (91477 : ℚ) / 1152921504606846976⟩, ⟨(-43327 : ℚ) / 1152921504606846976, (43327 : ℚ) / 1152921504606846976⟩], ![⟨(-96233 : ℚ) / 144115188075855872, (192467 : ℚ) / 288230376151711744⟩, ⟨(-863607 : ℚ) / 1152921504606846976, (863607 : ℚ) / 1152921504606846976⟩, ⟨(-416439 : ℚ) / 1152921504606846976, (416437 : ℚ) / 1152921504606846976⟩]]

def state8 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state8, box8⟩

end ABCFlow.Leg6Tangent.Q2
