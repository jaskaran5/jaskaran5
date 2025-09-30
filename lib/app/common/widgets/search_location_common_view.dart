// import 'dart:async';
// import 'package:Gate01/app/data/values/constants.dart';
// import 'package:flutter/material.dart';
// import 'package:Gate01/app/common/widgets/app_text_field.dart';
// import 'package:get/get.dart';
//
// class LocationModel {
//   final String? fullAddress, city, state, zipCode, lat, long, country, address;
//
//   LocationModel({
//     this.fullAddress,
//     this.city,
//     this.state,
//     this.zipCode,
//     this.lat,
//     this.long,
//     this.country,
//     this.address,
//   });
// }
//
// class PlaceSuggestion {
//   final String formattedAddress;
//   final String placeId;
//
//   PlaceSuggestion({required this.formattedAddress, required this.placeId});
// }
//
// class SearchLocationCommonField extends StatefulWidget {
//   final TextEditingController controller;
//   final String? labelText;
//   final String hintText;
//   final Widget? prefixIcon;
//   final Widget? suffixIcon;
//   final bool? readOnly;
//   final Function(LocationModel? locationModel) onSelect;
//
//   const SearchLocationCommonField({
//     super.key,
//     required this.controller,
//     this.labelText,
//     required this.hintText,
//     this.prefixIcon,
//     this.readOnly,
//     this.suffixIcon,
//     required this.onSelect,
//   });
//
//   @override
//   State<SearchLocationCommonField> createState() =>
//       _SearchLocationCommonFieldState();
// }
//
// class _SearchLocationCommonFieldState extends State<SearchLocationCommonField> {
//   final LayerLink _layerLink = LayerLink();
//   OverlayEntry? _overlayEntry;
//   final FocusNode _focusNode = FocusNode();
//   Timer? _debounceTimer;
//
//   final String _apiKey = Constants.googleApiKey; // Replace with your API key
//
//   List<PlaceSuggestion> _suggestions = [];
//
//   @override
//   void initState() {
//     super.initState();
//
//     _focusNode.addListener(() {
//       if (!_focusNode.hasFocus) {
//         _removeOverlay();
//       } else if (_suggestions.isNotEmpty) {
//         _showOverlay(_suggestions);
//       }
//     });
//   }
//
//   void _onTextChanged(String? value) {
//     _debounceTimer?.cancel();
//     _debounceTimer = Timer(const Duration(milliseconds: 300), () async {
//       final input = value ?? '';
//       if (input.isEmpty) {
//         setState(() => _suggestions = []);
//         _removeOverlay();
//         return;
//       }
//
//       final suggestions = await _fetchSuggestions(input);
//
//       if (mounted) {
//         setState(() => _suggestions = suggestions);
//         if (_focusNode.hasFocus && suggestions.isNotEmpty) {
//           _showOverlay(suggestions);
//         } else {
//           _removeOverlay();
//         }
//       }
//     });
//   }
//
//   Future<List<PlaceSuggestion>> _fetchSuggestions(String input) async {
//     try {
//       final url =
//           'https://maps.googleapis.com/maps/api/place/textsearch/json?query=$input&key=$_apiKey';
//
//       final response = await GetConnect().get(url);
//       final results = response.body['results'] as List;
//       // final results = response.data['results'] as List;
//
//       return results.map((item) {
//         return PlaceSuggestion(
//           formattedAddress: item['formatted_address'],
//           placeId: item['place_id'],
//         );
//       }).toList();
//     } catch (e) {
//       debugPrint("Error fetching suggestions: $e");
//       return [];
//     }
//   }
//
//   Future<LocationModel?> _getAddressDetails(String placeId) async {
//     try {
//       final url =
//           'https://maps.googleapis.com/maps/api/place/details/json?place_id=$placeId&key=$_apiKey';
//
//       final response = await  GetConnect().get(url);
//       final result = response.body['result'] ;
//       // final result = response.data['result'];
//
//       final formattedAddress = result['formatted_address'] as String;
//       final addressComponents = result['address_components'] as List;
//
//       final geometry = result['geometry']['location'];
//       final lat = geometry['lat'].toString();
//       final lng = geometry['lng'].toString();
//
//       String? city;
//       String? state;
//       String? country;
//       String? postalCode;
//
//       for (var component in addressComponents) {
//         final types = component['types'] as List;
//         if (types.contains('locality')) {
//           city = component['long_name'];
//         } else if (types.contains('administrative_area_level_1')) {
//           state = component['long_name'];
//         } else if (types.contains('country')) {
//           country = component['long_name'];
//         } else if (types.contains('postal_code')) {
//           postalCode = component['long_name'];
//         }
//       }
//
//       String cleanedAddress = formattedAddress;
//
//       void removeComponent(String? value) {
//         if (value != null && value.isNotEmpty) {
//           cleanedAddress = cleanedAddress.replaceAll(', $value', '');
//           cleanedAddress = cleanedAddress.replaceAll(value, '');
//         }
//       }
//
//       removeComponent(country);
//       removeComponent(postalCode);
//       removeComponent(state);
//       removeComponent(city);
//
//       cleanedAddress = cleanedAddress.trim();
//       if (cleanedAddress.endsWith(',')) {
//         cleanedAddress =
//             cleanedAddress.substring(0, cleanedAddress.length - 1).trim();
//       }
//
//       return LocationModel(
//         address: cleanedAddress,
//         country: country,
//         city: city,
//         fullAddress: formattedAddress,
//         lat: lat,
//         long: lng,
//         state: state,
//         zipCode: postalCode,
//       );
//     } catch (e) {
//       debugPrint("Error getting place details: $e");
//       return null;
//     }
//   }
//
//   void _showOverlay(List<PlaceSuggestion> suggestions) {
//     _removeOverlay();
//     final overlay = Overlay.of(context);
//     final renderBox = context.findRenderObject() as RenderBox?;
//     if (renderBox == null) return;
//
//     final size = renderBox.size;
//
//     _overlayEntry = OverlayEntry(
//       builder: (context) => Positioned(
//         width: size.width,
//         child: CompositedTransformFollower(
//           link: _layerLink,
//           offset: Offset(0, size.height + 5),
//           child: Material(
//             elevation: 4,
//             borderRadius: BorderRadius.circular(8),
//             child: ConstrainedBox(
//               constraints: const BoxConstraints(maxHeight: 300),
//               child: ListView.builder(
//                 padding: EdgeInsets.zero,
//                 shrinkWrap: true,
//                 itemCount: suggestions.length,
//                 itemBuilder: (context, index) {
//                   final suggestion = suggestions[index];
//                   return ListTile(
//                     title: Text(suggestion.formattedAddress),
//                     onTap: () async {
//                       final details =
//                       await _getAddressDetails(suggestion.placeId);
//                       if (details != null) {
//                         widget.controller.text = suggestion.formattedAddress;
//                         widget.onSelect(details);
//                       }
//                       setState(() => _suggestions = []);
//                       _removeOverlay();
//                       if (context.mounted) FocusScope.of(context).unfocus();
//                     },
//                   );
//                 },
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//
//     overlay.insert(_overlayEntry!);
//   }
//
//   void _removeOverlay() {
//     _overlayEntry?.remove();
//     _overlayEntry = null;
//   }
//
//   @override
//   void dispose() {
//     _debounceTimer?.cancel();
//     _focusNode.dispose();
//     _removeOverlay();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return CompositedTransformTarget(
//       link: _layerLink,
//       child: AppTextField(
//         controller: widget.controller,
//         textFieldFocus: _focusNode,
//         isReadOnly: widget.readOnly ?? false,
//         text: widget.hintText,
//         prefixIcon: widget.prefixIcon,
//         suffixIcon: widget.suffixIcon,
//         onChange: _onTextChanged,
//       ),
//     );
//   }
// }

import 'dart:async';
import 'package:Gate01/app/data/values/constants.dart';
import 'package:flutter/material.dart';
import 'package:Gate01/app/common/widgets/app_text_field.dart';
import 'package:get/get.dart';

class LocationModel {
  final String? fullAddress, city, state, zipCode, lat, long, country, address;

  LocationModel({
    this.fullAddress,
    this.city,
    this.state,
    this.zipCode,
    this.lat,
    this.long,
    this.country,
    this.address,
  });
}

class PlaceSuggestion {
  final String formattedAddress;
  final String placeId;
  final List<String> types;

  PlaceSuggestion({
    required this.formattedAddress,
    required this.placeId,
    required this.types,
  });
}

class SearchLocationCommonField extends StatefulWidget {
  final TextEditingController controller;
  final String? labelText;
  final String hintText;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final bool? readOnly;
  final Function(LocationModel? locationModel) onSelect;
  final bool onlyCities;

  const SearchLocationCommonField({
    super.key,
    required this.controller,
    this.labelText,
    required this.hintText,
    this.prefixIcon,
    this.readOnly,
    this.suffixIcon,
    required this.onSelect,
    this.onlyCities = false,
  });

  @override
  State<SearchLocationCommonField> createState() =>
      _SearchLocationCommonFieldState();
}

class _SearchLocationCommonFieldState extends State<SearchLocationCommonField> {
  final LayerLink _layerLink = LayerLink();
  OverlayEntry? _overlayEntry;
  final FocusNode _focusNode = FocusNode();
  Timer? _debounceTimer;

  final String _apiKey = Constants.googleApiKey;

  List<PlaceSuggestion> _suggestions = [];

  @override
  void initState() {
    super.initState();

    _focusNode.addListener(() {
      if (!_focusNode.hasFocus) {
        _removeOverlay();
      } else if (_suggestions.isNotEmpty) {
        _showOverlay(_suggestions);
      }
    });
  }

  void _onTextChanged(String? value) {
    _debounceTimer?.cancel();
    _debounceTimer = Timer(const Duration(milliseconds: 300), () async {
      final input = value ?? '';
      if (input.isEmpty) {
        setState(() => _suggestions = []);
        _removeOverlay();
        return;
      }

      final suggestions = await _fetchSuggestions(input);

      if (mounted) {
        setState(() => _suggestions = suggestions);
        if (_focusNode.hasFocus && suggestions.isNotEmpty) {
          _showOverlay(suggestions);
        } else {
          _removeOverlay();
        }
      }
    });
  }

  Future<List<PlaceSuggestion>> _fetchSuggestions(String input) async {
    try {
      final url =
          'https://maps.googleapis.com/maps/api/place/autocomplete/json'
          '?input=$input'
          '&key=$_apiKey'
          '&types=geocode'; // Use geocode to include locality

      final response = await GetConnect().get(url);
      final results = response.body['predictions'] as List;

      return results
          .map((item) {
            final types = List<String>.from(item['types'] ?? []);
            return PlaceSuggestion(
              formattedAddress: item['description'],
              placeId: item['place_id'],
              types: types,
            );
          })
          .where((suggestion) {
            if (!widget.onlyCities) return true;
            // Show only cities or towns
            return suggestion.types.contains('locality') ||
                suggestion.types.contains('sublocality');
          })
          .toList();
    } catch (e) {
      debugPrint("Error fetching suggestions: $e");
      return [];
    }
  }

  Future<LocationModel?> _getAddressDetails(String placeId) async {
    try {
      final url =
          'https://maps.googleapis.com/maps/api/place/details/json?place_id=$placeId&key=$_apiKey';

      final response = await GetConnect().get(url);
      final result = response.body['result'];

      final formattedAddress = result['formatted_address'] as String;
      final addressComponents = result['address_components'] as List;

      final geometry = result['geometry']['location'];
      final lat = geometry['lat'].toString();
      final lng = geometry['lng'].toString();

      String? city;
      String? state;
      String? country;
      String? postalCode;

      for (var component in addressComponents) {
        final types = List<String>.from(component['types']);
        if (types.contains('locality')) {
          city = component['long_name'];
        } else if (types.contains('administrative_area_level_1')) {
          state = component['long_name'];
        } else if (types.contains('country')) {
          country = component['long_name'];
        } else if (types.contains('postal_code')) {
          postalCode = component['long_name'];
        }
      }

      if (widget.onlyCities && (city == null || city.isEmpty)) {
        return null; // Discard if not a city when onlyCities is true
      }

      String cleanedAddress = formattedAddress;

      void removeComponent(String? value) {
        if (value != null && value.isNotEmpty) {
          cleanedAddress = cleanedAddress.replaceAll(', $value', '');
          cleanedAddress = cleanedAddress.replaceAll(value, '');
        }
      }

      removeComponent(country);
      removeComponent(postalCode);
      removeComponent(state);
      removeComponent(city);

      cleanedAddress = cleanedAddress.trim();
      if (cleanedAddress.endsWith(',')) {
        cleanedAddress = cleanedAddress
            .substring(0, cleanedAddress.length - 1)
            .trim();
      }

      return LocationModel(
        address: cleanedAddress,
        country: country,
        city: city,
        fullAddress: formattedAddress,
        lat: lat,
        long: lng,
        state: state,
        zipCode: postalCode,
      );
    } catch (e) {
      debugPrint("Error getting place details: $e");
      return null;
    }
  }

  void _showOverlay(List<PlaceSuggestion> suggestions) {
    _removeOverlay();
    final overlay = Overlay.of(context);
    final renderBox = context.findRenderObject() as RenderBox?;
    if (renderBox == null) return;

    final size = renderBox.size;

    _overlayEntry = OverlayEntry(
      builder: (context) => Positioned(
        width: size.width,
        child: CompositedTransformFollower(
          link: _layerLink,
          offset: Offset(0, size.height + 5),
          child: Material(
            elevation: 4,
            borderRadius: BorderRadius.circular(8),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxHeight: 300),
              child: ListView.builder(
                padding: EdgeInsets.zero,
                shrinkWrap: true,
                itemCount: suggestions.length,
                itemBuilder: (context, index) {
                  final suggestion = suggestions[index];
                  return ListTile(
                    title: Text(suggestion.formattedAddress),
                    onTap: () async {
                      final details = await _getAddressDetails(
                        suggestion.placeId,
                      );
                      if (details != null) {
                        widget.controller.text = suggestion.formattedAddress;
                        widget.onSelect(details);
                      }
                      setState(() => _suggestions = []);
                      _removeOverlay();
                      if (context.mounted) {
                        FocusScope.of(context).unfocus();
                      }
                    },
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );

    overlay.insert(_overlayEntry!);
  }

  void _removeOverlay() {
    _overlayEntry?.remove();
    _overlayEntry = null;
  }

  @override
  void dispose() {
    _debounceTimer?.cancel();
    _focusNode.dispose();
    _removeOverlay();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CompositedTransformTarget(
      link: _layerLink,
      child: AppTextField(
        controller: widget.controller,
        textFieldFocus: _focusNode,
        isReadOnly: widget.readOnly ?? false,
        text: widget.hintText,
        prefixIcon: widget.prefixIcon,
        suffixIcon: widget.suffixIcon,
        onChange: _onTextChanged,
      ),
    );
  }
}
