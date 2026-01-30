import 'dart:async';
import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:record/record.dart';
import '../models/command_label.dart';
import '../models/training_sample.dart';
import '../services/audio_feature_extractor.dart';
import '../services/simple_classifier.dart';

class VoiceTrainer extends ChangeNotifier {
  final _recorder = Record();
  bool isRecording = false;
  bool isTraining = false;
  bool isListening = false;
  double confidenceThreshold = 0.65;
  CommandLabel? lastCommand;
  double lastConfidence = 0.0;

  final List<TrainingSample> _samples = [];

  List<TrainingSample> get samples => List.unmodifiable(_samples);

  Future<bool> ensurePermission() async {
    final status = await Permission.microphone.request();
    return status.isGranted;
  }

  Future<void> startRecording(CommandLabel? label) async {
    final allowed = await ensurePermission();
    if (!allowed) return;
    if (isRecording) return;
    isRecording = true;
    notifyListeners();
    await _recorder.start(
      encoder: AudioEncoder.wav,
      samplingRate: 16000,
      numChannels: 1,
    );
    _pendingLabel = label;
  }

  CommandLabel? _pendingLabel;

  Future<void> stopRecording({bool saveSample = true}) async {
    if (!isRecording) return;
    final path = await _recorder.stop();
    isRecording = false;
    notifyListeners();
    if (path != null && saveSample && _pendingLabel != null) {
      final feats = await AudioFeatureExtractor.extract(path);
      _samples.add(TrainingSample(_pendingLabel!, feats));
      notifyListeners();
    }
    _pendingLabel = null;
  }

  Timer? _loop;
  
  Future<void> startListening() async {
    if (isListening) return;
    final allowed = await ensurePermission();
    if (!allowed) return;
    isListening = true;
    notifyListeners();
    _loop = Timer.periodic(const Duration(milliseconds: 900), (_) async {
      await _captureAndClassify();
    });
  }

  Future<void> stopListening() async {
    isListening = false;
    _loop?.cancel();
    notifyListeners();
  }

  Future<void> _captureAndClassify() async {
    await _recorder.start(
      encoder: AudioEncoder.wav,
      samplingRate: 16000,
      numChannels: 1,
    );
    await Future.delayed(const Duration(milliseconds: 700));
    final path = await _recorder.stop();
    if (path == null) return;
    final feats = await AudioFeatureExtractor.extract(path);
    final result = SimpleClassifier.classify(feats, _samples, confidenceThreshold);
    if (result != null) {
      lastCommand = result.label;
      lastConfidence = result.confidence;
      notifyListeners();
    }
  }

  void setThreshold(double v) {
    confidenceThreshold = v;
    notifyListeners();
  }

  void clearSamples() {
    _samples.clear();
    notifyListeners();
  }
}
