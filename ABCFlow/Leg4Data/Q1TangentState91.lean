/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1State91
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def box91 : Fin 2 → JetChecker.Box := ![![⟨(-404021413307 : ℚ) / 1152921504606846976, (101005354159 : ℚ) / 288230376151711744⟩, ⟨(-2512032881 : ℚ) / 36028797018963968, (20096263049 : ℚ) / 288230376151711744⟩, ⟨(-12317144565 : ℚ) / 288230376151711744, (49268578259 : ℚ) / 1152921504606846976⟩], ![⟨(-3454118267503 : ℚ) / 1152921504606846976, (6746324733 : ℚ) / 2251799813685248⟩, ⟨(-327174273103 : ℚ) / 576460752303423488, (81793568275 : ℚ) / 144115188075855872⟩, ⟨(-200083097419 : ℚ) / 576460752303423488, (400166194841 : ℚ) / 1152921504606846976⟩]]

def state91 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q1.state91, box91⟩

end ABCFlow.Leg4Tangent.Q1
