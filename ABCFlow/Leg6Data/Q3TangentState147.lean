/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State147
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box147 : Fin 2 → JetChecker.Box := ![![⟨(-398858555931 : ℚ) / 288230376151711744, (797717111027 : ℚ) / 576460752303423488⟩, ⟨(-142045332147 : ℚ) / 576460752303423488, (35511333037 : ℚ) / 144115188075855872⟩, ⟨(-156345715039 : ℚ) / 1152921504606846976, (78172857523 : ℚ) / 576460752303423488⟩], ![⟨(-8437478936447 : ℚ) / 576460752303423488, (16874957872527 : ℚ) / 1152921504606846976⟩, ⟨(-1861043276755 : ℚ) / 1152921504606846976, (930521638367 : ℚ) / 576460752303423488⟩, ⟨(-490009403393 : ℚ) / 576460752303423488, (490009403391 : ℚ) / 576460752303423488⟩]]

def state147 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state147, box147⟩

end ABCFlow.Leg6Tangent.Q3
