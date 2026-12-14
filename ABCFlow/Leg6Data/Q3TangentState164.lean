/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State164
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box164 : Fin 2 → JetChecker.Box := ![![⟨(-1496284301467 : ℚ) / 576460752303423488, (2992568600191 : ℚ) / 1152921504606846976⟩, ⟨(-413948458161 : ℚ) / 576460752303423488, (827896916331 : ℚ) / 1152921504606846976⟩, ⟨(-169910071281 : ℚ) / 576460752303423488, (169910071283 : ℚ) / 576460752303423488⟩], ![⟨(-29708555113803 : ℚ) / 1152921504606846976, (29708555113189 : ℚ) / 1152921504606846976⟩, ⟨(-1131509155889 : ℚ) / 288230376151711744, (4526036623539 : ℚ) / 1152921504606846976⟩, ⟨(-425863420445 : ℚ) / 288230376151711744, (425863420445 : ℚ) / 288230376151711744⟩]]

def state164 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state164, box164⟩

end ABCFlow.Leg6Tangent.Q3
