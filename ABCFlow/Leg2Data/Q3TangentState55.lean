/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3State55
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def box55 : Fin 2 → JetChecker.Box := ![![⟨(-699510765 : ℚ) / 576460752303423488, (349755381 : ℚ) / 288230376151711744⟩, ⟨(-490713391 : ℚ) / 1152921504606846976, (245356697 : ℚ) / 576460752303423488⟩, ⟨(-198920365 : ℚ) / 576460752303423488, (49730091 : ℚ) / 144115188075855872⟩], ![⟨(-41193086541 : ℚ) / 576460752303423488, (82386172207 : ℚ) / 1152921504606846976⟩, ⟨(-393210131 : ℚ) / 72057594037927936, (3145681045 : ℚ) / 576460752303423488⟩, ⟨(-4631007087 : ℚ) / 1152921504606846976, (2315503543 : ℚ) / 576460752303423488⟩]]

def state55 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q3.state55, box55⟩

end ABCFlow.Leg2Tangent.Q3
