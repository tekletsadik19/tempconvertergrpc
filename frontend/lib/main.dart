import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:grpc/grpc_web.dart';
import 'gen/temperature.pbgrpc.dart';

void main() {
  runApp(const TempConvApp());
}

class TempConvApp extends StatelessWidget {
  const TempConvApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Temp Converter (gRPC)',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        textTheme: GoogleFonts.outfitTextTheme(ThemeData.dark().textTheme),
        scaffoldBackgroundColor: Colors.transparent,
      ),
      home: const TempConvPage(),
    );
  }
}

class TempConvPage extends StatefulWidget {
  const TempConvPage({super.key});
  @override
  State<TempConvPage> createState() => _TempConvPageState();
}

class _TempConvPageState extends State<TempConvPage>
    with SingleTickerProviderStateMixin {
  final _controller = TextEditingController();
  String _result = '';
  String _error = '';
  bool _isLoading = false;

  // Custom animation controller for the background
  late final AnimationController _bgAnimController = AnimationController(
    duration: const Duration(seconds: 8),
    vsync: this,
  )..repeat(reverse: true);

  late final TemperatureServiceClient _client = TemperatureServiceClient(
    GrpcWebClientChannel.xhr(Uri.parse('http://136.116.157.32:8080')),
  );

  @override
  void dispose() {
    _bgAnimController.dispose();
    _controller.dispose();
    super.dispose();
  }

  Future<void> _convert(bool c2f) async {
    final raw = double.tryParse(_controller.text);
    if (raw == null) {
      setState(() {
        _error = 'Invalid number';
        _result = '';
      });
      return;
    }

    setState(() {
      _isLoading = true;
      _error = '';
    });

    try {
      final req = TempRequest()..value = raw;
      final resp = c2f
          ? await _client.celsiusToFahrenheit(req)
          : await _client.fahrenheitToCelsius(req);

      // Short delay for visual polish
      await Future.delayed(const Duration(milliseconds: 250));

      if (mounted) {
        setState(() {
          final symbolIn = c2f ? '°C' : '°F';
          final symbolOut = c2f ? '°F' : '°C';

          // Compact result format
          _result =
              '${resp.input.toStringAsFixed(1)}$symbolIn  =  ${resp.output.toStringAsFixed(1)}$symbolOut';
          _isLoading = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _error = 'Connection failed';
          _result = '';
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _bgAnimController,
      builder: (context, child) {
        return Scaffold(
          body: Container(
            width: double.infinity,
            height: double.infinity,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color.lerp(
                    const Color(0xFF0F172A),
                    const Color(0xFF2E1065),
                    _bgAnimController.value,
                  )!,
                  Color.lerp(
                    const Color(0xFF1E1B4B),
                    const Color(0xFF020617),
                    _bgAnimController.value,
                  )!,
                ],
              ),
            ),
            child: child,
          ),
        );
      },
      child: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 380),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(24),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 30, sigmaY: 30),
                  child: Container(
                    padding: const EdgeInsets.all(32),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.04),
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(
                        color: Colors.white.withOpacity(0.08),
                        width: 1,
                      ),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // Compact Header
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(
                              Icons.blur_linear_rounded,
                              color: Color(0xFFA78BFA),
                              size: 28,
                            ),
                            const SizedBox(width: 12),
                            Text(
                              'gRPC Converter',
                              style: GoogleFonts.outfit(
                                fontSize: 20,
                                fontWeight: FontWeight.w600,
                                color: const Color(0xFFE2E8F0),
                                letterSpacing: 0.5,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 32),

                        // Input Field (Super Flat & Minimal)
                        Container(
                          decoration: BoxDecoration(
                            color: Colors.black.withOpacity(0.25),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 8,
                          ),
                          child: TextField(
                            controller: _controller,
                            style: GoogleFonts.outfit(
                              fontSize: 48,
                              fontWeight: FontWeight.w300,
                              color: Colors.white,
                            ),
                            textAlign: TextAlign.center,
                            keyboardType: const TextInputType.numberWithOptions(
                              decimal: true,
                              signed: true,
                            ),
                            decoration: InputDecoration(
                              border: InputBorder.none,
                              hintText: '0.0',
                              hintStyle: TextStyle(
                                color: Colors.white.withOpacity(0.1),
                              ),
                              isDense: true,
                            ),
                          ),
                        ),

                        const SizedBox(height: 24),

                        // Action Buttons (Flat Pills)
                        Row(
                          children: [
                            Expanded(
                              child: _FlatButton(
                                label: '°C → °F',
                                onPressed: _isLoading
                                    ? null
                                    : () => _convert(true),
                                color: const Color(0xFFA855F7), // Purple
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: _FlatButton(
                                label: '°F → °C',
                                onPressed: _isLoading
                                    ? null
                                    : () => _convert(false),
                                color: const Color(0xFF3B82F6), // Blue
                              ),
                            ),
                          ],
                        ),

                        // Results Area
                        AnimatedContainer(
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.easeIn,
                          height:
                              _result.isNotEmpty ||
                                  _error.isNotEmpty ||
                                  _isLoading
                              ? 76
                              : 0,
                          margin: EdgeInsets.only(
                            top:
                                _result.isNotEmpty ||
                                    _error.isNotEmpty ||
                                    _isLoading
                                ? 24
                                : 0,
                          ),
                          decoration: BoxDecoration(
                            color: _error.isNotEmpty
                                ? Colors.redAccent.withOpacity(0.1)
                                : Colors.white.withOpacity(0.05),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          alignment: Alignment.center,
                          child: SingleChildScrollView(
                            physics: const NeverScrollableScrollPhysics(),
                            child: _isLoading
                                ? const SizedBox(
                                    height: 24,
                                    width: 24,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                      color: Color(0xFFA78BFA),
                                    ),
                                  )
                                : _error.isNotEmpty
                                ? Text(
                                    _error,
                                    style: GoogleFonts.outfit(
                                      color: const Color(0xFFFDA4AF),
                                      fontWeight: FontWeight.w500,
                                    ),
                                  )
                                : Text(
                                    _result,
                                    style: GoogleFonts.outfit(
                                      fontSize: 24,
                                      fontWeight: FontWeight.w600,
                                      color: const Color(0xFF6EE7B7),
                                      letterSpacing: -0.5,
                                    ),
                                  ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _FlatButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final Color color;

  const _FlatButton({
    required this.label,
    required this.onPressed,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(14),
        child: Ink(
          decoration: BoxDecoration(
            color: color.withOpacity(0.12),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: color.withOpacity(0.25), width: 1),
          ),
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 16),
            alignment: Alignment.center,
            child: Text(
              label,
              style: GoogleFonts.outfit(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: color.withOpacity(0.95),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
