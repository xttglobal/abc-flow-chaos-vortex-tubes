/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0State76
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def box76 : Fin 2 → JetChecker.Box := ![![⟨(-11975369577 : ℚ) / 288230376151711744, (47901478269 : ℚ) / 1152921504606846976⟩, ⟨(-36775210043 : ℚ) / 1152921504606846976, (36775210039 : ℚ) / 1152921504606846976⟩, ⟨(-41721800079 : ℚ) / 1152921504606846976, (20860900037 : ℚ) / 576460752303423488⟩], ![⟨(-205288252319 : ℚ) / 576460752303423488, (205288252403 : ℚ) / 576460752303423488⟩, ⟨(-286086141849 : ℚ) / 1152921504606846976, (143043070925 : ℚ) / 576460752303423488⟩, ⟨(-322900782969 : ℚ) / 1152921504606846976, (322900782971 : ℚ) / 1152921504606846976⟩]]

def state76 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q0.state76, box76⟩

end ABCFlow.N0ReturnTangent.Q0
