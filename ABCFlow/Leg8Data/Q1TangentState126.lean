/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1State126
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def box126 : Fin 2 → JetChecker.Box := ![![⟨(-3046055947975 : ℚ) / 576460752303423488, (3046055948041 : ℚ) / 576460752303423488⟩, ⟨(-112420224543 : ℚ) / 144115188075855872, (3513132017 : ℚ) / 4503599627370496⟩, ⟨(-258786510869 : ℚ) / 1152921504606846976, (32348313859 : ℚ) / 144115188075855872⟩], ![⟨(-9212063869821 : ℚ) / 288230376151711744, (9212063870105 : ℚ) / 288230376151711744⟩, ⟨(-166727265345 : ℚ) / 36028797018963968, (2667636245527 : ℚ) / 576460752303423488⟩, ⟨(-755499217911 : ℚ) / 576460752303423488, (755499217917 : ℚ) / 576460752303423488⟩]]

def state126 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q1.state126, box126⟩

end ABCFlow.Leg8Tangent.Q1
