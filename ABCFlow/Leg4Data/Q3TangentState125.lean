/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3State125
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def box125 : Fin 2 → JetChecker.Box := ![![⟨(-1968894115323 : ℚ) / 576460752303423488, (3937788228157 : ℚ) / 1152921504606846976⟩, ⟨(-230249218153 : ℚ) / 288230376151711744, (460498436307 : ℚ) / 576460752303423488⟩, ⟨(-303434804245 : ℚ) / 1152921504606846976, (75858701061 : ℚ) / 288230376151711744⟩], ![⟨(-13446075687127 : ℚ) / 576460752303423488, (26892151375837 : ℚ) / 1152921504606846976⟩, ⟨(-6155075703193 : ℚ) / 1152921504606846976, (6155075703191 : ℚ) / 1152921504606846976⟩, ⟨(-1994189979555 : ℚ) / 1152921504606846976, (1994189979551 : ℚ) / 1152921504606846976⟩]]

def state125 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q3.state125, box125⟩

end ABCFlow.Leg4Tangent.Q3
