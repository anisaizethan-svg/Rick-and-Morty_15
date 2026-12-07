// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'character_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CharacterEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CharacterEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CharacterEvent()';
}


}

/// @nodoc
class $CharacterEventCopyWith<$Res>  {
$CharacterEventCopyWith(CharacterEvent _, $Res Function(CharacterEvent) __);
}


/// Adds pattern-matching-related methods to [CharacterEvent].
extension CharacterEventPatterns on CharacterEvent {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Fetch value)?  fetch,TResult Function( _SearchChanged value)?  searchChanged,TResult Function( _DebouncedSearch value)?  debouncedSearch,TResult Function( _Refresh value)?  refresh,TResult Function( _NextPage value)?  nextPage,TResult Function( _Retry value)?  retry,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Fetch() when fetch != null:
return fetch(_that);case _SearchChanged() when searchChanged != null:
return searchChanged(_that);case _DebouncedSearch() when debouncedSearch != null:
return debouncedSearch(_that);case _Refresh() when refresh != null:
return refresh(_that);case _NextPage() when nextPage != null:
return nextPage(_that);case _Retry() when retry != null:
return retry(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Fetch value)  fetch,required TResult Function( _SearchChanged value)  searchChanged,required TResult Function( _DebouncedSearch value)  debouncedSearch,required TResult Function( _Refresh value)  refresh,required TResult Function( _NextPage value)  nextPage,required TResult Function( _Retry value)  retry,}){
final _that = this;
switch (_that) {
case _Fetch():
return fetch(_that);case _SearchChanged():
return searchChanged(_that);case _DebouncedSearch():
return debouncedSearch(_that);case _Refresh():
return refresh(_that);case _NextPage():
return nextPage(_that);case _Retry():
return retry(_that);}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Fetch value)?  fetch,TResult? Function( _SearchChanged value)?  searchChanged,TResult? Function( _DebouncedSearch value)?  debouncedSearch,TResult? Function( _Refresh value)?  refresh,TResult? Function( _NextPage value)?  nextPage,TResult? Function( _Retry value)?  retry,}){
final _that = this;
switch (_that) {
case _Fetch() when fetch != null:
return fetch(_that);case _SearchChanged() when searchChanged != null:
return searchChanged(_that);case _DebouncedSearch() when debouncedSearch != null:
return debouncedSearch(_that);case _Refresh() when refresh != null:
return refresh(_that);case _NextPage() when nextPage != null:
return nextPage(_that);case _Retry() when retry != null:
return retry(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String name,  int page)?  fetch,TResult Function( String name)?  searchChanged,TResult Function( String name,  int requestId)?  debouncedSearch,TResult Function()?  refresh,TResult Function()?  nextPage,TResult Function()?  retry,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Fetch() when fetch != null:
return fetch(_that.name,_that.page);case _SearchChanged() when searchChanged != null:
return searchChanged(_that.name);case _DebouncedSearch() when debouncedSearch != null:
return debouncedSearch(_that.name,_that.requestId);case _Refresh() when refresh != null:
return refresh();case _NextPage() when nextPage != null:
return nextPage();case _Retry() when retry != null:
return retry();case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String name,  int page)  fetch,required TResult Function( String name)  searchChanged,required TResult Function( String name,  int requestId)  debouncedSearch,required TResult Function()  refresh,required TResult Function()  nextPage,required TResult Function()  retry,}) {final _that = this;
switch (_that) {
case _Fetch():
return fetch(_that.name,_that.page);case _SearchChanged():
return searchChanged(_that.name);case _DebouncedSearch():
return debouncedSearch(_that.name,_that.requestId);case _Refresh():
return refresh();case _NextPage():
return nextPage();case _Retry():
return retry();}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String name,  int page)?  fetch,TResult? Function( String name)?  searchChanged,TResult? Function( String name,  int requestId)?  debouncedSearch,TResult? Function()?  refresh,TResult? Function()?  nextPage,TResult? Function()?  retry,}) {final _that = this;
switch (_that) {
case _Fetch() when fetch != null:
return fetch(_that.name,_that.page);case _SearchChanged() when searchChanged != null:
return searchChanged(_that.name);case _DebouncedSearch() when debouncedSearch != null:
return debouncedSearch(_that.name,_that.requestId);case _Refresh() when refresh != null:
return refresh();case _NextPage() when nextPage != null:
return nextPage();case _Retry() when retry != null:
return retry();case _:
  return null;

}
}

}

/// @nodoc


class _Fetch implements CharacterEvent {
  const _Fetch({required this.name, this.page = 1});
  

 final  String name;
@JsonKey() final  int page;

/// Create a copy of CharacterEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FetchCopyWith<_Fetch> get copyWith => __$FetchCopyWithImpl<_Fetch>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Fetch&&(identical(other.name, name) || other.name == name)&&(identical(other.page, page) || other.page == page));
}


@override
int get hashCode {
    return Object.hash(runtimeType,name,page);
}

@override
String toString() {
    return 'CharacterEvent.fetch(name: $name, page: $page)';
}


}

/// @nodoc
abstract mixin class _$FetchCopyWith<$Res> implements $CharacterEventCopyWith<$Res> {
  factory _$FetchCopyWith(_Fetch value, $Res Function(_Fetch) _then) = __$FetchCopyWithImpl;
@useResult
$Res call({
 String name, int page
});




}
/// @nodoc
class __$FetchCopyWithImpl<$Res>
    implements _$FetchCopyWith<$Res> {
  __$FetchCopyWithImpl(this._self, this._then);

  final _Fetch _self;
  final $Res Function(_Fetch) _then;

/// Create a copy of CharacterEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? name = null,Object? page = null,}) {
  return _then(_Fetch(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class _SearchChanged implements CharacterEvent {
  const _SearchChanged(this.name);
  

 final  String name;

/// Create a copy of CharacterEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SearchChangedCopyWith<_SearchChanged> get copyWith => __$SearchChangedCopyWithImpl<_SearchChanged>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SearchChanged&&(identical(other.name, name) || other.name == name));
}


@override
int get hashCode {
    return Object.hash(runtimeType,name);
}

@override
String toString() {
    return 'CharacterEvent.searchChanged(name: $name)';
}


}

/// @nodoc
abstract mixin class _$SearchChangedCopyWith<$Res> implements $CharacterEventCopyWith<$Res> {
  factory _$SearchChangedCopyWith(_SearchChanged value, $Res Function(_SearchChanged) _then) = __$SearchChangedCopyWithImpl;
@useResult
$Res call({
 String name
});




}
/// @nodoc
class __$SearchChangedCopyWithImpl<$Res>
    implements _$SearchChangedCopyWith<$Res> {
  __$SearchChangedCopyWithImpl(this._self, this._then);

  final _SearchChanged _self;
  final $Res Function(_SearchChanged) _then;

/// Create a copy of CharacterEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? name = null,}) {
  return _then(_SearchChanged(
null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _DebouncedSearch implements CharacterEvent {
  const _DebouncedSearch(this.name, this.requestId);
  

 final  String name;
 final  int requestId;

/// Create a copy of CharacterEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DebouncedSearchCopyWith<_DebouncedSearch> get copyWith => __$DebouncedSearchCopyWithImpl<_DebouncedSearch>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DebouncedSearch&&(identical(other.name, name) || other.name == name)&&(identical(other.requestId, requestId) || other.requestId == requestId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,name,requestId);
}

@override
String toString() {
    return 'CharacterEvent.debouncedSearch(name: $name, requestId: $requestId)';
}


}

/// @nodoc
abstract mixin class _$DebouncedSearchCopyWith<$Res> implements $CharacterEventCopyWith<$Res> {
  factory _$DebouncedSearchCopyWith(_DebouncedSearch value, $Res Function(_DebouncedSearch) _then) = __$DebouncedSearchCopyWithImpl;
@useResult
$Res call({
 String name, int requestId
});




}
/// @nodoc
class __$DebouncedSearchCopyWithImpl<$Res>
    implements _$DebouncedSearchCopyWith<$Res> {
  __$DebouncedSearchCopyWithImpl(this._self, this._then);

  final _DebouncedSearch _self;
  final $Res Function(_DebouncedSearch) _then;

/// Create a copy of CharacterEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? name = null,Object? requestId = null,}) {
  return _then(_DebouncedSearch(
null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,null == requestId ? _self.requestId : requestId // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class _Refresh implements CharacterEvent {
  const _Refresh();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Refresh);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CharacterEvent.refresh()';
}


}




/// @nodoc


class _NextPage implements CharacterEvent {
  const _NextPage();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NextPage);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CharacterEvent.nextPage()';
}


}




/// @nodoc


class _Retry implements CharacterEvent {
  const _Retry();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Retry);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CharacterEvent.retry()';
}


}




/// @nodoc
mixin _$CharacterState {

 String get query;
/// Create a copy of CharacterState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CharacterStateCopyWith<CharacterState> get copyWith => _$CharacterStateCopyWithImpl<CharacterState>(this as CharacterState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CharacterState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CharacterState&&(identical(other.query, _this.query) || other.query == _this.query));
}


@override
int get hashCode {
  final _this = this as CharacterState;
  return Object.hash(runtimeType,_this.query);
}

@override
String toString() {
  final _this = this as CharacterState;
  return 'CharacterState(query: ${_this.query})';
}


}

/// @nodoc
abstract mixin class $CharacterStateCopyWith<$Res>  {
  factory $CharacterStateCopyWith(CharacterState value, $Res Function(CharacterState) _then) = _$CharacterStateCopyWithImpl;
@useResult
$Res call({
 String query
});




}
/// @nodoc
class _$CharacterStateCopyWithImpl<$Res>
    implements $CharacterStateCopyWith<$Res> {
  _$CharacterStateCopyWithImpl(this._self, this._then);

  final CharacterState _self;
  final $Res Function(CharacterState) _then;

/// Create a copy of CharacterState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? query = null,}) {
  return _then(_self.copyWith(
query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [CharacterState].
extension CharacterStatePatterns on CharacterState {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( CharacterInitial value)?  initial,TResult Function( CharacterLoading value)?  loading,TResult Function( CharacterLoaded value)?  loaded,TResult Function( CharacterRefreshing value)?  refreshing,TResult Function( CharacterPaginating value)?  paginating,TResult Function( CharacterEmpty value)?  empty,TResult Function( CharacterError value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case CharacterInitial() when initial != null:
return initial(_that);case CharacterLoading() when loading != null:
return loading(_that);case CharacterLoaded() when loaded != null:
return loaded(_that);case CharacterRefreshing() when refreshing != null:
return refreshing(_that);case CharacterPaginating() when paginating != null:
return paginating(_that);case CharacterEmpty() when empty != null:
return empty(_that);case CharacterError() when error != null:
return error(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( CharacterInitial value)  initial,required TResult Function( CharacterLoading value)  loading,required TResult Function( CharacterLoaded value)  loaded,required TResult Function( CharacterRefreshing value)  refreshing,required TResult Function( CharacterPaginating value)  paginating,required TResult Function( CharacterEmpty value)  empty,required TResult Function( CharacterError value)  error,}){
final _that = this;
switch (_that) {
case CharacterInitial():
return initial(_that);case CharacterLoading():
return loading(_that);case CharacterLoaded():
return loaded(_that);case CharacterRefreshing():
return refreshing(_that);case CharacterPaginating():
return paginating(_that);case CharacterEmpty():
return empty(_that);case CharacterError():
return error(_that);}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( CharacterInitial value)?  initial,TResult? Function( CharacterLoading value)?  loading,TResult? Function( CharacterLoaded value)?  loaded,TResult? Function( CharacterRefreshing value)?  refreshing,TResult? Function( CharacterPaginating value)?  paginating,TResult? Function( CharacterEmpty value)?  empty,TResult? Function( CharacterError value)?  error,}){
final _that = this;
switch (_that) {
case CharacterInitial() when initial != null:
return initial(_that);case CharacterLoading() when loading != null:
return loading(_that);case CharacterLoaded() when loaded != null:
return loaded(_that);case CharacterRefreshing() when refreshing != null:
return refreshing(_that);case CharacterPaginating() when paginating != null:
return paginating(_that);case CharacterEmpty() when empty != null:
return empty(_that);case CharacterError() when error != null:
return error(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String query)?  initial,TResult Function( String query)?  loading,TResult Function( String query,  List<Character> characters,  int? nextPage,  String? pageError)?  loaded,TResult Function( String query,  List<Character> characters)?  refreshing,TResult Function( String query,  List<Character> characters)?  paginating,TResult Function( String query)?  empty,TResult Function( String query,  String message)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case CharacterInitial() when initial != null:
return initial(_that.query);case CharacterLoading() when loading != null:
return loading(_that.query);case CharacterLoaded() when loaded != null:
return loaded(_that.query,_that.characters,_that.nextPage,_that.pageError);case CharacterRefreshing() when refreshing != null:
return refreshing(_that.query,_that.characters);case CharacterPaginating() when paginating != null:
return paginating(_that.query,_that.characters);case CharacterEmpty() when empty != null:
return empty(_that.query);case CharacterError() when error != null:
return error(_that.query,_that.message);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String query)  initial,required TResult Function( String query)  loading,required TResult Function( String query,  List<Character> characters,  int? nextPage,  String? pageError)  loaded,required TResult Function( String query,  List<Character> characters)  refreshing,required TResult Function( String query,  List<Character> characters)  paginating,required TResult Function( String query)  empty,required TResult Function( String query,  String message)  error,}) {final _that = this;
switch (_that) {
case CharacterInitial():
return initial(_that.query);case CharacterLoading():
return loading(_that.query);case CharacterLoaded():
return loaded(_that.query,_that.characters,_that.nextPage,_that.pageError);case CharacterRefreshing():
return refreshing(_that.query,_that.characters);case CharacterPaginating():
return paginating(_that.query,_that.characters);case CharacterEmpty():
return empty(_that.query);case CharacterError():
return error(_that.query,_that.message);}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String query)?  initial,TResult? Function( String query)?  loading,TResult? Function( String query,  List<Character> characters,  int? nextPage,  String? pageError)?  loaded,TResult? Function( String query,  List<Character> characters)?  refreshing,TResult? Function( String query,  List<Character> characters)?  paginating,TResult? Function( String query)?  empty,TResult? Function( String query,  String message)?  error,}) {final _that = this;
switch (_that) {
case CharacterInitial() when initial != null:
return initial(_that.query);case CharacterLoading() when loading != null:
return loading(_that.query);case CharacterLoaded() when loaded != null:
return loaded(_that.query,_that.characters,_that.nextPage,_that.pageError);case CharacterRefreshing() when refreshing != null:
return refreshing(_that.query,_that.characters);case CharacterPaginating() when paginating != null:
return paginating(_that.query,_that.characters);case CharacterEmpty() when empty != null:
return empty(_that.query);case CharacterError() when error != null:
return error(_that.query,_that.message);case _:
  return null;

}
}

}

/// @nodoc


class CharacterInitial implements CharacterState {
  const CharacterInitial({this.query = ''});
  

@override@JsonKey() final  String query;

/// Create a copy of CharacterState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CharacterInitialCopyWith<CharacterInitial> get copyWith => _$CharacterInitialCopyWithImpl<CharacterInitial>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CharacterInitial&&(identical(other.query, query) || other.query == query));
}


@override
int get hashCode {
    return Object.hash(runtimeType,query);
}

@override
String toString() {
    return 'CharacterState.initial(query: $query)';
}


}

/// @nodoc
abstract mixin class $CharacterInitialCopyWith<$Res> implements $CharacterStateCopyWith<$Res> {
  factory $CharacterInitialCopyWith(CharacterInitial value, $Res Function(CharacterInitial) _then) = _$CharacterInitialCopyWithImpl;
@override @useResult
$Res call({
 String query
});




}
/// @nodoc
class _$CharacterInitialCopyWithImpl<$Res>
    implements $CharacterInitialCopyWith<$Res> {
  _$CharacterInitialCopyWithImpl(this._self, this._then);

  final CharacterInitial _self;
  final $Res Function(CharacterInitial) _then;

/// Create a copy of CharacterState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? query = null,}) {
  return _then(CharacterInitial(
query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class CharacterLoading implements CharacterState {
  const CharacterLoading({required this.query});
  

@override final  String query;

/// Create a copy of CharacterState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CharacterLoadingCopyWith<CharacterLoading> get copyWith => _$CharacterLoadingCopyWithImpl<CharacterLoading>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CharacterLoading&&(identical(other.query, query) || other.query == query));
}


@override
int get hashCode {
    return Object.hash(runtimeType,query);
}

@override
String toString() {
    return 'CharacterState.loading(query: $query)';
}


}

/// @nodoc
abstract mixin class $CharacterLoadingCopyWith<$Res> implements $CharacterStateCopyWith<$Res> {
  factory $CharacterLoadingCopyWith(CharacterLoading value, $Res Function(CharacterLoading) _then) = _$CharacterLoadingCopyWithImpl;
@override @useResult
$Res call({
 String query
});




}
/// @nodoc
class _$CharacterLoadingCopyWithImpl<$Res>
    implements $CharacterLoadingCopyWith<$Res> {
  _$CharacterLoadingCopyWithImpl(this._self, this._then);

  final CharacterLoading _self;
  final $Res Function(CharacterLoading) _then;

/// Create a copy of CharacterState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? query = null,}) {
  return _then(CharacterLoading(
query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class CharacterLoaded implements CharacterState {
  const CharacterLoaded({required this.query, required  List<Character> characters, required this.nextPage, this.pageError}): _characters = characters;
  

@override final  String query;
 final  List<Character> _characters;
 List<Character> get characters {
  if (_characters is EqualUnmodifiableListView) return _characters;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_characters);
}

 final  int? nextPage;
 final  String? pageError;

/// Create a copy of CharacterState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CharacterLoadedCopyWith<CharacterLoaded> get copyWith => _$CharacterLoadedCopyWithImpl<CharacterLoaded>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CharacterLoaded&&(identical(other.query, query) || other.query == query)&&const DeepCollectionEquality().equals(other.characters, _characters)&&(identical(other.nextPage, nextPage) || other.nextPage == nextPage)&&(identical(other.pageError, pageError) || other.pageError == pageError));
}


@override
int get hashCode {
    return Object.hash(runtimeType,query,const DeepCollectionEquality().hash(_characters),nextPage,pageError);
}

@override
String toString() {
    return 'CharacterState.loaded(query: $query, characters: $characters, nextPage: $nextPage, pageError: $pageError)';
}


}

/// @nodoc
abstract mixin class $CharacterLoadedCopyWith<$Res> implements $CharacterStateCopyWith<$Res> {
  factory $CharacterLoadedCopyWith(CharacterLoaded value, $Res Function(CharacterLoaded) _then) = _$CharacterLoadedCopyWithImpl;
@override @useResult
$Res call({
 String query, List<Character> characters, int? nextPage, String? pageError
});




}
/// @nodoc
class _$CharacterLoadedCopyWithImpl<$Res>
    implements $CharacterLoadedCopyWith<$Res> {
  _$CharacterLoadedCopyWithImpl(this._self, this._then);

  final CharacterLoaded _self;
  final $Res Function(CharacterLoaded) _then;

/// Create a copy of CharacterState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? query = null,Object? characters = null,Object? nextPage = freezed,Object? pageError = freezed,}) {
  return _then(CharacterLoaded(
query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,characters: null == characters ? _self._characters : characters // ignore: cast_nullable_to_non_nullable
as List<Character>,nextPage: freezed == nextPage ? _self.nextPage : nextPage // ignore: cast_nullable_to_non_nullable
as int?,pageError: freezed == pageError ? _self.pageError : pageError // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc


class CharacterRefreshing implements CharacterState {
  const CharacterRefreshing({required this.query, required  List<Character> characters}): _characters = characters;
  

@override final  String query;
 final  List<Character> _characters;
 List<Character> get characters {
  if (_characters is EqualUnmodifiableListView) return _characters;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_characters);
}


/// Create a copy of CharacterState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CharacterRefreshingCopyWith<CharacterRefreshing> get copyWith => _$CharacterRefreshingCopyWithImpl<CharacterRefreshing>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CharacterRefreshing&&(identical(other.query, query) || other.query == query)&&const DeepCollectionEquality().equals(other.characters, _characters));
}


@override
int get hashCode {
    return Object.hash(runtimeType,query,const DeepCollectionEquality().hash(_characters));
}

@override
String toString() {
    return 'CharacterState.refreshing(query: $query, characters: $characters)';
}


}

/// @nodoc
abstract mixin class $CharacterRefreshingCopyWith<$Res> implements $CharacterStateCopyWith<$Res> {
  factory $CharacterRefreshingCopyWith(CharacterRefreshing value, $Res Function(CharacterRefreshing) _then) = _$CharacterRefreshingCopyWithImpl;
@override @useResult
$Res call({
 String query, List<Character> characters
});




}
/// @nodoc
class _$CharacterRefreshingCopyWithImpl<$Res>
    implements $CharacterRefreshingCopyWith<$Res> {
  _$CharacterRefreshingCopyWithImpl(this._self, this._then);

  final CharacterRefreshing _self;
  final $Res Function(CharacterRefreshing) _then;

/// Create a copy of CharacterState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? query = null,Object? characters = null,}) {
  return _then(CharacterRefreshing(
query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,characters: null == characters ? _self._characters : characters // ignore: cast_nullable_to_non_nullable
as List<Character>,
  ));
}


}

/// @nodoc


class CharacterPaginating implements CharacterState {
  const CharacterPaginating({required this.query, required  List<Character> characters}): _characters = characters;
  

@override final  String query;
 final  List<Character> _characters;
 List<Character> get characters {
  if (_characters is EqualUnmodifiableListView) return _characters;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_characters);
}


/// Create a copy of CharacterState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CharacterPaginatingCopyWith<CharacterPaginating> get copyWith => _$CharacterPaginatingCopyWithImpl<CharacterPaginating>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CharacterPaginating&&(identical(other.query, query) || other.query == query)&&const DeepCollectionEquality().equals(other.characters, _characters));
}


@override
int get hashCode {
    return Object.hash(runtimeType,query,const DeepCollectionEquality().hash(_characters));
}

@override
String toString() {
    return 'CharacterState.paginating(query: $query, characters: $characters)';
}


}

/// @nodoc
abstract mixin class $CharacterPaginatingCopyWith<$Res> implements $CharacterStateCopyWith<$Res> {
  factory $CharacterPaginatingCopyWith(CharacterPaginating value, $Res Function(CharacterPaginating) _then) = _$CharacterPaginatingCopyWithImpl;
@override @useResult
$Res call({
 String query, List<Character> characters
});




}
/// @nodoc
class _$CharacterPaginatingCopyWithImpl<$Res>
    implements $CharacterPaginatingCopyWith<$Res> {
  _$CharacterPaginatingCopyWithImpl(this._self, this._then);

  final CharacterPaginating _self;
  final $Res Function(CharacterPaginating) _then;

/// Create a copy of CharacterState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? query = null,Object? characters = null,}) {
  return _then(CharacterPaginating(
query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,characters: null == characters ? _self._characters : characters // ignore: cast_nullable_to_non_nullable
as List<Character>,
  ));
}


}

/// @nodoc


class CharacterEmpty implements CharacterState {
  const CharacterEmpty({required this.query});
  

@override final  String query;

/// Create a copy of CharacterState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CharacterEmptyCopyWith<CharacterEmpty> get copyWith => _$CharacterEmptyCopyWithImpl<CharacterEmpty>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CharacterEmpty&&(identical(other.query, query) || other.query == query));
}


@override
int get hashCode {
    return Object.hash(runtimeType,query);
}

@override
String toString() {
    return 'CharacterState.empty(query: $query)';
}


}

/// @nodoc
abstract mixin class $CharacterEmptyCopyWith<$Res> implements $CharacterStateCopyWith<$Res> {
  factory $CharacterEmptyCopyWith(CharacterEmpty value, $Res Function(CharacterEmpty) _then) = _$CharacterEmptyCopyWithImpl;
@override @useResult
$Res call({
 String query
});




}
/// @nodoc
class _$CharacterEmptyCopyWithImpl<$Res>
    implements $CharacterEmptyCopyWith<$Res> {
  _$CharacterEmptyCopyWithImpl(this._self, this._then);

  final CharacterEmpty _self;
  final $Res Function(CharacterEmpty) _then;

/// Create a copy of CharacterState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? query = null,}) {
  return _then(CharacterEmpty(
query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class CharacterError implements CharacterState {
  const CharacterError({required this.query, required this.message});
  

@override final  String query;
 final  String message;

/// Create a copy of CharacterState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CharacterErrorCopyWith<CharacterError> get copyWith => _$CharacterErrorCopyWithImpl<CharacterError>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CharacterError&&(identical(other.query, query) || other.query == query)&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode {
    return Object.hash(runtimeType,query,message);
}

@override
String toString() {
    return 'CharacterState.error(query: $query, message: $message)';
}


}

/// @nodoc
abstract mixin class $CharacterErrorCopyWith<$Res> implements $CharacterStateCopyWith<$Res> {
  factory $CharacterErrorCopyWith(CharacterError value, $Res Function(CharacterError) _then) = _$CharacterErrorCopyWithImpl;
@override @useResult
$Res call({
 String query, String message
});




}
/// @nodoc
class _$CharacterErrorCopyWithImpl<$Res>
    implements $CharacterErrorCopyWith<$Res> {
  _$CharacterErrorCopyWithImpl(this._self, this._then);

  final CharacterError _self;
  final $Res Function(CharacterError) _then;

/// Create a copy of CharacterState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? query = null,Object? message = null,}) {
  return _then(CharacterError(
query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
