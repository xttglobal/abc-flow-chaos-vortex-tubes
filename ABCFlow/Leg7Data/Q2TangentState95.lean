/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2State95
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def box95 : Fin 2 → JetChecker.Box := ![![⟨(-456602137439 : ℚ) / 576460752303423488, (913204280293 : ℚ) / 1152921504606846976⟩, ⟨(-113403690203 : ℚ) / 1152921504606846976, (28350922551 : ℚ) / 288230376151711744⟩, ⟨(-38133792371 : ℚ) / 576460752303423488, (9533448093 : ℚ) / 144115188075855872⟩], ![⟨(-7224278540035 : ℚ) / 1152921504606846976, (7224278545787 : ℚ) / 1152921504606846976⟩, ⟨(-852955263641 : ℚ) / 1152921504606846976, (213238815905 : ℚ) / 288230376151711744⟩, ⟨(-567258033229 : ℚ) / 1152921504606846976, (141814508311 : ℚ) / 288230376151711744⟩]]

def state95 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q2.state95, box95⟩

end ABCFlow.Leg7Tangent.Q2
