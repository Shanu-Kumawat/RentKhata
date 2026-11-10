// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'message_template.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MessageTemplate {

 int get id; TemplateType get templateType; String get name; String get body; bool get isDefault; DateTime get createdAt;
/// Create a copy of MessageTemplate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MessageTemplateCopyWith<MessageTemplate> get copyWith => _$MessageTemplateCopyWithImpl<MessageTemplate>(this as MessageTemplate, _$identity);

  /// Serializes this MessageTemplate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MessageTemplate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MessageTemplate&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.templateType, _this.templateType) || other.templateType == _this.templateType)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.body, _this.body) || other.body == _this.body)&&(identical(other.isDefault, _this.isDefault) || other.isDefault == _this.isDefault)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MessageTemplate;
  return Object.hash(runtimeType,_this.id,_this.templateType,_this.name,_this.body,_this.isDefault,_this.createdAt);
}

@override
String toString() {
  final _this = this as MessageTemplate;
  return 'MessageTemplate(id: ${_this.id}, templateType: ${_this.templateType}, name: ${_this.name}, body: ${_this.body}, isDefault: ${_this.isDefault}, createdAt: ${_this.createdAt})';
}


}

/// @nodoc
abstract mixin class $MessageTemplateCopyWith<$Res>  {
  factory $MessageTemplateCopyWith(MessageTemplate value, $Res Function(MessageTemplate) _then) = _$MessageTemplateCopyWithImpl;
@useResult
$Res call({
 int id, TemplateType templateType, String name, String body, bool isDefault, DateTime createdAt
});




}
/// @nodoc
class _$MessageTemplateCopyWithImpl<$Res>
    implements $MessageTemplateCopyWith<$Res> {
  _$MessageTemplateCopyWithImpl(this._self, this._then);

  final MessageTemplate _self;
  final $Res Function(MessageTemplate) _then;

/// Create a copy of MessageTemplate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? templateType = null,Object? name = null,Object? body = null,Object? isDefault = null,Object? createdAt = null,}) {
  return _then(MessageTemplate(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,templateType: null == templateType ? _self.templateType : templateType // ignore: cast_nullable_to_non_nullable
as TemplateType,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String,isDefault: null == isDefault ? _self.isDefault : isDefault // ignore: cast_nullable_to_non_nullable
as bool,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [MessageTemplate].
extension MessageTemplatePatterns on MessageTemplate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MessageTemplate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MessageTemplate() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MessageTemplate value)  $default,){
final _that = this;
switch (_that) {
case _MessageTemplate():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MessageTemplate value)?  $default,){
final _that = this;
switch (_that) {
case _MessageTemplate() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  TemplateType templateType,  String name,  String body,  bool isDefault,  DateTime createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MessageTemplate() when $default != null:
return $default(_that.id,_that.templateType,_that.name,_that.body,_that.isDefault,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  TemplateType templateType,  String name,  String body,  bool isDefault,  DateTime createdAt)  $default,) {final _that = this;
switch (_that) {
case _MessageTemplate():
return $default(_that.id,_that.templateType,_that.name,_that.body,_that.isDefault,_that.createdAt);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  TemplateType templateType,  String name,  String body,  bool isDefault,  DateTime createdAt)?  $default,) {final _that = this;
switch (_that) {
case _MessageTemplate() when $default != null:
return $default(_that.id,_that.templateType,_that.name,_that.body,_that.isDefault,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MessageTemplate extends MessageTemplate {
  const _MessageTemplate({required this.id, required this.templateType, required this.name, required this.body, this.isDefault = false, required this.createdAt}): super._();
  factory _MessageTemplate.fromJson(Map<String, dynamic> json) => _$MessageTemplateFromJson(json);

@override final  int id;
@override final  TemplateType templateType;
@override final  String name;
@override final  String body;
@override@JsonKey() final  bool isDefault;
@override final  DateTime createdAt;

/// Create a copy of MessageTemplate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MessageTemplateCopyWith<_MessageTemplate> get copyWith => __$MessageTemplateCopyWithImpl<_MessageTemplate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MessageTemplateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MessageTemplate&&(identical(other.id, id) || other.id == id)&&(identical(other.templateType, templateType) || other.templateType == templateType)&&(identical(other.name, name) || other.name == name)&&(identical(other.body, body) || other.body == body)&&(identical(other.isDefault, isDefault) || other.isDefault == isDefault)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,templateType,name,body,isDefault,createdAt);
}

@override
String toString() {
    return 'MessageTemplate(id: $id, templateType: $templateType, name: $name, body: $body, isDefault: $isDefault, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$MessageTemplateCopyWith<$Res> implements $MessageTemplateCopyWith<$Res> {
  factory _$MessageTemplateCopyWith(_MessageTemplate value, $Res Function(_MessageTemplate) _then) = __$MessageTemplateCopyWithImpl;
@override @useResult
$Res call({
 int id, TemplateType templateType, String name, String body, bool isDefault, DateTime createdAt
});




}
/// @nodoc
class __$MessageTemplateCopyWithImpl<$Res>
    implements _$MessageTemplateCopyWith<$Res> {
  __$MessageTemplateCopyWithImpl(this._self, this._then);

  final _MessageTemplate _self;
  final $Res Function(_MessageTemplate) _then;

/// Create a copy of MessageTemplate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? templateType = null,Object? name = null,Object? body = null,Object? isDefault = null,Object? createdAt = null,}) {
  return _then(_MessageTemplate(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,templateType: null == templateType ? _self.templateType : templateType // ignore: cast_nullable_to_non_nullable
as TemplateType,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String,isDefault: null == isDefault ? _self.isDefault : isDefault // ignore: cast_nullable_to_non_nullable
as bool,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
