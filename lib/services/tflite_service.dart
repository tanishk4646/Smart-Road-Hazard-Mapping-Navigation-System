// import 'dart:io';
// import 'dart:typed_data';
// import 'package:flutter/services.dart';
// import 'package:tflite_flutter/tflite_flutter.dart';
// import 'package:tflite_flutter_helper/tflite_flutter_helper.dart';

// class TFLiteService {
//   Interpreter? _interpreter;
//   late List<int> _inputShape;
//   late List<int> _outputShape;
//   final String modelFileName;

//   TFLiteService({this.modelFileName = 'yolov4.tflite'});

//   /// Load the TFLite model from assets asynchronously
//   Future<void> loadModel() async {
//     try {
//       final options = InterpreterOptions()
//         ..threads = 4
//         ..useNnApiForAndroid = true;
//       _interpreter =
//           await Interpreter.fromAsset(modelFileName, options: options);
//       _inputShape = _interpreter!.getInputTensor(0).shape;
//       _outputShape = _interpreter!.getOutputTensor(0).shape;
//       print(
//           'Model loaded with input shape: $_inputShape output shape: $_outputShape');
//     } on Exception catch (e) {
//       print('Error loading model: $e');
//       rethrow;
//     }
//   }

//   /// Run inference on an image file
//   /// Returns model output (structure depends on your model)
//   Future<List<dynamic>?> runInference(File imageFile) async {
//     if (_interpreter == null) {
//       throw Exception('Interpreter not initialized. Call loadModel() first.');
//     }

//     // Load image bytes and preprocess to input tensor shape
//     final imageBytes = await imageFile.readAsBytes();

//     // Preprocess image as required by model - example uses TensorImage from tflite_flutter_helper
//     final inputTensor = _preprocess(imageBytes);

//     // Define output buffer by model's output shape
//     var outputBuffer =
//         TensorBuffer.createFixedSize(_outputShape, TfLiteType.float32);

//     try {
//       _interpreter!.run(inputTensor.buffer, outputBuffer.buffer);
//       return outputBuffer.getDoubleList();
//     } catch (e) {
//       print('Error during inference: $e');
//       return null;
//     }
//   }

//   /// Preprocess the image to fit model input requirement (this example resizes & normalizes input)
//   TensorImage _preprocess(Uint8List imageBytes) {
//     TensorImage inputImage = TensorImage(TfLiteType.uint8);
//     inputImage.loadFromBuffer(imageBytes);

//     // Resize to input shape width & height
//     final imageProcessor = ImageProcessorBuilder()
//         .add(ResizeOp(
//           _inputShape[1], // height
//           _inputShape[2], // width
//           ResizeMethod.NEAREST_NEIGHBOUR,
//         ))
//         .build();

//     inputImage = imageProcessor.process(inputImage);

//     // Normalize tensor values if needed, example for models expecting float input in [0,1]
//     // inputImage = ImageProcessorBuilder()
//     //     .add(NormalizeOp(0, 255))
//     //     .build()
//     //     .process(inputImage);

//     return inputImage;
//   }

//   /// Close interpreter to release resources
//   void close() {
//     _interpreter?.close();
//     _interpreter = null;
//   }
// }
