# Debouncer & Throttler

[![Version](https://img.shields.io/pub/v/debouncer_throttler.svg)](https://pub.dev/packages/debouncer_throttler) ![GitHub license](https://img.shields.io/badge/license-BSD3-blue.svg?style=flat)

### A simple package that provides debouncing and throttling functionalities.

## Usage

`Debouncer` can be used to debounce any function calls for a given duration. (Execute only after given time has passed without consequent calls.)

`Throttler` can be used to throttle any function calls for a given duration. (Execute immediately and block consequent calls until given time has passed.)

```dart
Future<void> main() async {
  final debouncer = Debouncer(duration: const Duration(milliseconds: 100));
  final throttler = Throttler(duration: const Duration(milliseconds: 100));

  debouncer.run(() {
    print('debounced call not executed');
  });

  debouncer.run(() {
    print('second debounced call executed');
  });

  throttler.run(() {
    print('throttled call executed');
  });

  throttler.run(() {
    print('second throttled call not executed');
  });

  await Future.delayed(const Duration(milliseconds: 150));
}
```

## License

```
Copyright 2026 Norbert Csörgő

Redistribution and use in source and binary forms, with or without modification, are permitted provided that the following conditions are met:

1. Redistributions of source code must retain the above copyright notice, this list of conditions and the following disclaimer.

2. Redistributions in binary form must reproduce the above copyright notice, this list of conditions and the following disclaimer in the documentation and/or other materials provided with the distribution.

3. Neither the name of the copyright holder nor the names of its contributors may be used to endorse or promote products derived from this software without specific prior written permission.

THIS SOFTWARE IS PROVIDED BY THE COPYRIGHT HOLDERS AND CONTRIBUTORS “AS IS” AND ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE ARE DISCLAIMED. IN NO EVENT SHALL THE COPYRIGHT HOLDER OR CONTRIBUTORS BE LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR CONSEQUENTIAL DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF SUBSTITUTE GOODS OR SERVICES; LOSS OF USE, DATA, OR PROFITS; OR BUSINESS INTERRUPTION) HOWEVER CAUSED AND ON ANY THEORY OF LIABILITY, WHETHER IN CONTRACT, STRICT LIABILITY, OR TORT (INCLUDING NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY OUT OF THE USE OF THIS SOFTWARE, EVEN IF ADVISED OF THE POSSIBILITY OF SUCH DAMAGE.
```

## Support

If you found this package useful, consider supporting the creation of many more to come:

- [Buy me a coffee](https://buymeacoffee.com/norbertcsorgo.me)
- [Revolut](https://revolut.me/norber6psx)

Check out more of my work at [norbertcsorgo.me](https://norbertcsorgo.me/), or try [dartmonitor.dev](https://dartmonitor.dev/) to keep your dependencies in check.
