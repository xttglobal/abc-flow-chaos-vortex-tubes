/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1State45
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def box45 : Fin 2 → JetChecker.Box := ![![⟨(-114508917 : ℚ) / 1152921504606846976, (114509237 : ℚ) / 1152921504606846976⟩, ⟨(-11534587 : ℚ) / 576460752303423488, (5767299 : ℚ) / 288230376151711744⟩, ⟨(-17560167 : ℚ) / 1152921504606846976, (2195021 : ℚ) / 144115188075855872⟩], ![⟨(-7611690779 : ℚ) / 576460752303423488, (3805845287 : ℚ) / 288230376151711744⟩, ⟨(-1330587379 : ℚ) / 1152921504606846976, (665293679 : ℚ) / 576460752303423488⟩, ⟨(-597764527 : ℚ) / 1152921504606846976, (597764527 : ℚ) / 1152921504606846976⟩]]

def state45 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q1.state45, box45⟩

end ABCFlow.Leg4Tangent.Q1
