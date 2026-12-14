/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2State61
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def box61 : Fin 2 → JetChecker.Box := ![![⟨(-2655659917 : ℚ) / 576460752303423488, (663914995 : ℚ) / 144115188075855872⟩, ⟨(-340281407 : ℚ) / 144115188075855872, (2722251255 : ℚ) / 1152921504606846976⟩, ⟨(-2823017197 : ℚ) / 1152921504606846976, (2823017197 : ℚ) / 1152921504606846976⟩], ![⟨(-24132341737 : ℚ) / 144115188075855872, (193058734225 : ℚ) / 1152921504606846976⟩, ⟨(-13793344023 : ℚ) / 576460752303423488, (27586688045 : ℚ) / 1152921504606846976⟩, ⟨(-28135316673 : ℚ) / 1152921504606846976, (439614323 : ℚ) / 18014398509481984⟩]]

def state61 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q2.state61, box61⟩

end ABCFlow.Leg4Tangent.Q2
