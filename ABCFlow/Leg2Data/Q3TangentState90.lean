/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3State90
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def box90 : Fin 2 → JetChecker.Box := ![![⟨(-11688139013 : ℚ) / 36028797018963968, (23376278027 : ℚ) / 72057594037927936⟩, ⟨(-17137796349 : ℚ) / 288230376151711744, (34275592697 : ℚ) / 576460752303423488⟩, ⟨(-40653408431 : ℚ) / 1152921504606846976, (2540838027 : ℚ) / 72057594037927936⟩], ![⟨(-1641055179681 : ℚ) / 576460752303423488, (410263794705 : ℚ) / 144115188075855872⟩, ⟨(-574223602603 : ℚ) / 1152921504606846976, (574223602613 : ℚ) / 1152921504606846976⟩, ⟨(-169745696777 : ℚ) / 576460752303423488, (339491393547 : ℚ) / 1152921504606846976⟩]]

def state90 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q3.state90, box90⟩

end ABCFlow.Leg2Tangent.Q3
