/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State70
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box70 : Fin 2 → JetChecker.Box := ![![⟨(-2702542977 : ℚ) / 1152921504606846976, (1351271439 : ℚ) / 576460752303423488⟩, ⟨(-255380755 : ℚ) / 576460752303423488, (63845189 : ℚ) / 144115188075855872⟩, ⟨(-142377681 : ℚ) / 288230376151711744, (284755357 : ℚ) / 576460752303423488⟩], ![⟨(-74898068413 : ℚ) / 1152921504606846976, (74898068289 : ℚ) / 1152921504606846976⟩, ⟨(-8365216001 : ℚ) / 1152921504606846976, (8365215997 : ℚ) / 1152921504606846976⟩, ⟨(-2338090991 : ℚ) / 288230376151711744, (9352363961 : ℚ) / 1152921504606846976⟩]]

def state70 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state70, box70⟩

end ABCFlow.Leg6Tangent.Q0
