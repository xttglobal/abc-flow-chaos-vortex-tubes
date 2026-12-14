/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.M0QuadraticData.State24
import ABCFlow.RectangleTrace

set_option autoImplicit false

namespace ABCFlow.M0QuadraticTangentTrace

def box24 : Fin 2 → JetChecker.Box := ![![⟨(-18093019 : ℚ) / 1152921504606846976, (18093015 : ℚ) / 1152921504606846976⟩, ⟨(-57037 : ℚ) / 4503599627370496, (1825183 : ℚ) / 144115188075855872⟩, ⟨(-2839815 : ℚ) / 1152921504606846976, (2839817 : ℚ) / 1152921504606846976⟩], ![⟨(-1181450259 : ℚ) / 288230376151711744, (4725801021 : ℚ) / 1152921504606846976⟩, ⟨(-3807658921 : ℚ) / 1152921504606846976, (3807658917 : ℚ) / 1152921504606846976⟩, ⟨(-672533467 : ℚ) / 1152921504606846976, (336266733 : ℚ) / 576460752303423488⟩]]

def state24 : QuadraticTangentState := ⟨M0QuadraticTrace.state24, box24⟩

end ABCFlow.M0QuadraticTangentTrace
