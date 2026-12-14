/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3State100
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def box100 : Fin 2 → JetChecker.Box := ![![⟨(-171029496905 : ℚ) / 288230376151711744, (342058994297 : ℚ) / 576460752303423488⟩, ⟨(-124259557253 : ℚ) / 1152921504606846976, (124259557259 : ℚ) / 1152921504606846976⟩, ⟨(-35283567733 : ℚ) / 576460752303423488, (35283567733 : ℚ) / 576460752303423488⟩], ![⟨(-85021076751 : ℚ) / 18014398509481984, (5441348908993 : ℚ) / 1152921504606846976⟩, ⟨(-436220075593 : ℚ) / 576460752303423488, (436220075591 : ℚ) / 576460752303423488⟩, ⟨(-235714840273 : ℚ) / 576460752303423488, (14732177517 : ℚ) / 36028797018963968⟩]]

def state100 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q3.state100, box100⟩

end ABCFlow.N0ReturnTangent.Q3
