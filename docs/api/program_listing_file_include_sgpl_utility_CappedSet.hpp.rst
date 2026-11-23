
.. _program_listing_file_include_sgpl_utility_CappedSet.hpp:

Program Listing for File CappedSet.hpp
======================================

|exhale_lsh| :ref:`Return to documentation for file <file_include_sgpl_utility_CappedSet.hpp>` (``include/sgpl/utility/CappedSet.hpp``)

.. |exhale_lsh| unicode:: U+021B0 .. UPWARDS ARROW WITH TIP LEFTWARDS

.. code-block:: cpp

   #pragma once
   #ifndef SGPL_UTILITY_CAPPEDSET_HPP_INCLUDE
   #define SGPL_UTILITY_CAPPEDSET_HPP_INCLUDE
   
   #include <array>
   #include <cassert>
   #include <cstddef>
   #include <utility>
   
   namespace sgpl {
   
   // TODO: rename to CappedVector
   template<typename T, size_t N>
   class CappedSet {
   
     std::array<T, N> buffer;
   
     size_t size_{};
   
   public:
   
     T& operator[]( const size_t pos ) { return buffer[pos]; }
   
     const T& operator[]( const size_t pos ) const { return buffer[pos]; }
   
     bool try_push_back( const T& value ) {
       if ( !full() ) {
         push_back( value );
         return true;
       } else return false;
     }
   
     bool try_push_back( T&& value ) {
       if ( !full() ) {
         push_back( std::move( value ) );
         return true;
       } else return false;
     }
   
     void push_back( const T& value ) { buffer[size()] = value; ++size_; }
   
     void push_back( T&& value ) { buffer[size()] = std::move( value ); ++size_; }
   
     void push_back() { ++size_; }
   
     void clear() { size_ = 0; }
   
     size_t size() const { return size_; }
   
     constexpr size_t max_size() const { return N; }
   
     bool empty() const { return size(); }
   
     bool full() const { return size() == N; }
   
     void pop_back() { assert( size() ); --size_; }
   
     T& back() { assert( size() ); return operator[](size() - 1); };
   
     const T& back() const {
       assert( size() );
       return operator[](size() - 1);
     };
   
     T& front() { return buffer.front(); };
   
     const T& front()  const { return buffer.front(); };
   
     void erase( const size_t pos ) {
       operator[](pos) = std::move( back() );
       pop_back();
     }
   
     T* begin() { return &front(); }
   
     const T* begin() const { return &front(); }
   
     T* end() { return begin() + size(); }
   
     const T* end() const { return begin() + size(); }
   
     bool operator==(const CappedSet& other) const {
       return std::equal(
         begin(),
         end(),
         other.begin()
       );
     }
   
   };
   
   } // namespace sgpl
   
   #endif // #ifndef SGPL_UTILITY_CAPPEDSET_HPP_INCLUDE
