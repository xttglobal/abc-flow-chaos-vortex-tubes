/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1State86
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def box86 : Fin 2 → JetChecker.Box := ![![⟨(-195761320883 : ℚ) / 1152921504606846976, (97880660955 : ℚ) / 576460752303423488⟩, ⟨(-30610249429 : ℚ) / 576460752303423488, (7652562357 : ℚ) / 144115188075855872⟩, ⟨(-45357789119 : ℚ) / 1152921504606846976, (45357789123 : ℚ) / 1152921504606846976⟩], ![⟨(-919718508869 : ℚ) / 576460752303423488, (1839437018801 : ℚ) / 1152921504606846976⟩, ⟨(-273672819635 : ℚ) / 576460752303423488, (547345639271 : ℚ) / 1152921504606846976⟩, ⟨(-405097797005 : ℚ) / 1152921504606846976, (101274449251 : ℚ) / 288230376151711744⟩]]

def state86 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q1.state86, box86⟩

end ABCFlow.Leg3Tangent.Q1
