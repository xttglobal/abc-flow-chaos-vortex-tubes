/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3State78
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def box78 : Fin 2 → JetChecker.Box := ![![⟨(-77679357001 : ℚ) / 1152921504606846976, (38839678577 : ℚ) / 576460752303423488⟩, ⟨(-10809168033 : ℚ) / 288230376151711744, (10809168035 : ℚ) / 288230376151711744⟩, ⟨(-15491482133 : ℚ) / 288230376151711744, (61965928525 : ℚ) / 1152921504606846976⟩], ![⟨(-75546420703 : ℚ) / 144115188075855872, (302185682931 : ℚ) / 576460752303423488⟩, ⟨(-157295279153 : ℚ) / 576460752303423488, (157295279155 : ℚ) / 576460752303423488⟩, ⟨(-449180002965 : ℚ) / 1152921504606846976, (224590001487 : ℚ) / 576460752303423488⟩]]

def state78 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q3.state78, box78⟩

end ABCFlow.Leg8Tangent.Q3
