/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0State117
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def box117 : Fin 2 → JetChecker.Box := ![![⟨(-1248744663457 : ℚ) / 1152921504606846976, (624372331715 : ℚ) / 576460752303423488⟩, ⟨(-876341712827 : ℚ) / 1152921504606846976, (438170856403 : ℚ) / 576460752303423488⟩, ⟨(-182058427141 : ℚ) / 576460752303423488, (45514606783 : ℚ) / 144115188075855872⟩], ![⟨(-1026286478347 : ℚ) / 144115188075855872, (2052572956741 : ℚ) / 288230376151711744⟩, ⟨(-5585935729129 : ℚ) / 1152921504606846976, (2792967864577 : ℚ) / 576460752303423488⟩, ⟨(-570064673611 : ℚ) / 288230376151711744, (2280258694457 : ℚ) / 1152921504606846976⟩]]

def state117 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q0.state117, box117⟩

end ABCFlow.N0ReturnTangent.Q0
