import 'package:chat_app_flutter/Constants.dart';
import 'package:chat_app_flutter/componentes/Chat_buble.dart';
import 'package:chat_app_flutter/cubit/cubit/chat_cubit/cubit/chat_cubit.dart';
import 'package:chat_app_flutter/model/message.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ChatScreen extends StatelessWidget {
  static String id = 'ChatScreen';

  final ScrollController _controller = ScrollController();

  TextEditingController controller = TextEditingController();
  List<Message> messagesList = [];

  @override
  Widget build(BuildContext context) {
    String email = ModalRoute.of(context)!.settings.arguments as String;
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: KPrimaryColor,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset('assets/images/scholar.png', height: 70),
            Text(
              'Chat',
              style: TextStyle(fontFamily: 'pacifico', color: Colors.white),
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: BlocBuilder<ChatCubit, ChatState>(
              builder: (context, state) {
                var messagesList = BlocProvider.of<ChatCubit>(
                  context,
                ).messageList;
                return ListView.builder(
                  controller: _controller,
                  itemCount: messagesList.length,
                  itemBuilder: (context, index) {
                    return messagesList[index].id == email
                        ? ChatBuble(message: messagesList[index])
                        : ChatForFriendBuble(message: messagesList[index]);
                  },
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              controller: controller,
              onSubmitted: (value) {
                BlocProvider.of<ChatCubit>(
                  context,
                ).sendMessages(message: value, email: email);
                controller.clear();
                _controller.animateTo(
                  _controller.position.maxScrollExtent,
                  duration: Duration(seconds: 2),
                  curve: Curves.fastOutSlowIn,
                );
              },
              decoration: InputDecoration(
                hintText: 'Send Message',
                suffixIcon: Icon(Icons.send, color: KPrimaryColor),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide(color: KPrimaryColor),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
