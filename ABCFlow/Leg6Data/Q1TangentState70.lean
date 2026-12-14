/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State70
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box70 : Fin 2 → JetChecker.Box := ![![⟨(-676194371 : ℚ) / 288230376151711744, (1352388727 : ℚ) / 576460752303423488⟩, ⟨(-255913137 : ℚ) / 576460752303423488, (15994571 : ℚ) / 36028797018963968⟩, ⟨(-142723107 : ℚ) / 288230376151711744, (570892421 : ℚ) / 1152921504606846976⟩], ![⟨(-18733957251 : ℚ) / 288230376151711744, (9366978607 : ℚ) / 144115188075855872⟩, ⟨(-8382487993 : ℚ) / 1152921504606846976, (4191244001 : ℚ) / 576460752303423488⟩, ⟨(-9375293071 : ℚ) / 1152921504606846976, (9375293077 : ℚ) / 1152921504606846976⟩]]

def state70 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state70, box70⟩

end ABCFlow.Leg6Tangent.Q1
