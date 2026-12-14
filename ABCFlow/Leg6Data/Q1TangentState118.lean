/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State118
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box118 : Fin 2 → JetChecker.Box := ![![⟨(-565017900973 : ℚ) / 1152921504606846976, (70627238121 : ℚ) / 144115188075855872⟩, ⟨(-12420246479 : ℚ) / 576460752303423488, (24840493119 : ℚ) / 1152921504606846976⟩, ⟨(-5341026543 : ℚ) / 1152921504606846976, (2670513271 : ℚ) / 576460752303423488⟩], ![⟨(-4555368499765 : ℚ) / 576460752303423488, (2277684248895 : ℚ) / 288230376151711744⟩, ⟨(-169704009905 : ℚ) / 576460752303423488, (169704009851 : ℚ) / 576460752303423488⟩, ⟨(-36844957089 : ℚ) / 1152921504606846976, (36844957087 : ℚ) / 1152921504606846976⟩]]

def state118 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state118, box118⟩

end ABCFlow.Leg6Tangent.Q1
