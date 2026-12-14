/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0State81
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def box81 : Fin 2 → JetChecker.Box := ![![⟨(-87894925419 : ℚ) / 1152921504606846976, (87894924783 : ℚ) / 1152921504606846976⟩, ⟨(-19516860757 : ℚ) / 576460752303423488, (19516860751 : ℚ) / 576460752303423488⟩, ⟨(-64327827977 : ℚ) / 1152921504606846976, (16081956997 : ℚ) / 288230376151711744⟩], ![⟨(-191630095689 : ℚ) / 288230376151711744, (766520382449 : ℚ) / 1152921504606846976⟩, ⟨(-159459805243 : ℚ) / 576460752303423488, (318919610493 : ℚ) / 1152921504606846976⟩, ⟨(-524146541459 : ℚ) / 1152921504606846976, (262073270711 : ℚ) / 576460752303423488⟩]]

def state81 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q0.state81, box81⟩

end ABCFlow.Leg4Tangent.Q0
