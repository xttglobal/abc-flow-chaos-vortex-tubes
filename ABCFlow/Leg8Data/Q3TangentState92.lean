/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3State92
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def box92 : Fin 2 → JetChecker.Box := ![![⟨(-607156363403 : ℚ) / 1152921504606846976, (607156364053 : ℚ) / 1152921504606846976⟩, ⟨(-91943637637 : ℚ) / 1152921504606846976, (91943637643 : ℚ) / 1152921504606846976⟩, ⟨(-54676300489 : ℚ) / 1152921504606846976, (54676300485 : ℚ) / 1152921504606846976⟩], ![⟨(-4572725164887 : ℚ) / 1152921504606846976, (2286362582975 : ℚ) / 576460752303423488⟩, ⟨(-661897916357 : ℚ) / 1152921504606846976, (661897916351 : ℚ) / 1152921504606846976⟩, ⟨(-48926377519 : ℚ) / 144115188075855872, (391411020157 : ℚ) / 1152921504606846976⟩]]

def state92 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q3.state92, box92⟩

end ABCFlow.Leg8Tangent.Q3
