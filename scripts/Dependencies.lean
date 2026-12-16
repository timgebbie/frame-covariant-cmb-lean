import Lean
import CMBLean

/- Read the terms in the imported, compiled project. Keep type references and
   value references separate. Include private and generated constants so that
   a chain of helper lemmas cannot hide a dependency between two exports. -/
open Lean

run_cmd do
  let env ← getEnv
  let mut project : NameSet := {}
  for modName in env.header.moduleNames, md in env.header.moduleData do
    if modName.toString.startsWith "CMBLean." then
      for n in md.constNames do
        project := project.insert n
  let mut rows : Array (String × String × Array String × Array String) := #[]
  for modName in env.header.moduleNames, md in env.header.moduleData do
    if modName.toString.startsWith "CMBLean." then
      for c in md.constants do
        let inType := c.type.getUsedConstants.filter (fun n => project.contains n)
        let inValue := match c.value? (allowOpaque := true) with
          | some e => e.getUsedConstants.filter (fun n => project.contains n)
          | none => #[]
        rows := rows.push (modName.toString, c.name.toString,
          inType.map (fun n => n.toString), inValue.map (fun n => n.toString))
  IO.FS.writeFile "evidence/compiled-references.json" (toJson rows).compress
