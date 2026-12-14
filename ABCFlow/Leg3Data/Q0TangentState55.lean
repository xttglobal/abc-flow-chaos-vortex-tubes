/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0State55
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def box55 : Fin 2 → JetChecker.Box := ![![⟨(-159575307 : ℚ) / 144115188075855872, (1276602133 : ℚ) / 1152921504606846976⟩, ⟨(-109816163 : ℚ) / 288230376151711744, (219632323 : ℚ) / 576460752303423488⟩, ⟨(-357216721 : ℚ) / 1152921504606846976, (178608361 : ℚ) / 576460752303423488⟩], ![⟨(-5116098293 : ℚ) / 72057594037927936, (81857573793 : ℚ) / 1152921504606846976⟩, ⟨(-6014575767 : ℚ) / 1152921504606846976, (1503643945 : ℚ) / 288230376151711744⟩, ⟨(-2212932215 : ℚ) / 576460752303423488, (4425864431 : ℚ) / 1152921504606846976⟩]]

def state55 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q0.state55, box55⟩

end ABCFlow.Leg3Tangent.Q0
