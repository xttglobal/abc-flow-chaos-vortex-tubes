/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0State111
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def box111 : Fin 2 → JetChecker.Box := ![![⟨(-279424598659 : ℚ) / 1152921504606846976, (279424598373 : ℚ) / 1152921504606846976⟩, ⟨(-314813036537 : ℚ) / 1152921504606846976, (157406518257 : ℚ) / 576460752303423488⟩, ⟨(-139307597505 : ℚ) / 576460752303423488, (69653798759 : ℚ) / 288230376151711744⟩], ![⟨(-147727228407 : ℚ) / 72057594037927936, (590908913889 : ℚ) / 288230376151711744⟩, ⟨(-2372511006447 : ℚ) / 1152921504606846976, (1186255503225 : ℚ) / 576460752303423488⟩, ⟨(-504735595463 : ℚ) / 288230376151711744, (2018942381837 : ℚ) / 1152921504606846976⟩]]

def state111 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q0.state111, box111⟩

end ABCFlow.Leg3Tangent.Q0
