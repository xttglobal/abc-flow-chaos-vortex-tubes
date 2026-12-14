/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0State105
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def box105 : Fin 2 → JetChecker.Box := ![![⟨(-385973932655 : ℚ) / 1152921504606846976, (385973932019 : ℚ) / 1152921504606846976⟩, ⟨(-109995781627 : ℚ) / 576460752303423488, (219991563241 : ℚ) / 1152921504606846976⟩, ⟨(-106620031125 : ℚ) / 1152921504606846976, (106620031129 : ℚ) / 1152921504606846976⟩], ![⟨(-1625721574907 : ℚ) / 576460752303423488, (50803799223 : ℚ) / 18014398509481984⟩, ⟨(-1594555178779 : ℚ) / 1152921504606846976, (1594555178741 : ℚ) / 1152921504606846976⟩, ⟨(-729394728309 : ℚ) / 1152921504606846976, (5698396315 : ℚ) / 9007199254740992⟩]]

def state105 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q0.state105, box105⟩

end ABCFlow.Leg2Tangent.Q0
