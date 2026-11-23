
.. _program_listing_file_include_sgpl_algorithm_prev.hpp:

Program Listing for File prev.hpp
=================================

|exhale_lsh| :ref:`Return to documentation for file <file_include_sgpl_algorithm_prev.hpp>` (``include/sgpl/algorithm/prev.hpp``)

.. |exhale_lsh| unicode:: U+021B0 .. UPWARDS ARROW WITH TIP LEFTWARDS

.. code-block:: cpp

   #pragma once
   #ifndef SGPL_ALGORITHM_PREV_HPP_INCLUDE
   #define SGPL_ALGORITHM_PREV_HPP_INCLUDE
   
   #include <iterator>
   
   namespace sgpl {
   
   // see http://www.open-std.org/jtc1/sc22/wg21/docs/papers/2014/n4317.pdf
   template<typename InputIt>
   InputIt prev(
     InputIt it,
     InputIt bound,
     typename std::iterator_traits<InputIt>::difference_type n=1
   ) {
     return std::prev(
       it,
       std::min(
         std::distance( bound, it ),
         n
       )
     );
   }
   
   } // namespace sgpl
   
   #endif // #ifndef SGPL_ALGORITHM_PREV_HPP_INCLUDE
