/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2State34
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def box34 : Fin 2 → JetChecker.Box := ![![⟨(-5241563 : ℚ) / 576460752303423488, (10483083 : ℚ) / 1152921504606846976⟩, ⟨(-1246235 : ℚ) / 288230376151711744, (4984917 : ℚ) / 1152921504606846976⟩, ⟨(-838069 : ℚ) / 576460752303423488, (1676137 : ℚ) / 1152921504606846976⟩], ![⟨(-2115464121 : ℚ) / 1152921504606846976, (2115464131 : ℚ) / 1152921504606846976⟩, ⟨(-217562115 : ℚ) / 288230376151711744, (435124227 : ℚ) / 576460752303423488⟩, ⟨(-97422747 : ℚ) / 576460752303423488, (194845497 : ℚ) / 1152921504606846976⟩]]

def state34 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q2.state34, box34⟩

end ABCFlow.Leg3Tangent.Q2
