/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1State17
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def box17 : Fin 2 → JetChecker.Box := ![![⟨(-423785 : ℚ) / 1152921504606846976, (211893 : ℚ) / 576460752303423488⟩, ⟨(-320225 : ℚ) / 1152921504606846976, (320221 : ℚ) / 1152921504606846976⟩, ⟨(-12289 : ℚ) / 144115188075855872, (49155 : ℚ) / 576460752303423488⟩], ![⟨(-26652923 : ℚ) / 288230376151711744, (106611689 : ℚ) / 1152921504606846976⟩, ⟨(-40311577 : ℚ) / 576460752303423488, (5038947 : ℚ) / 72057594037927936⟩, ⟨(-6129893 : ℚ) / 288230376151711744, (24519573 : ℚ) / 1152921504606846976⟩]]

def state17 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q1.state17, box17⟩

end ABCFlow.Leg2Tangent.Q1
