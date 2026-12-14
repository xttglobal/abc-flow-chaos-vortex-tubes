/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3State80
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def box80 : Fin 2 → JetChecker.Box := ![![⟨(-19140515293 : ℚ) / 288230376151711744, (38281030057 : ℚ) / 576460752303423488⟩, ⟨(-19021414783 : ℚ) / 576460752303423488, (19021414779 : ℚ) / 576460752303423488⟩, ⟨(-29963263775 : ℚ) / 576460752303423488, (59926527543 : ℚ) / 1152921504606846976⟩], ![⟨(-674973364119 : ℚ) / 1152921504606846976, (337486682401 : ℚ) / 576460752303423488⟩, ⟨(-78109009871 : ℚ) / 288230376151711744, (156218019743 : ℚ) / 576460752303423488⟩, ⟨(-122619426671 : ℚ) / 288230376151711744, (490477706679 : ℚ) / 1152921504606846976⟩]]

def state80 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q3.state80, box80⟩

end ABCFlow.Leg4Tangent.Q3
