
.. _program_listing_file_include_sgpl_morph_nop_out_modules.hpp:

Program Listing for File nop_out_modules.hpp
============================================

|exhale_lsh| :ref:`Return to documentation for file <file_include_sgpl_morph_nop_out_modules.hpp>` (``include/sgpl/morph/nop_out_modules.hpp``)

.. |exhale_lsh| unicode:: U+021B0 .. UPWARDS ARROW WITH TIP LEFTWARDS

.. code-block:: cpp

   #pragma once
   #ifndef SGPL_MORPH_NOP_OUT_MODULES_HPP_INCLUDE
   #define SGPL_MORPH_NOP_OUT_MODULES_HPP_INCLUDE
   
   #include <algorithm>
   #include <cassert>
   #include <vector>
   
   #include "../introspection/count_modules.hpp"
   #include "../introspection/make_module_mask.hpp"
   #include "../program/Program.hpp"
   
   #include "nop_out_instructions.hpp"
   
   namespace sgpl {
   
   template< typename Spec >
   sgpl::Program<Spec> nop_out_modules(
     sgpl::Program<Spec> program, const std::vector<char> modulewise_should_nop
   ) {
   
     assert(
       sgpl::count_modules<Spec>( program ) == modulewise_should_nop.size()
     );
   
     std::vector<char> instructionwise_should_nop( program.size(), false );
   
     const size_t num_modules = modulewise_should_nop.size();
     for (size_t module_idx{}; module_idx < num_modules; ++module_idx) {
   
       if ( modulewise_should_nop[ module_idx ] ) {
         const auto is_module_mask = sgpl::make_module_mask( program, module_idx );
         std::transform(
           std::begin( instructionwise_should_nop ),
           std::end( instructionwise_should_nop ),
           std::begin( is_module_mask ),
           std::begin( instructionwise_should_nop ),
           []( const bool should_nop, const bool is_module ){
             return should_nop || is_module;
           }
         );
       }
   
     }
   
     return sgpl::nop_out_instructions<Spec>(program, instructionwise_should_nop);
   
   }
   
   } // namespace sgpl
   
   #endif // #ifndef SGPL_MORPH_NOP_OUT_MODULES_HPP_INCLUDE
