import 'package:im_flutter_sdk/im_flutter_sdk.dart';

class ChatService {
  static final ChatService _instance = ChatService._internal();
  factory ChatService() => _instance;
  ChatService._internal();

  Future<void> loginWithToken(String userId, String token) async {
    await ChatClient.getInstance.loginWithToken(userId, token);
  }

  Future<void> logout() async {
    await ChatClient.getInstance.logout(true);
  }

  // 单聊
  Future<void> sendSingleChat(String toUserId, String content) async {
    final msg = ChatMessage.createTxtSendMessage(
      targetId: toUserId,
      content: content,
    );
    msg.chatType = ChatType.Chat;
    await ChatClient.getInstance.chatManager.sendMessage(msg);
  }

  // 群聊
  Future<void> sendGroupChat(String groupId, String content) async {
    final msg = ChatMessage.createTxtSendMessage(
      targetId: groupId,
      content: content,
    );
    msg.chatType = ChatType.GroupChat;
    await ChatClient.getInstance.chatManager.sendMessage(msg);
  }

  // 聊天室
  Future<void> sendChatRoom(String roomId, String content) async {
    final msg = ChatMessage.createTxtSendMessage(
      targetId: roomId,
      content: content,
    );
    msg.chatType = ChatType.ChatRoom;
    await ChatClient.getInstance.chatManager.sendMessage(msg);
  }

  Future<void> joinChatRoom(String roomId) async {
    await ChatClient.getInstance.chatRoomManager.joinChatRoom(roomId);
  }

  void addMessageListener(String handlerId, ChatEventHandler handler) {
    ChatClient.getInstance.chatManager.addEventHandler(handlerId, handler);
  }

  void removeMessageListener(String handlerId) {
    ChatClient.getInstance.chatManager.removeEventHandler(handlerId);
  }
}
