/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2State112
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def box112 : Fin 2 → JetChecker.Box := ![![⟨(-308486751499 : ℚ) / 1152921504606846976, (308486750439 : ℚ) / 1152921504606846976⟩, ⟨(-47386577815 : ℚ) / 144115188075855872, (379092622511 : ℚ) / 1152921504606846976⟩, ⟨(-156496770425 : ℚ) / 576460752303423488, (39124192607 : ℚ) / 144115188075855872⟩], ![⟨(-1282413970645 : ℚ) / 576460752303423488, (2564827941407 : ℚ) / 1152921504606846976⟩, ⟨(-1423451749219 : ℚ) / 576460752303423488, (44482867163 : ℚ) / 18014398509481984⟩, ⟨(-568784930771 : ℚ) / 288230376151711744, (568784930771 : ℚ) / 288230376151711744⟩]]

def state112 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q2.state112, box112⟩

end ABCFlow.Leg3Tangent.Q2
