/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3State105
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def box105 : Fin 2 → JetChecker.Box := ![![⟨(-575696382297 : ℚ) / 1152921504606846976, (575696377965 : ℚ) / 1152921504606846976⟩, ⟨(-226108885527 : ℚ) / 1152921504606846976, (226108885535 : ℚ) / 1152921504606846976⟩, ⟨(-97388467753 : ℚ) / 1152921504606846976, (97388467753 : ℚ) / 1152921504606846976⟩], ![⟨(-4788559236799 : ℚ) / 1152921504606846976, (4788559239579 : ℚ) / 1152921504606846976⟩, ⟨(-201295913719 : ℚ) / 144115188075855872, (1610367309761 : ℚ) / 1152921504606846976⟩, ⟨(-326846367519 : ℚ) / 576460752303423488, (653692735037 : ℚ) / 1152921504606846976⟩]]

def state105 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q3.state105, box105⟩

end ABCFlow.Leg4Tangent.Q3
