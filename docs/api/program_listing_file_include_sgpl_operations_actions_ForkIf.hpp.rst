
.. _program_listing_file_include_sgpl_operations_actions_ForkIf.hpp:

Program Listing for File ForkIf.hpp
===================================

|exhale_lsh| :ref:`Return to documentation for file <file_include_sgpl_operations_actions_ForkIf.hpp>` (``include/sgpl/operations/actions/ForkIf.hpp``)

.. |exhale_lsh| unicode:: U+021B0 .. UPWARDS ARROW WITH TIP LEFTWARDS

.. code-block:: cpp

   #pragma once
   #ifndef SGPL_OPERATIONS_ACTIONS_FORKIF_HPP_INCLUDE
   #define SGPL_OPERATIONS_ACTIONS_FORKIF_HPP_INCLUDE
   
   #include <map>
   #include <set>
   #include <string>
   
   #include "../../../../third-party/conduit/include/uit_emp/tools/hash_namify.hpp"
   #include "../../../../third-party/conduit/include/uit_emp/tools/string_utils.hpp"
   
   #include "../../hardware/Core.hpp"
   #include "../../program/Instruction.hpp"
   #include "../../program/Program.hpp"
   
   namespace sgpl {
   
   struct ForkIf {
   
     template<typename Spec>
     static void run(
       sgpl::Core<Spec>& core,
       const sgpl::Instruction<Spec>& inst,
       const sgpl::Program<Spec>&,
       typename Spec::peripheral_t&
     ) noexcept {
       // TODO allow registers to be preserved during fork
       if ( core.registers[ inst.args[0] ] ) core.RequestFork( inst.tag );
     }
   
     static std::string name() { return "Fork If"; }
   
     static size_t prevalence() { return 1; }
   
     template<typename Spec>
     static auto descriptors( const sgpl::Instruction<Spec>& inst ) {
   
       using tag_t = typename Spec::tag_t;
   
       return std::map<std::string, std::string>{
         { "argument a", uit_emp::to_string( static_cast<int>( inst.args[0] ) ) },
         { "tag bits", uit_emp::to_string( inst.tag ) },
         { "tag moniker", uit_emp::hash_namify( std::hash< tag_t >{}( inst.tag ) ) },
         {"summary", "if a, submit fork request (processed when core terminates)"},
       };
     }
   
     template<typename Spec>
     static std::set<std::string> categories(const sgpl::Instruction<Spec>&) {
       return {
         "intrinsic",
         "global flow",
         "flow",
         "op",
       };
     }
   
   };
   
   } // namespace sgpl
   
   #endif // #ifndef SGPL_OPERATIONS_ACTIONS_FORKIF_HPP_INCLUDE
