# Batch language plugin — Windows batch scripts.
(plugin/define
  {:name "batch"
   :version "0.1.0"
   :description "Windows Batch language support for Magma"
   :author "MagmaIDE"
   :homepage "https://github.com/MagmaIDE/plugin-batch"
   :entry "main.janet"
   :languages ["batch"]
   :extensions {"batch" ["bat" "cmd"]}
   :capabilities [:editor-access]})
