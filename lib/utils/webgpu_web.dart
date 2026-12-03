import 'dart:js_interop';
import 'dart:js_interop_unsafe';

bool get hasWebGpu {
  final navigator = globalContext.getProperty('navigator'.toJS) as JSObject?;
  return navigator != null && navigator.has('gpu');
}
