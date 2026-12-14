/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3State69
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def box69 : Fin 2 → JetChecker.Box := ![![⟨(-19791737837 : ℚ) / 1152921504606846976, (19791737401 : ℚ) / 1152921504606846976⟩, ⟨(-24826563193 : ℚ) / 1152921504606846976, (12413281597 : ℚ) / 576460752303423488⟩, ⟨(-11352496935 : ℚ) / 576460752303423488, (5676248467 : ℚ) / 288230376151711744⟩], ![⟨(-130291948445 : ℚ) / 576460752303423488, (65145974607 : ℚ) / 288230376151711744⟩, ⟨(-193468394191 : ℚ) / 1152921504606846976, (193468394197 : ℚ) / 1152921504606846976⟩, ⟨(-87946790129 : ℚ) / 576460752303423488, (87946790131 : ℚ) / 576460752303423488⟩]]

def state69 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q3.state69, box69⟩

end ABCFlow.Leg7Tangent.Q3
