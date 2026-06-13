import 'package:bloc/bloc.dart';
import 'package:chat_app_flutter/Constants.dart';
import 'package:chat_app_flutter/model/message.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:meta/meta.dart';

part 'chat_state.dart';

class ChatCubit extends Cubit<ChatState> {
  ChatCubit() : super(ChatInitial());

  List<Message> messageList = [];

  CollectionReference messages = FirebaseFirestore.instance.collection(
    KMessagesCollection,
  );

  void sendMessages({required String message, required String email}) {
    try {
      messages.add({
        'messages': message,
        KCreatedAt: DateTime.now(),
        'id': email,
      });
    } on Exception catch (e) {
      // TODO
    }
  }

  void getMessages() {
    messages.orderBy(KCreatedAt).snapshots().listen((event) {
      messageList.clear();
      for (var doc in event.docs) {
        messageList.add(Message.fromJson(doc));
      }
      emit(ChatSuccess(messages: messageList));
    });
  }
}
