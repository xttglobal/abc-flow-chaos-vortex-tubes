/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2State124
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def box124 : Fin 2 → JetChecker.Box := ![![⟨(-1615304264289 : ℚ) / 576460752303423488, (807652131741 : ℚ) / 288230376151711744⟩, ⟨(-346876051585 : ℚ) / 576460752303423488, (2709969153 : ℚ) / 4503599627370496⟩, ⟨(-54563781995 : ℚ) / 288230376151711744, (218255127983 : ℚ) / 1152921504606846976⟩], ![⟨(-12137626040543 : ℚ) / 576460752303423488, (24275252081289 : ℚ) / 1152921504606846976⟩, ⟨(-5109889207167 : ℚ) / 1152921504606846976, (5109889207163 : ℚ) / 1152921504606846976⟩, ⟨(-1582105694937 : ℚ) / 1152921504606846976, (1582105694937 : ℚ) / 1152921504606846976⟩]]

def state124 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q2.state124, box124⟩

end ABCFlow.Leg3Tangent.Q2
