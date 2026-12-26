//@description Returns the current authorization state. This is an offline method. For informational purposes only.
//-Use updateAuthorizationState instead to maintain the current authorization state. Can be called before initialization
getAuthorizationState = AuthorizationState;


//@description Sets the parameters for TDLib initialization. Works only when the current authorization state is authorizationStateWaitTdlibParameters
//@use_test_dc Pass true to use the Telegram test environment instead of the production environment
//@database_directory The path to the directory for the persistent database; if empty, the current working directory will be used
//@files_directory The path to the directory for storing files; if empty, database_directory will be used
//@database_encryption_key Encryption key for the database. If the encryption key is invalid, then an error with code 401 will be returned
//@use_file_database Pass true to keep information about downloaded and uploaded files between application restarts
//@use_chat_info_database Pass true to keep cache of users, basic groups, supergroups, channels, and secret chats between restarts. Implies use_file_database
//@use_message_database Pass true to keep cache of chats and messages between restarts. Implies use_chat_info_database
//@use_secret_chats Pass true to enable support for secret chats
//@api_id Application identifier for Telegram API access, which can be obtained at https://my.telegram.org
//@api_hash Application identifier hash for Telegram API access, which can be obtained at https://my.telegram.org
//@system_language_code IETF language tag of the user's operating system language; must be non-empty
//@device_model Model of the device the application is being run on; must be non-empty
//@system_version Version of the operating system the application is being run on. If empty, the version is automatically detected by TDLib
//@application_version Application version; must be non-empty
setTdlibParameters use_test_dc:Bool database_directory:string files_directory:string database_encryption_key:bytes use_file_database:Bool use_chat_info_database:Bool use_message_database:Bool use_secret_chats:Bool api_id:int32 api_hash:string system_language_code:string device_model:string system_version:string application_version:string = Ok;

//@description Sets the phone number of the user and sends an authentication code to the user. Works only when the current authorization state is authorizationStateWaitPhoneNumber,
//-or if there is no pending authentication query and the current authorization state is authorizationStateWaitPremiumPurchase, authorizationStateWaitEmailAddress,
//-authorizationStateWaitEmailCode, authorizationStateWaitCode, authorizationStateWaitRegistration, or authorizationStateWaitPassword
//@phone_number The phone number of the user, in international format
//@settings Settings for the authentication of the user's phone number; pass null to use default settings
setAuthenticationPhoneNumber phone_number:string settings:phoneNumberAuthenticationSettings = Ok;

//@description Checks whether an in-store purchase of Telegram Premium is possible before authorization. Works only when the current authorization state is authorizationStateWaitPremiumPurchase
//@premium_day_count The number of days for which the Telegram Premium subscription will be granted
//@currency ISO 4217 currency code of the payment currency
//@amount Paid amount, in the smallest units of the currency
checkAuthenticationPremiumPurchase premium_day_count:int32 currency:string amount:int53 = Ok;

//@description Informs the server about an in-store purchase of Telegram Premium before authorization. Works only when the current authorization state is authorizationStateWaitPremiumPurchase
//@transaction Information about the transaction
//@is_restore Pass true if this is a restore of a Telegram Premium purchase; only for the App Store
//@premium_day_count The number of days for which the Telegram Premium subscription will be granted
//@currency ISO 4217 currency code of the payment currency
//@amount Paid amount, in the smallest units of the currency
setAuthenticationPremiumPurchaseTransaction transaction:StoreTransaction is_restore:Bool premium_day_count:int32 currency:string amount:int53 = Ok;

//@description Sets the email address of the user and sends an authentication code to the email address. Works only when the current authorization state is authorizationStateWaitEmailAddress
//@email_address The email address of the user
setAuthenticationEmailAddress email_address:string = Ok;

//@description Resends an authentication code to the user. Works only when the current authorization state is authorizationStateWaitCode, authorization_state.code_info.next_type is not null,
//-and the server-specified timeout has passed, or when the current authorization state is authorizationStateWaitEmailCode
//@reason Reason for code resending; pass null if unknown
resendAuthenticationCode reason:ResendCodeReason = Ok;

//@description Checks the authentication of an email address. Works only when the current authorization state is authorizationStateWaitEmailCode
//@code Email address authentication to check
checkAuthenticationEmailCode code:EmailAddressAuthentication = Ok;

//@description Checks the authentication code. Works only when the current authorization state is authorizationStateWaitCode @code Authentication code to check
checkAuthenticationCode code:string = Ok;

//@description Requests QR code authentication by scanning a QR code on another logged-in device. Works only when the current authorization state is authorizationStateWaitPhoneNumber,
//-or if there is no pending authentication query and the current authorization state is authorizationStateWaitPremiumPurchase, authorizationStateWaitEmailAddress,
//-authorizationStateWaitEmailCode, authorizationStateWaitCode, authorizationStateWaitRegistration, or authorizationStateWaitPassword
//@other_user_ids List of user identifiers of other users currently using the application
requestQrCodeAuthentication other_user_ids:vector<int53> = Ok;

//@description Returns parameters for authentication using a passkey as a JSON-serialized string
getAuthenticationPasskeyParameters = Text;

//@description Checks a passkey to log in to the corresponding account. Call getAuthenticationPasskeyParameters to get parameters for the passkey. Works only when the current authorization state is
//-authorizationStateWaitPhoneNumber or authorizationStateWaitOtherDeviceConfirmation, or if there is no pending authentication query and the current authorization state is
//-authorizationStateWaitPremiumPurchase, authorizationStateWaitEmailAddress, authorizationStateWaitEmailCode, authorizationStateWaitCode, authorizationStateWaitRegistration,
//-or authorizationStateWaitPassword
//@credential_id Base64url-encoded identifier of the credential
//@client_data JSON-encoded client data
//@authenticator_data Authenticator data of the application that created the credential
//@signature Cryptographic signature of the credential
//@user_handle User handle of the passkey
checkAuthenticationPasskey credential_id:string client_data:string authenticator_data:bytes signature:bytes user_handle:bytes = Ok;

//@description Checks a web token to log in to the corresponding account; for official Telegram apps only. Works only when the current authorization state is
//-authorizationStateWaitPhoneNumber or authorizationStateWaitOtherDeviceConfirmation
//@token The token to check
//@dc_id Identifier of the datacenter of the user
checkAuthenticationWebToken token:string dc_id:int32 = Ok;

//@description Finishes user registration. Works only when the current authorization state is authorizationStateWaitRegistration
//@first_name The first name of the user; 1-64 characters
//@last_name The last name of the user; 0-64 characters
//@disable_notification Pass true to disable notification about the current user joining Telegram for other users who added them to the contact list
registerUser first_name:string last_name:string disable_notification:Bool = Ok;

//@description Resets the login email address. May return an error with a message "TASK_ALREADY_EXISTS" if the reset is still pending.
//-Works only when the current authorization state is authorizationStateWaitEmailCode and authorization_state.email_address_reset_state != null
resetAuthenticationEmailAddress = Ok;

//@description Checks the 2-step verification password for correctness. Works only when the current authorization state is authorizationStateWaitPassword
//@password The 2-step verification password to check
checkAuthenticationPassword password:string = Ok;

//@description Requests to send a 2-step verification password recovery code to an email address that was previously set up.
//-Works only when the current authorization state is authorizationStateWaitPassword
requestAuthenticationPasswordRecovery = Ok;

//@description Checks whether a 2-step verification password recovery code sent to an email address is valid. Works only when the current authorization state is authorizationStateWaitPassword
//@recovery_code Recovery code to check
checkAuthenticationPasswordRecoveryCode recovery_code:string = Ok;

//@description Recovers the 2-step verification password with a password recovery code sent to an email address that was previously set up.
//-Works only when the current authorization state is authorizationStateWaitPassword
//@recovery_code Recovery code to check
//@new_password New 2-step verification password of the user; may be empty to remove the password
//@new_hint New password hint; may be empty
recoverAuthenticationPassword recovery_code:string new_password:string new_hint:string = Ok;

//@description Sends a Firebase Authentication SMS to the phone number of the user. Works only when the current authorization state is
//-authorizationStateWaitCode and the server returned a code of the type authenticationCodeTypeFirebaseAndroid or authenticationCodeTypeFirebaseIos
//@token Play Integrity API or SafetyNet Attestation API token for the Android application, or secret from a push notification for the iOS application
sendAuthenticationFirebaseSms token:string = Ok;

//@description Reports that the authentication code wasn't delivered via SMS; for official mobile applications only. Works only when the current authorization state is authorizationStateWaitCode
//@mobile_network_code Current mobile network code
reportAuthenticationCodeMissing mobile_network_code:string = Ok;

//@description Checks the authentication token of a bot to log in as a bot.
//-Works only when the current authorization state is authorizationStateWaitPhoneNumber.
//-Can be used instead of setAuthenticationPhoneNumber and checkAuthenticationCode to log in
//@token The bot token
checkAuthenticationBotToken token:string = Ok;

//@description Closes the TDLib instance after a proper logout. Requires an available network connection. All local data will be destroyed.
//-After the logout completes, updateAuthorizationState with authorizationStateClosed will be sent
logOut = Ok;

//@description Closes the TDLib instance. All databases will be flushed to disk and properly closed.
//-After the close completes, updateAuthorizationState with authorizationStateClosed will be sent. Can be called before initialization
close = Ok;

//@description Closes the TDLib instance, destroying all local data without a proper logout. The current user session will remain in the list of all active sessions. All local data will be destroyed.
//-After the destruction completes, updateAuthorizationState with authorizationStateClosed will be sent. Can be called before authorization
destroy = Ok;


//@description Confirms QR code authentication on another device. Returns the created session on success @link A link from a QR code. The link must be scanned by the in-app camera
confirmQrCodeAuthentication link:string = Session;


//@description Returns all updates needed to restore the current TDLib state, i.e., all actual updateAuthorizationState/updateUser/updateNewChat and others.
//-This is especially useful if TDLib is run in a separate process. Can be called before initialization
getCurrentState = Updates;


//@description Changes the database encryption key. Usually, the encryption key is never changed and is stored in some OS keychain @new_encryption_key New encryption key
setDatabaseEncryptionKey new_encryption_key:bytes = Ok;


//@description Returns the current state of 2-step verification
getPasswordState = PasswordState;

//@description Changes the 2-step verification password for the current user.
//-If a new recovery email address is specified, then the change will not be applied until the new recovery email address is confirmed
//@old_password Previous 2-step verification password of the user
//@new_password New 2-step verification password of the user; may be empty to remove the password
//@new_hint New password hint; may be empty
//@set_recovery_email_address Pass true to also change the recovery email address
//@new_recovery_email_address New recovery email address; may be empty
setPassword old_password:string new_password:string new_hint:string set_recovery_email_address:Bool new_recovery_email_address:string = PasswordState;

//@description Checks whether the current user is required to set a login email address
isLoginEmailAddressRequired = Ok;

//@description Changes the login email address of the user.
//-The email address can be changed only if the current user already has a login email and passwordState.login_email_address_pattern is non-empty,
//-or the user received suggestedActionSetLoginEmailAddress and isLoginEmailAddressRequired succeeds.
//-The change will not be applied until the new login email address is confirmed with checkLoginEmailAddressCode.
//-To use Apple ID/Google ID instead of an email address, call checkLoginEmailAddressCode directly
//@new_login_email_address New login email address
setLoginEmailAddress new_login_email_address:string = EmailAddressAuthenticationCodeInfo;

//@description Resends the login email address verification code
resendLoginEmailAddressCode = EmailAddressAuthenticationCodeInfo;

//@description Checks the login email address authentication @code Email address authentication to check
checkLoginEmailAddressCode code:EmailAddressAuthentication = Ok;

//@description Returns a 2-step verification recovery email address that was previously set up. This method can be used to verify a password provided by the user
//@password The 2-step verification password for the current user
getRecoveryEmailAddress password:string = RecoveryEmailAddress;

//@description Changes the 2-step verification recovery email address of the user.
//-If a new recovery email address is specified, then the change will not be applied until the new recovery email address is confirmed.
//-If new_recovery_email_address is the same as the email address that is currently set up, this call succeeds immediately and aborts all other requests waiting for an email confirmation
//@password The 2-step verification password of the current user
//@new_recovery_email_address New recovery email address
setRecoveryEmailAddress password:string new_recovery_email_address:string = PasswordState;

//@description Checks the 2-step verification recovery email address verification code @code Verification code to check
checkRecoveryEmailAddressCode code:string = PasswordState;

//@description Resends the 2-step verification recovery email address verification code
resendRecoveryEmailAddressCode = PasswordState;

//@description Cancels verification of the 2-step verification recovery email address
cancelRecoveryEmailAddressVerification = PasswordState;

//@description Requests to send a 2-step verification password recovery code to an email address that was previously set up
requestPasswordRecovery = EmailAddressAuthenticationCodeInfo;

//@description Checks whether a 2-step verification password recovery code sent to an email address is valid @recovery_code Recovery code to check
checkPasswordRecoveryCode recovery_code:string = Ok;

//@description Recovers the 2-step verification password using a recovery code sent to an email address that was previously set up
//@recovery_code Recovery code to check
//@new_password New 2-step verification password of the user; may be empty to remove the password
//@new_hint New password hint; may be empty
recoverPassword recovery_code:string new_password:string new_hint:string = PasswordState;

//@description Removes the 2-step verification password without the previous password and access to the recovery email address.
//-The password can't be reset immediately and the request needs to be repeated after the specified time
resetPassword = ResetPasswordResult;

//@description Cancels the reset of the 2-step verification password. The method can be called if passwordState.pending_reset_date > 0
cancelPasswordReset = Ok;

//@description Creates a new temporary password
//@password The 2-step verification password of the current user
//@valid_for Time during which the temporary password will be valid, in seconds; must be between 60 and 86400
createTemporaryPassword password:string valid_for:int32 = TemporaryPasswordState;

//@description Returns information about the current temporary password
getTemporaryPasswordState = TemporaryPasswordState;


//@description Returns the current user
getMe = User;

//@description Returns information about a user by their identifier. This is an offline method if the current user is not a bot @user_id User identifier
getUser user_id:int53 = User;

//@description Returns full information about a user by their identifier @user_id User identifier
getUserFullInfo user_id:int53 = UserFullInfo;

//@description Returns information about a basic group by its identifier. This is an offline method if the current user is not a bot @basic_group_id Basic group identifier
getBasicGroup basic_group_id:int53 = BasicGroup;

//@description Returns full information about a basic group by its identifier @basic_group_id Basic group identifier
getBasicGroupFullInfo basic_group_id:int53 = BasicGroupFullInfo;

//@description Returns information about a supergroup or a channel by its identifier. This is an offline method if the current user is not a bot
//@supergroup_id Supergroup or channel identifier
getSupergroup supergroup_id:int53 = Supergroup;

//@description Returns full information about a supergroup or a channel by its identifier, cached for up to 1 minute @supergroup_id Supergroup or channel identifier
getSupergroupFullInfo supergroup_id:int53 = SupergroupFullInfo;

//@description Returns information about a secret chat by its identifier. This is an offline method @secret_chat_id Secret chat identifier
getSecretChat secret_chat_id:int32 = SecretChat;

//@description Returns information about a chat by its identifier. This is an offline method if the current user is not a bot @chat_id Chat identifier
getChat chat_id:int53 = Chat;

//@description Returns information about a message. Returns a 404 error if the message doesn't exist
//@chat_id Identifier of the chat the message belongs to
//@message_id Identifier of the message to get
getMessage chat_id:int53 message_id:int53 = Message;

//@description Returns information about a message if it is available without sending a network request. Returns a 404 error if the message isn't available locally. This is an offline method
//@chat_id Identifier of the chat the message belongs to
//@message_id Identifier of the message to get
getMessageLocally chat_id:int53 message_id:int53 = Message;

//@description Returns information about a non-bundled message that is replied to by a given message. Also returns the pinned message for messagePinMessage,
//-the game message for messageGameScore, the invoice message for messagePaymentSuccessful, the message with a previously set same background for messageChatSetBackground,
//-the giveaway message for messageGiveawayCompleted, the checklist message for messageChecklistTasksDone and messageChecklistTasksAdded, the message with suggested post information
//-for messageSuggestedPostApprovalFailed, messageSuggestedPostApproved, messageSuggestedPostDeclined, messageSuggestedPostPaid, and messageSuggestedPostRefunded,
//-the message with the regular gift that was upgraded for messageUpgradedGift with origin of the type upgradedGiftOriginUpgrade,
//-the message with the gift purchase offer for messageUpgradedGiftPurchaseOfferRejected and messageUpgradedGiftOnChainPurchaseOffer,
//-the message with the request to disable content protection for messageChatHasProtectedContentToggled,
//-the message with the poll for messagePollOptionAdded and messagePollOptionDeleted,
//-and the topic creation message for topic messages without a non-bundled replied-to message. Returns a 404 error if the message doesn't exist
//@chat_id Identifier of the chat the message belongs to
//@message_id Identifier of the reply message
getRepliedMessage chat_id:int53 message_id:int53 = Message;

//@description Returns information about the newest pinned message in the chat. Returns a 404 error if the message doesn't exist
//@chat_id Identifier of the chat the message belongs to
getChatPinnedMessage chat_id:int53 = Message;

//@description Returns information about a message with the callback button that originated a callback query; for bots only
//@chat_id Identifier of the chat the message belongs to
//@message_id Message identifier
//@callback_query_id Identifier of the callback query
getCallbackQueryMessage chat_id:int53 message_id:int53 callback_query_id:int64 = Message;

//@description Returns information about messages. If a message is not found, returns null at the corresponding position of the result
//@chat_id Identifier of the chat the messages belong to
//@message_ids Identifiers of the messages to get
getMessages chat_id:int53 message_ids:vector<int53> = Messages;

//@description Returns the full version of a rich message @chat_id Identifier of the chat the message belongs to @message_id Identifier of the message
getFullRichMessage chat_id:int53 message_id:int53 = RichMessage;

//@description Returns properties of a message. This is an offline method @chat_id Chat identifier @message_id Identifier of the message
getMessageProperties chat_id:int53 message_id:int53 = MessageProperties;

//@description Returns properties of a poll option. This is an offline method
//@chat_id Chat identifier
//@message_id Identifier of the message
//@poll_option_id Unique identifier of the answer option whose properties will be returned
getPollOptionProperties chat_id:int53 message_id:int53 poll_option_id:string = PollOptionProperties;

//@description Returns information about a message thread. Can be used only if messageProperties.can_get_message_thread == true
//@chat_id Chat identifier
//@message_id Identifier of the message
getMessageThread chat_id:int53 message_id:int53 = MessageThreadInfo;

//@description Returns the read date of a recent outgoing message in a private chat. The method can be called if messageProperties.can_get_read_date == true
//@chat_id Chat identifier
//@message_id Identifier of the message
getMessageReadDate chat_id:int53 message_id:int53 = MessageReadDate;

//@description Returns viewers of a recent outgoing message in a basic group or a supergroup chat. For video notes and voice notes, only users who
//-opened the content of the message are returned. The method can be called if messageProperties.can_get_viewers == true
//@chat_id Chat identifier
//@message_id Identifier of the message
getMessageViewers chat_id:int53 message_id:int53 = MessageViewers;

//@description Returns information about the actual author of a message sent on behalf of a channel. The method can be called if messageProperties.can_get_author == true
//@chat_id Chat identifier
//@message_id Identifier of the message
getMessageAuthor chat_id:int53 message_id:int53 = User;

//@description Returns information about a file. This is an offline method @file_id Identifier of the file to get
getFile file_id:int32 = File;

//@description Returns information about a file by its remote identifier. This is an offline method.
//-Can be used to register a URL as a file for further uploading or sending as a message.
//-Even if the request succeeds, the file can be used only if it is still accessible to the user.
//-For example, if the file is from a message, then the message must not be deleted and must be accessible to the user.
//-If the file database is disabled, then the corresponding object with the file must be preloaded by the application
//@remote_file_id Remote identifier of the file to get
//@file_type File type; pass null if unknown
getRemoteFile remote_file_id:string file_type:FileType = File;

//@description Loads more chats from a chat list. The loaded chats and their positions in the chat list will be sent through updates.
//-Chats are sorted by the pair (chatPosition.order, chat.id) in descending order. Returns a 404 error if all chats have been loaded
//@chat_list The chat list in which to load chats; pass null to load chats from the main chat list
//@limit The maximum number of chats to be loaded.
//-For optimal performance, the number of loaded chats is chosen by TDLib and can be smaller than the specified limit, even if the end of the list is not reached
loadChats chat_list:ChatList limit:int32 = Ok;

//@description Returns an ordered list of chats from the beginning of a chat list. For informational purposes only.
//-Use loadChats and updates processing instead to maintain chat lists in a consistent state
//@chat_list The chat list in which to return chats; pass null to get chats from the main chat list
//@limit The maximum number of chats to be returned
getChats chat_list:ChatList limit:int32 = Chats;

//@description Searches for a public chat by its username. Currently, only private chats, supergroups, and channels can be public. Returns the chat if found; otherwise, an error is returned
//@username Username to be resolved
searchPublicChat username:string = Chat;

//@description Searches for public chats by looking for the specified query in their username and title. Currently, only private chats, supergroups, and channels can be public.
//-Returns a meaningful number of results.
//-Excludes private chats with contacts and chats from the chat list from the results
//@query Query to search for
//@type_filter Additional filter for the type of the chats to be returned; pass null to search for chats of all types
searchPublicChats query:string type_filter:SearchChatTypeFilter = Chats;

//@description Searches for the specified query in the title and username of already known chats. This is an offline method. Returns chats in the order seen in the main chat list
//@query Query to search for. If the query is empty, returns up to 50 recently found chats
//@type_filter Additional filter for the type of the chats to be returned; pass null to search for chats of all types
//@limit The maximum number of chats to be returned
searchChats query:string type_filter:SearchChatTypeFilter limit:int32 = Chats;

//@description Searches for the specified query in the title and username of already known chats via a request to the server. Returns chats in the order seen in the main chat list
//@query Query to search for
//@type_filter Additional filter for the type of the chats to be returned; pass null to search for chats of all types
//@limit The maximum number of chats to be returned
searchChatsOnServer query:string type_filter:SearchChatTypeFilter limit:int32 = Chats;

//@description Returns a list of channel chats recommended to the current user
getRecommendedChats = Chats;

//@description Returns a list of chats similar to the given chat @chat_id Identifier of the target chat; must be an identifier of a channel chat
getChatSimilarChats chat_id:int53 = Chats;

//@description Returns the approximate number of chats similar to the given chat
//@chat_id Identifier of the target chat; must be an identifier of a channel chat
//@return_local Pass true to get the number of chats without sending network requests, or -1 if the number of chats is unknown locally
getChatSimilarChatCount chat_id:int53 return_local:Bool = Count;

//@description Informs TDLib that a chat was opened from the list of similar chats. The method is independent of the openChat and closeChat methods
//@chat_id Identifier of the original chat for which similar chats were requested
//@opened_chat_id Identifier of the opened chat
openChatSimilarChat chat_id:int53 opened_chat_id:int53 = Ok;

//@description Returns a list of bots similar to the given bot @bot_user_id User identifier of the target bot
getBotSimilarBots bot_user_id:int53 = Users;

//@description Returns the approximate number of bots similar to the given bot
//@bot_user_id User identifier of the target bot
//@return_local Pass true to get the number of bots without sending network requests, or -1 if the number of bots is unknown locally
getBotSimilarBotCount bot_user_id:int53 return_local:Bool = Count;

//@description Informs TDLib that a bot was opened from the list of similar bots
//@bot_user_id Identifier of the original bot for which similar bots were requested
//@opened_bot_user_id Identifier of the opened bot
openBotSimilarBot bot_user_id:int53 opened_bot_user_id:int53 = Ok;

//@description Returns a list of frequently used chats @category Category of chats to be returned @limit The maximum number of chats to be returned; up to 30
getTopChats category:TopChatCategory limit:int32 = Chats;

//@description Removes a chat from the list of frequently used chats. Supported only if the chat info database is enabled
//@category Category of frequently used chats
//@chat_id Chat identifier
removeTopChat category:TopChatCategory chat_id:int53 = Ok;

//@description Searches for the specified query in the title and username of up to 50 recently found chats. This is an offline method
//@query Query to search for
//@type_filter Additional filter for the type of the chats to be returned; pass null to search for chats of all types
//@limit The maximum number of chats to be returned
searchRecentlyFoundChats query:string type_filter:SearchChatTypeFilter limit:int32 = Chats;

//@description Adds a chat to the list of recently found chats. The chat is added to the beginning of the list. If the chat is already in the list, it will be removed from the list first
//@chat_id Identifier of the chat to add
addRecentlyFoundChat chat_id:int53 = Ok;

//@description Removes a chat from the list of recently found chats @chat_id Identifier of the chat to be removed
removeRecentlyFoundChat chat_id:int53 = Ok;

//@description Clears the list of recently found chats
clearRecentlyFoundChats = Ok;

//@description Returns recently opened chats. This is an offline method. Returns chats in the order of last opening @limit The maximum number of chats to be returned
getRecentlyOpenedChats limit:int32 = Chats;

//@description Checks whether a username can be set for a chat
//@chat_id Chat identifier; must be an identifier of a supergroup chat, or a channel chat, or a private chat with self, or 0 if the chat is being created
//@username Username to be checked
checkChatUsername chat_id:int53 username:string = CheckChatUsernameResult;

//@description Returns a list of public chats of the specified type, owned by the user @type Type of the public chats to return
getCreatedPublicChats type:PublicChatType = Chats;

//@description Checks whether the maximum number of owned public chats has been reached. Returns corresponding error if the limit was reached.
//-The limit can be increased with Telegram Premium
//@type Type of the public chats for which to check the limit
checkCreatedPublicChatsLimit type:PublicChatType = Ok;

//@description Returns a list of basic group and supergroup chats that can be used as a discussion group for a channel.
//-Returned basic group chats must first be upgraded to supergroups before they can be set as a discussion group.
//-To set a returned supergroup as a discussion group, access to its old messages must be enabled using toggleSupergroupIsAllHistoryAvailable first
getSuitableDiscussionChats = Chats;

//@description Returns a list of recently inactive supergroups and channels. Can be used when the user reaches the limit on the number of joined supergroups and channels
//-and receives the error "CHANNELS_TOO_MUCH". Also, the limit can be increased with Telegram Premium
getInactiveSupergroupChats = Chats;

//@description Returns a list of channel chats that can be used as a personal chat
getSuitablePersonalChats = Chats;

//@description Returns a list of supergroup and channel chats owned by the current user that can be added to a community
getSuitableCommunityChats = Chats;


//@description Loads more topics in a channel direct messages chat administered by the current user. The loaded topics will be sent through updateDirectMessagesChatTopic.
//-Topics are sorted by their topic.order in descending order. Returns a 404 error if all topics have been loaded
//@chat_id Chat identifier of the channel direct messages chat
//@limit The maximum number of topics to be loaded.
//-For optimal performance, the number of loaded topics is chosen by TDLib and can be smaller than the specified limit, even if the end of the list is not reached
loadDirectMessagesChatTopics chat_id:int53 limit:int32 = Ok;

//@description Returns information about the topic in a channel direct messages chat administered by the current user
//@chat_id Chat identifier of the channel direct messages chat
//@topic_id Identifier of the topic to get
getDirectMessagesChatTopic chat_id:int53 topic_id:int53 = DirectMessagesChatTopic;

//@description Returns messages in the topic in a channel direct messages chat administered by the current user.
//-The messages are returned in reverse chronological order (i.e., in order of decreasing message.id)
//@chat_id Chat identifier of the channel direct messages chat
//@topic_id Identifier of the topic whose messages will be fetched
//@from_message_id Identifier of the message starting from which messages must be fetched; use 0 to get results from the last message
//@offset Specify 0 to get results from exactly the message from_message_id or a negative number from -99 to -1 to get additionally -offset newer messages
//@limit The maximum number of messages to be returned; must be positive and can't be greater than 100. If the offset is negative, then the limit must be greater than or equal to -offset.
//-For optimal performance, the number of returned messages is chosen by TDLib and can be smaller than the specified limit
getDirectMessagesChatTopicHistory chat_id:int53 topic_id:int53 from_message_id:int53 offset:int32 limit:int32 = Messages;

//@description Returns the last message sent in the topic in a channel direct messages chat administered by the current user no later than the specified date
//@chat_id Chat identifier of the channel direct messages chat
//@topic_id Identifier of the topic whose messages will be fetched
//@date Point in time (Unix timestamp) relative to which to search for messages
getDirectMessagesChatTopicMessageByDate chat_id:int53 topic_id:int53 date:int32 = Message;

//@description Deletes all messages in the topic in a channel direct messages chat administered by the current user
//@chat_id Chat identifier of the channel direct messages chat
//@topic_id Identifier of the topic whose messages will be deleted
deleteDirectMessagesChatTopicHistory chat_id:int53 topic_id:int53 = Ok;

//@description Deletes all messages between the specified dates in the topic in a channel direct messages chat administered by the current user.
//-Messages sent in the last 30 seconds will not be deleted
//@chat_id Chat identifier of the channel direct messages chat
//@topic_id Identifier of the topic whose messages will be deleted
//@min_date The minimum date of the messages to delete
//@max_date The maximum date of the messages to delete
deleteDirectMessagesChatTopicMessagesByDate chat_id:int53 topic_id:int53 min_date:int32 max_date:int32 = Ok;

//@description Changes the marked as unread state of the topic in a channel direct messages chat administered by the current user
//@chat_id Chat identifier of the channel direct messages chat
//@topic_id Topic identifier
//@is_marked_as_unread New value of is_marked_as_unread
setDirectMessagesChatTopicIsMarkedAsUnread chat_id:int53 topic_id:int53 is_marked_as_unread:Bool = Ok;

//@description Removes all pinned messages from the topic in a channel direct messages chat administered by the current user
//@chat_id Identifier of the chat
//@topic_id Topic identifier
unpinAllDirectMessagesChatTopicMessages chat_id:int53 topic_id:int53 = Ok;

//@description Removes all unread reactions in the topic in a channel direct messages chat administered by the current user
//@chat_id Identifier of the chat
//@topic_id Topic identifier
readAllDirectMessagesChatTopicReactions chat_id:int53 topic_id:int53 = Ok;

//@description Returns the total number of Telegram Stars received by the channel chat for direct messages from the given topic
//@chat_id Chat identifier of the channel direct messages chat administered by the current user
//@topic_id Identifier of the topic
getDirectMessagesChatTopicRevenue chat_id:int53 topic_id:int53 = StarCount;

//@description Allows sending unpaid messages to the given topic of the channel direct messages chat administered by the current user
//@chat_id Chat identifier
//@topic_id Identifier of the topic
//@can_send_unpaid_messages Pass true to allow unpaid messages; pass false to disallow unpaid messages
//@refund_payments Pass true to refund the user previously paid messages
toggleDirectMessagesChatTopicCanSendUnpaidMessages chat_id:int53 topic_id:int53 can_send_unpaid_messages:Bool refund_payments:Bool = Ok;


//@description Loads more Saved Messages topics. The loaded topics will be sent through updateSavedMessagesTopic. Topics are sorted by their topic.order in descending order.
//-Returns a 404 error if all topics have been loaded
//@limit The maximum number of topics to be loaded.
//-For optimal performance, the number of loaded topics is chosen by TDLib and can be smaller than the specified limit, even if the end of the list is not reached
loadSavedMessagesTopics limit:int32 = Ok;

//@description Returns messages in a Saved Messages topic. The messages are returned in reverse chronological order (i.e., in order of decreasing message.id)
//@saved_messages_topic_id Identifier of the Saved Messages topic whose messages will be fetched
//@from_message_id Identifier of the message starting from which messages must be fetched; use 0 to get results from the last message
//@offset Specify 0 to get results from exactly the message from_message_id or a negative number from -99 to -1 to get additionally -offset newer messages
//@limit The maximum number of messages to be returned; must be positive and can't be greater than 100. If the offset is negative, then the limit must be greater than or equal to -offset.
//-For optimal performance, the number of returned messages is chosen by TDLib and can be smaller than the specified limit
getSavedMessagesTopicHistory saved_messages_topic_id:int53 from_message_id:int53 offset:int32 limit:int32 = Messages;

//@description Returns the last message sent in a Saved Messages topic no later than the specified date
//@saved_messages_topic_id Identifier of the Saved Messages topic whose message will be returned
//@date Point in time (Unix timestamp) relative to which to search for messages
getSavedMessagesTopicMessageByDate saved_messages_topic_id:int53 date:int32 = Message;

//@description Deletes all messages in a Saved Messages topic @saved_messages_topic_id Identifier of the Saved Messages topic whose messages will be deleted
deleteSavedMessagesTopicHistory saved_messages_topic_id:int53 = Ok;

//@description Deletes all messages between the specified dates in a Saved Messages topic. Messages sent in the last 30 seconds will not be deleted
//@saved_messages_topic_id Identifier of the Saved Messages topic whose messages will be deleted
//@min_date The minimum date of the messages to delete
//@max_date The maximum date of the messages to delete
deleteSavedMessagesTopicMessagesByDate saved_messages_topic_id:int53 min_date:int32 max_date:int32 = Ok;

//@description Changes the pinned state of a Saved Messages topic. There can be up to getOption("pinned_saved_messages_topic_count_max") pinned topics.
//-The limit can be increased with Telegram Premium
//@saved_messages_topic_id Identifier of the Saved Messages topic to pin or unpin
//@is_pinned Pass true to pin the topic; pass false to unpin it
toggleSavedMessagesTopicIsPinned saved_messages_topic_id:int53 is_pinned:Bool = Ok;

//@description Changes the order of pinned Saved Messages topics @saved_messages_topic_ids Identifiers of the new pinned Saved Messages topics
setPinnedSavedMessagesTopics saved_messages_topic_ids:vector<int53> = Ok;


//@description Returns full information about a community @community_id Community identifier
getCommunityFullInfo community_id:int53 = CommunityFullInfo;

//@description Returns the list of communities joined by the current user
getJoinedCommunities = Communities;

//@description Creates a new community for the given chat. Returns the identifier of the created community
//@name Name of the new community
//@chat_id Identifier of the chat in the community; only chats with owned bots and owned basic group, supergroup, and channel chats are allowed;
//-basic group chats will be automatically upgraded to supergroup chats
//@is_chat_hidden Pass true if the chat will be visible only to administrators of the community
createCommunity name:string chat_id:int53 is_chat_hidden:Bool = CommunityId;

//@description Changes the name of the given community; requires can_change_info administrator right in the community
//@community_id Identifier of the community
//@name New name of the community
setCommunityName community_id:int53 name:string = Ok;

//@description Changes the photo of a community; requires can_change_info administrator right in the community
//@community_id Identifier of the community
//@photo New community photo; pass null to delete the community photo
setCommunityPhoto community_id:int53 photo:InputChatPhoto = Ok;

//@description Changes permissions of regular members in the given community; requires can_ban_members administrator right in the community
//@community_id Identifier of the community
//@permissions New permissions of the community
setCommunityPermissions community_id:int53 permissions:communityPermissions = Ok;

//@description Changes notification settings of a community
//@community_id Identifier of the community
//@notification_settings New notification settings for the community
setCommunityNotificationSettings community_id:int53 notification_settings:chatNotificationSettings = Ok;

//@description Adds a chat to a community. If the current user isn't allowed to change the list of chats in the community, then a request to add the chat
//-is sent to administrators of the community instead and the method fails with the error "COMMUNITY_REQUEST_CREATED"
//@community_id Identifier of the community
//@chat_id Identifier of the chat to add; only chats with owned bots and owned basic group, supergroup, and channel chats are allowed;
//-basic group chats will be automatically upgraded to supergroup chats. A community can have up to getOption("community_chat_count_max") supergroup and channel chats
//-and up to getOption("community_bot_count_max") chats with bots; otherwise, the method fails with the error "COMMUNITY_PEERS_TOO_MUCH"
//@is_hidden Pass true if the chat will be visible only to administrators of the community
addCommunityChat community_id:int53 chat_id:int53 is_hidden:Bool = Ok;

//@description Removes a chat from a community. Members of the chat who aren't members of other chats in the community will be removed from the community.
//-Requires owner privileges in the supergroup or channel chat, or ownership of the bot for chats with bots, or can_edit_chat_list administrator right in the community
//@community_id Identifier of the community
//@chat_id Identifier of the chat to remove
removeCommunityChat community_id:int53 chat_id:int53 = Ok;

//@description Returns pending requests to add chats to a community. Administrators of the community with can_edit_chat_list administrator right receive all requests;
//-other users receive only requests sent by them
//@community_id Identifier of the community
//@offset Offset of the first entry to return as received from the previous request; use an empty string to get the first chunk of results
//@limit The maximum number of requests to return
getCommunityAddChatRequests community_id:int53 offset:string limit:int32 = CommunityAddChatRequests;

//@description Handles a pending request to add a chat to a community; requires can_edit_chat_list administrator right in the community
//@community_id Identifier of the community
//@chat_id Identifier of the chat from the request
//@approve Pass true to approve the request and add the chat to the community; pass false to decline it.
//-If the community already has the maximum number of chats, then approval fails with the error "COMMUNITY_PEERS_TOO_MUCH"
processCommunityAddChatRequest community_id:int53 chat_id:int53 approve:Bool = Ok;

//@description Handles all pending requests to add chats to a community; requires can_edit_chat_list administrator right in the community
//@community_id Identifier of the community
//@approve Pass true to approve all requests and add the chats to the community; pass false to decline them
processCommunityAddChatRequests community_id:int53 approve:Bool = Ok;

//@description Changes whether all chats of a community are collapsed into one entry in the chat list. If the chats are expanded, then the community is removed from all chat folders
//@community_id Identifier of the community
//@are_chats_collapsed Pass true to collapse all chats of the community into one entry in the chat list
toggleCommunityAreChatsCollapsed community_id:int53 are_chats_collapsed:Bool = Ok;

//@description Bans or unbans a member of a community; requires can_ban_members administrator right in the community. A banned member is banned in all chats of the community.
//-Administrators of the community can be banned only by the owner of the community and administrators who can edit administrator rights of the member.
//-If an owner of a chat in the community is banned, then the chat is removed from the community; in this case, can_edit_chat_list administrator right is also required
//@community_id Identifier of the community
//@member_id Identifier of the member to ban or unban
//@is_banned Pass true to ban the member; pass false to unban the member
toggleCommunityMemberIsBanned community_id:int53 member_id:MessageSender is_banned:Bool = Ok;

//@description Changes administrator rights of a user in a community; requires can_promote_members administrator right in the community
//@community_id Identifier of the community
//@user_id Identifier of the user
//@rights New administrator rights of the user; pass null or rights with all fields set to false to demote the user
setCommunityMemberAdministratorRights community_id:int53 user_id:int53 rights:communityAdministratorRights = Ok;

//@description Returns chats in a community that were joined by a member of the community; requires can_ban_members administrator right in the community.
//-Can be used to show chats that will be affected by the member ban
//@community_id Identifier of the community
//@member_id Identifier of the member
getCommunityMemberChats community_id:int53 member_id:MessageSender = CommunityMemberChats;

//@description Returns the list of administrators of a community; requires administrator privileges in the community @community_id Identifier of the community
getCommunityAdministrators community_id:int53 = CommunityAdministrators;

//@description Returns members banned in a community; requires can_ban_members administrator right in the community
//@community_id Identifier of the community
//@query Query to search for
//@offset Number of members to skip
//@limit The maximum number of members to be returned; up to 200
getCommunityBannedMembers community_id:int53 query:string offset:int32 limit:int32 = CommunityBannedMembers;

//@description Deletes a community; requires owner privileges @community_id Identifier of the community
deleteCommunity community_id:int53 = Ok;


//@description Returns a list of common group chats with a given user. Chats are sorted by their type and creation date
//@user_id User identifier
//@offset_chat_id Chat identifier starting from which to return chats; use 0 for the first request
//@limit The maximum number of chats to be returned; up to 100
getGroupsInCommon user_id:int53 offset_chat_id:int53 limit:int32 = Chats;


//@description Returns messages in a chat. The messages are returned in reverse chronological order (i.e., in order of decreasing message.id).
//-For optimal performance, the number of returned messages is chosen by TDLib. This is an offline method if only_local is true
//@chat_id Chat identifier
//@from_message_id Identifier of the message starting from which history must be fetched; use 0 to get results from the last message
//@offset Specify 0 to get results from exactly the message from_message_id or a negative number from -99 to -1 to get additionally -offset newer messages
//@limit The maximum number of messages to be returned; must be positive and can't be greater than 100. If the offset is negative, then the limit must be greater than or equal to -offset.
//-For optimal performance, the number of returned messages is chosen by TDLib and can be smaller than the specified limit
//@only_local Pass true to get only messages that are available without sending network requests
getChatHistory chat_id:int53 from_message_id:int53 offset:int32 limit:int32 only_local:Bool = Messages;

//@description Returns messages from the newsfeed in reverse chronological order. The newsfeed contains messages from all channels joined by the current user,
//-including the channels hidden from chat lists, or only from the channels in a chat folder.
//-Can be used only if getOption("is_newsfeed_available"). If getOption("need_premium_for_newsfeed"), then the method can be used only by Telegram Premium users
//@chat_folder_id Identifier of the chat folder from whose channels messages must be returned; pass 0 to get messages from all joined channels
//@from_position Position of the message starting from which messages must be returned; pass null to get results from the newest message. Ignored if from_read_position is true
//@from_read_position Pass true to get results starting from the position of the last read message
//@offset Specify 0 to get results from exactly the specified position or a negative number from -99 to -1 to get additionally -offset newer messages
//@limit The maximum number of messages to be returned; must be positive and can't be greater than 100. If the offset is negative, then the limit must be
//-greater than or equal to -offset. For optimal performance, the number of returned messages is chosen by the server and can be smaller than the specified limit
getNewsfeed chat_folder_id:int32 from_position:newsfeedPosition from_read_position:Bool offset:int32 limit:int32 = Messages;

//@description Marks messages in the newsfeed as read up to the specified position
//@chat_folder_id Identifier of the chat folder whose newsfeed is read; pass 0 to read the newsfeed of all joined channels
//@position Position of the last read message in the newsfeed
readNewsfeed chat_folder_id:int32 position:newsfeedPosition = Ok;

//@description Returns recommended messages from channels for the newsfeed. Can be used only if getOption("is_newsfeed_available").
//-If getOption("need_premium_for_newsfeed"), then the method can be used only by Telegram Premium users
//@limit The maximum number of messages to be returned; 1-200
//@refresh Pass true if the user explicitly requested to refresh the recommendations
getRecommendedNewsfeed limit:int32 refresh:Bool = NewsfeedRecommendations;

//@description Returns recommended messages from channels for the newsfeed that are relevant to a query. Can be used only if getOption("is_newsfeed_available").
//-If getOption("need_premium_for_newsfeed"), then the method can be used only by Telegram Premium users
//@query Query to search for; must be non-empty
//@limit The maximum number of messages to be returned; 1-200
searchRecommendedNewsfeed query:string limit:int32 = NewsfeedRecommendations;

//@description Returns the list of interest categories, which are used to recommend messages for the newsfeed, and the categories chosen by the current user
getNewsfeedInterestCategories = NewsfeedInterestCategories;

//@description Changes the list of interest categories chosen by the current user, which are used to recommend messages for the newsfeed
//@category_ids Identifiers of the chosen interest categories; replaces the previously chosen categories
setNewsfeedInterestCategories category_ids:vector<int32> = Ok;

//@description Informs the server whether a recommended message from the newsfeed is interesting to the current user. The information is used to improve recommendations
//@chat_id Identifier of the channel chat that sent the message
//@message_id Identifier of the message
//@is_interesting Pass true if the message is interesting to the user; pass false if the message isn't interesting to the user
setNewsfeedMessageInterest chat_id:int53 message_id:int53 is_interesting:Bool = Ok;

//@description Informs TDLib about an action with a message or a chat from the newsfeed that can't be observed by the server
//@chat_id Identifier of the channel chat
//@message_id Identifier of the message; pass 0 for newsfeedActionHideChat and newsfeedActionOpenChat if the action isn't related to a message
//@action The action
//@duration_ms Duration of the action, in milliseconds; for example, the time before returning to the app after a link was opened or the duration of media viewing; 0 if unknown
//@source Source of the action; pass null if unknown
//@recommendation The newsfeed recommendation that led to the action; pass null if the action isn't related to a recommendation
sendNewsfeedEvent chat_id:int53 message_id:int53 action:NewsfeedAction duration_ms:int32 source:MessageSource recommendation:newsfeedRecommendation = Ok;

//@description Returns messages in a message thread of a message. Can be used only if messageProperties.can_get_message_thread == true.
//-The message thread of a channel message is in the channel's linked supergroup.
//-The messages are returned in reverse chronological order (i.e., in order of decreasing message.id). For optimal performance, the number of returned messages is chosen by TDLib
//@chat_id Chat identifier
//@message_id Identifier of the message whose thread history needs to be returned
//@from_message_id Identifier of the message starting from which history must be fetched; use 0 to get results from the last message
//@offset Specify 0 to get results from exactly the message from_message_id or a negative number from -99 to -1 to get additionally -offset newer messages
//@limit The maximum number of messages to be returned; must be positive and can't be greater than 100. If the offset is negative, then the limit must be greater than or equal to -offset.
//-For optimal performance, the number of returned messages is chosen by TDLib and can be smaller than the specified limit
getMessageThreadHistory chat_id:int53 message_id:int53 from_message_id:int53 offset:int32 limit:int32 = Messages;

//@description Deletes all messages in the chat. Use the chat.can_be_deleted_only_for_self and chat.can_be_deleted_for_all_users fields to find whether and how the method can be applied to the chat
//@chat_id Chat identifier
//@remove_from_chat_list Pass true to remove the chat from all chat lists
//@revoke Pass true to delete chat history for all users
deleteChatHistory chat_id:int53 remove_from_chat_list:Bool revoke:Bool = Ok;

//@description Deletes a chat along with all messages in the corresponding chat for all chat members. For group chats, this will release the usernames and remove all members.
//-Use the field chat.can_be_deleted_for_all_users to find whether the method can be applied to the chat
//@chat_id Chat identifier
deleteChat chat_id:int53 = Ok;

//@description Searches for messages with given words in the chat. Returns the results in reverse chronological order, i.e., in order of decreasing message.id.
//-Cannot be used in secret chats with a non-empty query
//-(searchSecretMessages must be used instead), or without an enabled message database.
//-For optimal performance, the number of returned messages is chosen by TDLib and can be smaller than the specified limit.
//-A combination of query, sender_id, filter, and topic_id search criteria is expected to be supported only if it is required for the official Telegram application implementation
//@chat_id Identifier of the chat in which to search messages
//@topic_id Pass a topic identifier to search messages only in a specific topic; pass null to search for messages in all topics
//@query Query to search for
//@sender_id Identifier of the sender of messages to search for; pass null to search for messages from any sender. Not supported in secret chats
//@from_message_id Identifier of the message starting from which history must be fetched; use 0 to get results from the last message
//@offset Specify 0 to get results from exactly the message from_message_id or a negative number to get the specified message and some newer messages
//@limit The maximum number of messages to be returned; must be positive and can't be greater than 100. If the offset is negative, then the limit must be greater than -offset.
//-For optimal performance, the number of returned messages is chosen by TDLib and can be smaller than the specified limit
//@filter Additional filter for messages to search; pass null to search for all messages
searchChatMessages chat_id:int53 topic_id:MessageTopic query:string sender_id:MessageSender from_message_id:int53 offset:int32 limit:int32 filter:SearchMessagesFilter = FoundChatMessages;

//@description Searches for messages in all chats except secret chats. Returns the results in reverse chronological order (i.e., in order of decreasing (message.date, message.chat_id, message.id)).
//-For optimal performance, the number of returned messages is chosen by TDLib and can be smaller than the specified limit
//@chat_list Chat list in which to search messages; pass null to search in all chats regardless of their chat list. Only Main and Archive chat lists are supported
//@query Query to search for
//@offset Offset of the first entry to return as received from the previous request; use an empty string to get the first chunk of results
//@limit The maximum number of messages to be returned; up to 100. For optimal performance, the number of returned messages is chosen by TDLib and can be smaller than the specified limit
//@filter Additional filter for messages to search; pass null to search for all messages. Filters searchMessagesFilterMention, searchMessagesFilterUnreadMention, searchMessagesFilterUnreadReaction,
//-searchMessagesFilterUnreadPollVote, searchMessagesFilterFailedToSend, and searchMessagesFilterPinned are unsupported in this function
//@chat_type_filter Additional filter for the type of the chat of the searched messages; pass null to search for messages in all chats
//@min_date If not 0, the minimum date of the messages to return
//@max_date If not 0, the maximum date of the messages to return
searchMessages chat_list:ChatList query:string offset:string limit:int32 filter:SearchMessagesFilter chat_type_filter:SearchMessagesChatTypeFilter min_date:int32 max_date:int32 = FoundMessages;

//@description Searches for messages in secret chats. Returns the results in reverse chronological order. For optimal performance, the number of returned messages is chosen by TDLib
//@chat_id Identifier of the chat in which to search. Specify 0 to search in all secret chats
//@query Query to search for. If empty, searchChatMessages must be used instead
//@offset Offset of the first entry to return as received from the previous request; use an empty string to get the first chunk of results
//@limit The maximum number of messages to be returned; up to 100. For optimal performance, the number of returned messages is chosen by TDLib and can be smaller than the specified limit
//@filter Additional filter for messages to search; pass null to search for all messages
searchSecretMessages chat_id:int53 query:string offset:string limit:int32 filter:SearchMessagesFilter = FoundMessages;

//@description Searches for messages tagged by the given reaction and with the given words in the Saved Messages chat; for Telegram Premium users only.
//-Returns the results in reverse chronological order, i.e., in order of decreasing message.id.
//-For optimal performance, the number of returned messages is chosen by TDLib and can be smaller than the specified limit
//@saved_messages_topic_id If not 0, only messages in the specified Saved Messages topic will be considered; pass 0 to consider all messages
//@tag Tag to search for; pass null to return all suitable messages
//@query Query to search for
//@from_message_id Identifier of the message starting from which messages must be fetched; use 0 to get results from the last message
//@offset Specify 0 to get results from exactly the message from_message_id or a negative number to get the specified message and some newer messages
//@limit The maximum number of messages to be returned; must be positive and can't be greater than 100. If the offset is negative, then the limit must be greater than -offset.
//-For optimal performance, the number of returned messages is chosen by TDLib and can be smaller than the specified limit
searchSavedMessages saved_messages_topic_id:int53 tag:ReactionType query:string from_message_id:int53 offset:int32 limit:int32 = FoundChatMessages;

//@description Searches for call and group call messages. Returns the results in reverse chronological order (i.e., in order of decreasing message.id).
//-For optimal performance, the number of returned messages is chosen by TDLib
//@offset Offset of the first entry to return as received from the previous request; use an empty string to get the first chunk of results
//@limit The maximum number of messages to be returned; up to 100. For optimal performance, the number of returned messages is chosen by TDLib and can be smaller than the specified limit
//@only_missed Pass true to search only for messages with missed/declined calls
searchCallMessages offset:string limit:int32 only_missed:Bool = FoundMessages;

//@description Searches for outgoing messages with content of the type messageDocument in all chats except secret chats. Returns the results in reverse chronological order
//@query Query to search for in document file name and message caption
//@limit The maximum number of messages to be returned; up to 100
searchOutgoingDocumentMessages query:string limit:int32 = FoundMessages;

//@description Checks public post search limits without actually performing the search @query Query that will be searched for
getPublicPostSearchLimits query:string = PublicPostSearchLimits;

//@description Searches for public channel posts using the given query. For optimal performance, the number of returned messages is chosen by TDLib and can be smaller than the specified limit
//@query Query to search for
//@offset Offset of the first entry to return as received from the previous request; use an empty string to get the first chunk of results
//@limit The maximum number of messages to be returned; up to 100. For optimal performance, the number of returned messages is chosen by TDLib and can be smaller than the specified limit
//@star_count The Telegram Star amount the user agreed to pay for the search; pass 0 for free searches
searchPublicPosts query:string offset:string limit:int32 star_count:int53 = FoundPublicPosts;

//@description Searches for public channel posts containing the given hashtag or cashtag.
//-For optimal performance, the number of returned messages is chosen by TDLib and can be smaller than the specified limit
//@tag Hashtag or cashtag to search for
//@offset Offset of the first entry to return as received from the previous request; use an empty string to get the first chunk of results
//@limit The maximum number of messages to be returned; up to 100. For optimal performance, the number of returned messages is chosen by TDLib and can be smaller than the specified limit
searchPublicMessagesByTag tag:string offset:string limit:int32 = FoundMessages;

//@description Searches for public stories containing the given hashtag or cashtag.
//-For optimal performance, the number of returned stories is chosen by TDLib and can be smaller than the specified limit
//@story_poster_chat_id Identifier of the chat that posted the stories to search for; pass 0 to search stories in all chats
//@tag Hashtag or cashtag to search for
//@offset Offset of the first entry to return as received from the previous request; use an empty string to get the first chunk of results
//@limit The maximum number of stories to be returned; up to 100. For optimal performance, the number of returned stories is chosen by TDLib and can be smaller than the specified limit
searchPublicStoriesByTag story_poster_chat_id:int53 tag:string offset:string limit:int32 = FoundStories;

//@description Searches for public stories by the given address location. For optimal performance, the number of returned stories is chosen by TDLib and can be smaller than the specified limit
//@address Address of the location
//@offset Offset of the first entry to return as received from the previous request; use an empty string to get the first chunk of results
//@limit The maximum number of stories to be returned; up to 100. For optimal performance, the number of returned stories is chosen by TDLib and can be smaller than the specified limit
searchPublicStoriesByLocation address:locationAddress offset:string limit:int32 = FoundStories;

//@description Searches for public stories from the given venue. For optimal performance, the number of returned stories is chosen by TDLib and can be smaller than the specified limit
//@venue_provider Provider of the venue
//@venue_id Identifier of the venue in the provider database
//@offset Offset of the first entry to return as received from the previous request; use an empty string to get the first chunk of results
//@limit The maximum number of stories to be returned; up to 100. For optimal performance, the number of returned stories is chosen by TDLib and can be smaller than the specified limit
searchPublicStoriesByVenue venue_provider:string venue_id:string offset:string limit:int32 = FoundStories;

//@description Returns recently searched for hashtags or cashtags by their prefix
//@tag_prefix Prefix of hashtags or cashtags to return
//@limit The maximum number of items to be returned
getSearchedForTags tag_prefix:string limit:int32 = Hashtags;

//@description Removes a hashtag or a cashtag from the list of recently searched for hashtags or cashtags @tag Hashtag or cashtag to delete
removeSearchedForTag tag:string = Ok;

//@description Clears the list of recently searched for hashtags or cashtags
//@clear_cashtags Pass true to clear the list of recently searched for cashtags; otherwise, the list of recently searched for hashtags will be cleared
clearSearchedForTags clear_cashtags:Bool = Ok;

//@description Deletes all call messages @revoke Pass true to delete the messages for all users
deleteAllCallMessages revoke:Bool = Ok;

//@description Returns information about the recent live locations of chat members that were sent to the chat. Returns at most one live location message per user
//@chat_id Chat identifier
//@limit The maximum number of messages to be returned
searchChatRecentLocationMessages chat_id:int53 limit:int32 = Messages;

//@description Returns the last message sent in a chat no later than the specified date. Returns a 404 error if such a message doesn't exist
//@chat_id Chat identifier
//@date Point in time (Unix timestamp) relative to which to search for messages
getChatMessageByDate chat_id:int53 date:int32 = Message;

//@description Returns sparse positions of messages of the specified type in the chat to be used for Shared Media scroll implementation.
//-Returns the results in reverse chronological order (i.e., in order of decreasing message_id).
//-Cannot be used in secret chats or with the searchMessagesFilterFailedToSend filter without an enabled message database
//@chat_id Identifier of the chat in which to return information about message positions
//@filter Filter for message content. Filters searchMessagesFilterEmpty, searchMessagesFilterMention, searchMessagesFilterUnreadMention, searchMessagesFilterUnreadReaction,
//-and searchMessagesFilterUnreadPollVote are unsupported in this function
//@from_message_id The message identifier from which to return information about message positions
//@limit The expected number of message positions to be returned; 50-2000. A smaller number of positions can be returned if there are not enough appropriate messages
//@saved_messages_topic_id If not 0, only messages in the specified Saved Messages topic will be considered; pass 0 to consider all messages, or for chats other than Saved Messages
getChatSparseMessagePositions chat_id:int53 filter:SearchMessagesFilter from_message_id:int53 limit:int32 saved_messages_topic_id:int53 = MessagePositions;

//@description Returns information about the next messages of the specified type in the chat split by days.
//-Returns the results in reverse chronological order. Can return a partial result for the last returned day.
//-The behavior of this method depends on the value of the option "utc_time_offset"
//@chat_id Identifier of the chat in which to return information about messages
//@topic_id Pass a topic identifier to get the result only in a specific topic; pass null to get the result in all topics; forum topics and message threads aren't supported
//@filter Filter for message content. Filters searchMessagesFilterEmpty, searchMessagesFilterMention, searchMessagesFilterUnreadMention, searchMessagesFilterUnreadReaction,
//-and searchMessagesFilterUnreadPollVote are unsupported in this function
//@from_message_id The message identifier from which to return information about messages; use 0 to get results from the last message
getChatMessageCalendar chat_id:int53 topic_id:MessageTopic filter:SearchMessagesFilter from_message_id:int53 = MessageCalendar;

//@description Returns the approximate number of messages of the specified type in the chat or its topic
//@chat_id Identifier of the chat in which to count messages
//@topic_id Pass a topic identifier to get the number of messages only in a specific topic; pass null to get the number of messages in all topics; message threads aren't supported
//@filter Filter for message content; searchMessagesFilterEmpty is unsupported in this function
//@return_local Pass true to get the number of messages without sending network requests, or -1 if the number of messages is unknown locally
getChatMessageCount chat_id:int53 topic_id:MessageTopic filter:SearchMessagesFilter return_local:Bool = Count;

//@description Returns approximate numbers of messages of the specified types in the chat or its topic
//@chat_id Identifier of the chat in which to count messages
//@topic_id Pass a topic identifier to get the numbers of messages only in a specific topic; pass null to get the numbers of messages in all topics; message threads aren't supported
//@filters Filters for message content; searchMessagesFilterEmpty is unsupported in this function
//@return_local Pass true to get the numbers of messages without sending network requests; -1 is returned for the numbers of messages, which are unknown locally
getChatMessageCounts chat_id:int53 topic_id:MessageTopic filters:vector<SearchMessagesFilter> return_local:Bool = ChatMessageCounts;

//@description Returns the approximate 1-based position of a message among messages that can be found by the specified filter in the chat and topic. Cannot be used in secret chats
//@chat_id Identifier of the chat in which to find the message position
//@topic_id Pass a topic identifier to get the position among messages only in a specific topic; pass null to get the position among all chat messages; message threads aren't supported
//@filter Filter for message content; searchMessagesFilterEmpty, searchMessagesFilterUnreadMention, searchMessagesFilterUnreadReaction, searchMessagesFilterUnreadPollVote,
//-and searchMessagesFilterFailedToSend are unsupported in this function
//@message_id Message identifier
getChatMessagePosition chat_id:int53 topic_id:MessageTopic filter:SearchMessagesFilter message_id:int53 = Count;

//@description Returns all scheduled messages in a chat. The messages are returned in reverse chronological order (i.e., in order of decreasing message.id) @chat_id Chat identifier
getChatScheduledMessages chat_id:int53 = Messages;

//@description Returns sponsored messages to be shown in a chat; for channel chats and chats with bots only @chat_id Identifier of the chat
getChatSponsoredMessages chat_id:int53 = SponsoredMessages;

//@description Informs TDLib that the user opened the sponsored chat via the button, the name, the chat photo, a mention in the sponsored message text, or the media in the sponsored message
//@chat_id Chat identifier of the sponsored message
//@message_id Identifier of the sponsored message
//@is_media_click Pass true if the media was clicked in the sponsored message
//@from_fullscreen Pass true if the user expanded the video from the sponsored message fullscreen before the click
clickChatSponsoredMessage chat_id:int53 message_id:int53 is_media_click:Bool from_fullscreen:Bool = Ok;

//@description Reports a sponsored message to Telegram moderators
//@chat_id Chat identifier of the sponsored message
//@message_id Identifier of the sponsored message
//@option_id Option identifier chosen by the user; leave empty for the initial request
reportChatSponsoredMessage chat_id:int53 message_id:int53 option_id:bytes = ReportSponsoredResult;

//@description Returns sponsored chats to be shown in the search results @query Query the user searches for
getSearchSponsoredChats query:string = SponsoredChats;

//@description Informs TDLib that the user fully viewed a sponsored chat @sponsored_chat_unique_id Unique identifier of the sponsored chat
viewSponsoredChat sponsored_chat_unique_id:int53 = Ok;

//@description Informs TDLib that the user opened a sponsored chat @sponsored_chat_unique_id Unique identifier of the sponsored chat
openSponsoredChat sponsored_chat_unique_id:int53 = Ok;

//@description Reports a sponsored chat to Telegram moderators
//@sponsored_chat_unique_id Unique identifier of the sponsored chat
//@option_id Option identifier chosen by the user; leave empty for the initial request
reportSponsoredChat sponsored_chat_unique_id:int53 option_id:bytes = ReportSponsoredResult;

//@description Returns advertisements to be shown while a video from a message is watched. Available only if messageProperties.can_get_video_advertisements
//@chat_id Identifier of the chat with the message
//@message_id Identifier of the message
getVideoMessageAdvertisements chat_id:int53 message_id:int53 = VideoMessageAdvertisements;

//@description Informs TDLib that the user viewed a video message advertisement @advertisement_unique_id Unique identifier of the advertisement
viewVideoMessageAdvertisement advertisement_unique_id:int53 = Ok;

//@description Informs TDLib that the user clicked a video message advertisement @advertisement_unique_id Unique identifier of the advertisement
clickVideoMessageAdvertisement advertisement_unique_id:int53 = Ok;

//@description Reports a video message advertisement to Telegram moderators
//@advertisement_unique_id Unique identifier of the advertisement
//@option_id Option identifier chosen by the user; leave empty for the initial request
reportVideoMessageAdvertisement advertisement_unique_id:int53 option_id:bytes = ReportSponsoredResult;

//@description Returns sponsored messages to be shown in the newsfeed. If all received sponsored messages were shown, then the method must be called again to receive more
//-sponsored messages. If no sponsored messages were received, then the method must not be called again until the newsfeed is reopened. If no sponsored message was shown before
//-the end of the newsfeed, then the first one must be shown after the last message
//@for_recommendations Pass true to get sponsored messages for the newsfeed returned by getRecommendedNewsfeed; pass false to get them for the newsfeed returned by getNewsfeed
getNewsfeedSponsoredMessages for_recommendations:Bool = NewsfeedSponsoredMessages;

//@description Informs TDLib that the user viewed a sponsored message from the newsfeed @message_id Identifier of the sponsored message
viewNewsfeedSponsoredMessage message_id:int53 = Ok;

//@description Informs TDLib that the user opened the sponsored chat from a sponsored message in the newsfeed via the button, the name, the chat photo,
//-a mention in the sponsored message text, or the media in the sponsored message
//@message_id Identifier of the sponsored message
//@is_media_click Pass true if the media was clicked in the sponsored message
//@from_fullscreen Pass true if the user expanded the video from the sponsored message fullscreen before the click
clickNewsfeedSponsoredMessage message_id:int53 is_media_click:Bool from_fullscreen:Bool = Ok;

//@description Reports a sponsored message from the newsfeed to Telegram moderators
//@message_id Identifier of the sponsored message
//@option_id Option identifier chosen by the user; leave empty for the initial request
reportNewsfeedSponsoredMessage message_id:int53 option_id:bytes = ReportSponsoredResult;


//@description Removes an active notification from the notification list. Needs to be called only if the notification is removed by the current user
//@notification_group_id Identifier of the notification group to which the notification belongs
//@notification_id Identifier of the removed notification
removeNotification notification_group_id:int32 notification_id:int32 = Ok;

//@description Removes a group of active notifications. Needs to be called only if the notification group is removed by the current user
//@notification_group_id Notification group identifier
//@max_notification_id The maximum identifier of removed notifications
removeNotificationGroup notification_group_id:int32 max_notification_id:int32 = Ok;


//@description Returns an HTTPS link to a message in a chat.
//-Available only if messageProperties.can_get_link, or if messageProperties.can_get_media_timestamp_links and a media timestamp link is generated. This is an offline method
//@chat_id Identifier of the chat to which the message belongs
//@message_id Identifier of the message
//@media_timestamp If not 0, timestamp from which the video/audio/video note/voice note/story playing must start, in seconds. The media can be in the message content or in its link preview
//@checklist_task_id If not 0, identifier of the checklist task in the message to be linked
//@poll_option_id If not empty, identifier of the poll option in the message to be linked
//@for_album Pass true to create a link for the whole media album
//@in_message_thread Pass true to create a link to the message as a channel post comment, in a message thread, or a forum topic
getMessageLink chat_id:int53 message_id:int53 media_timestamp:int32 checklist_task_id:int32 poll_option_id:string for_album:Bool in_message_thread:Bool = MessageLink;

//@description Returns HTML code for embedding the message. Available only if messageProperties.can_get_embedding_code
//@chat_id Identifier of the chat to which the message belongs
//@message_id Identifier of the message
//@for_album Pass true to return HTML code for embedding the whole media album
getMessageEmbeddingCode chat_id:int53 message_id:int53 for_album:Bool = Text;

//@description Returns information about a public or private message link. Can be called for any internal link of the type internalLinkTypeMessage @url The message link
getMessageLinkInfo url:string = MessageLinkInfo;


//@description Creates a custom text composition style. May return an error with a message "TONES_SAVED_TOO_MANY" if the maximum number of added custom styles has been reached
//@title Title of the style; 1-getOption("text_composition_style_title_length_max") characters
//@custom_emoji_id Identifier of the custom emoji corresponding to the style
//@prompt Prompt that will be used for text composition; 1-getOption("text_composition_style_prompt_length_max") characters
//@show_creator Pass true if the current user must be shown as the creator of the style
createTextCompositionStyle title:string custom_emoji_id:int64 prompt:string show_creator:Bool = TextCompositionStyle;

//@description Edits a custom text composition style that was created by the current user
//@name Name of the style
//@title Title of the style; 1-getOption("text_composition_style_title_length_max") characters
//@custom_emoji_id Identifier of the custom emoji corresponding to the style
//@prompt Prompt that will be used for text composition; 1-getOption("text_composition_style_prompt_length_max") characters
//@show_creator Pass true if the current user must be shown as the creator of the style
editTextCompositionStyle name:string title:string custom_emoji_id:int64 prompt:string show_creator:Bool = TextCompositionStyle;

//@description Deletes a custom text composition style that was created by the current user
//@name Name of the style
deleteTextCompositionStyle name:string = Ok;

//@description Searches for a custom text composition style by its name @name Name of the style
searchTextCompositionStyle name:string = TextCompositionStyle;

//@description Returns an example of usage of a custom text composition style
//@name Name of the style
//@example_number 0-based unique number of the requested example; must be non-negative and less than getOption("text_composition_style_example_count")
getTextCompositionStyleExample name:string example_number:int32 = TextCompositionStyleExample;

//@description Adds a custom text composition style to the list of styles used by the user. May return an error with a message "TONES_SAVED_TOO_MANY"
//-if the maximum number of added custom styles getOption("added_text_composition_style_count_max") has been reached
//@name Name of the style
addTextCompositionStyle name:string = Ok;

//@description Removes a custom text composition style from the list of styles used by the user. If the style was created by the current user, then it can only be deleted
//@name Name of the style
removeTextCompositionStyle name:string = Ok;

//@description Translates a text to the given language; must not be used in secret chats. If the current user is a Telegram Premium user, then text formatting is preserved
//@text Text to translate
//@to_language_code Language code of the language to which the message is translated. Must be one of
//-"af", "sq", "am", "ar", "hy", "az", "eu", "be", "bn", "bs", "bg", "ca", "ceb", "zh-CN", "zh", "zh-Hans", "zh-TW", "zh-Hant", "co", "hr", "cs", "da", "nl", "en", "eo", "et",
//-"fi", "fr", "fy", "gl", "ka", "de", "el", "gu", "ht", "ha", "haw", "he", "iw", "hi", "hmn", "hu", "is", "ig", "id", "in", "ga", "it", "ja", "jv", "kn", "kk", "km", "rw", "ko",
//-"ku", "ky", "lo", "la", "lv", "lt", "lb", "mk", "mg", "ms", "ml", "mt", "mi", "mr", "mn", "my", "ne", "no", "ny", "or", "ps", "fa", "pl", "pt", "pt-BR", "pa", "ro", "ru", "sm", "gd", "sr",
//-"st", "sn", "sd", "si", "sk", "sl", "so", "es", "su", "sw", "sv", "tl", "tg", "ta", "tt", "te", "th", "tr", "tk", "uk", "ur", "ug", "uz", "vi", "cy", "xh", "yi", "ji", "yo", "zu"
//@tone Tone of the translation; must be one of "", "formal", "neutral", or "casual"; defaults to "neutral"
translateText text:formattedText to_language_code:string tone:string = FormattedText;

//@description Translates a rich message to the given language
//@message Rich message to translate
//@to_language_code Language code of the language to which the message is translated. See translateText.to_language_code for the list of supported values
//@tone Tone of the translation; see translateText.tone for the list of supported values
translateRichMessage message:inputRichMessage to_language_code:string tone:string = RichMessage;

//@description Extracts the text or caption of the given message and translates it to the given language; must not be used in secret chats.
//-If the current user is a Telegram Premium user, then text formatting is preserved
//@chat_id Identifier of the chat to which the message belongs
//@message_id Identifier of the message
//@to_language_code Language code of the language to which the message is translated. See translateText.to_language_code for the list of supported values
//@tone Tone of the translation; see translateText.tone for the list of supported values
translateMessageText chat_id:int53 message_id:int53 to_language_code:string tone:string = FormattedText;

//@description Extracts the rich message of the given message and translates it to the given language
//@chat_id Identifier of the chat to which the message belongs
//@message_id Identifier of the message
//@to_language_code Language code of the language to which the message is translated. See translateText.to_language_code for the list of supported values
//@tone Tone of the translation; see translateText.tone for the list of supported values
translateMessageRichMessage chat_id:int53 message_id:int53 to_language_code:string tone:string = RichMessage;

//@description Summarizes the content of the message with a non-empty summary_language_code
//@chat_id Identifier of the chat to which the message belongs
//@message_id Identifier of the message
//@translate_to_language_code Pass a language code to which the summary will be translated; pass an empty string if translation isn't needed.
//-See translateText.to_language_code for the list of supported values
//@tone Tone of the summarization; see translateText.tone for the list of supported values
summarizeMessage chat_id:int53 message_id:int53 translate_to_language_code:string tone:string = FormattedText;

//@description Changes text using an AI model; must not be used in secret chats. May return an error with a message "AICOMPOSE_FLOOD_PREMIUM" if Telegram Premium is required to send further requests
//@text The original text
//@translate_to_language_code Pass a language code to which the text will be translated; pass an empty string if translation isn't needed.
//-See translateText.to_language_code for the list of supported values
//@style_name Name of the style of the resulting text; handle updateTextCompositionStyles to get the list of supported styles; pass an empty string to keep the current style of the text
//@add_emojis Pass true to add emoji to the text
composeTextWithAi text:formattedText translate_to_language_code:string style_name:string add_emojis:Bool = FormattedText;

//@description Changes a rich message using an AI model. May return an error with a message "AICOMPOSE_FLOOD_PREMIUM" if Telegram Premium is required to send further requests
//@message The original message
//@translate_to_language_code Pass a language code to which the text will be translated; pass an empty string if translation isn't needed.
//-See translateText.to_language_code for the list of supported values
//@style_name Name of the style of the resulting text; handle updateTextCompositionStyles to get the list of supported styles;
//-pass an empty string to keep the current style of the text or if a custom prompt is used
//@custom_prompt Custom prompt that will be used instead of style_name; 0-getOption("text_composition_style_prompt_length_max") characters
//@add_emojis Pass true to add emoji to the text
composeRichMessageWithAi message:inputRichMessage translate_to_language_code:string style_name:string custom_prompt:string add_emojis:Bool = RichMessage;

//@description Creates a new rich message using an AI model. May return an error with a message "AICOMPOSE_FLOOD_PREMIUM" if Telegram Premium is required to send further requests
//@prompt Prompt that will be used to create the message; 1-getOption("text_composition_style_prompt_length_max") characters
//@language_code Pass a language code in which the text will be created
//@add_emojis Pass true to add emoji to the text
createRichMessageWithAi prompt:string language_code:string add_emojis:Bool = RichMessage;

//@description Fixes text using an AI model; must not be used in secret chats. May return an error with a message "AICOMPOSE_FLOOD_PREMIUM" if Telegram Premium is required to send further requests
//@text The original text
fixTextWithAi text:formattedText = FixedText;

//@description Fixes a rich message using an AI model. May return an error with a message "AICOMPOSE_FLOOD_PREMIUM" if Telegram Premium is required to send further requests
//@message The original message
fixRichMessageWithAi message:inputRichMessage = RichMessage;

//@description Fixes text received as a result of speech recognition using an AI model by correcting recognition errors and adding punctuation; must not be used in secret chats.
//-May return an error with a message "AICOMPOSE_FLOOD_PREMIUM" if Telegram Premium is required to send further requests
//@text The recognized text
fixRecognizedTextWithAi text:formattedText = FormattedText;

//@description Fixes a rich message with text received as a result of speech recognition using an AI model by correcting recognition errors and adding punctuation.
//-May return an error with a message "AICOMPOSE_FLOOD_PREMIUM" if Telegram Premium is required to send further requests
//@message The message with the recognized text
fixRecognizedRichMessageWithAi message:inputRichMessage = RichMessage;

//@description Recognizes speech in a video note or a voice note message
//@chat_id Identifier of the chat to which the message belongs
//@message_id Identifier of the message. Use messageProperties.can_recognize_speech to check whether the message is suitable
recognizeSpeech chat_id:int53 message_id:int53 = Ok;

//@description Rates recognized speech in a video note or a voice note message
//@chat_id Identifier of the chat to which the message belongs
//@message_id Identifier of the message
//@is_good Pass true if the speech recognition is good
rateSpeechRecognition chat_id:int53 message_id:int53 is_good:Bool = Ok;

//@description Recognizes speech in an audio file and returns the recognized text; for Telegram Premium users only, unless a speech recognition trial is available;
//-must not be used in secret chats. The file must be in OGG format with the Opus codec and must have a size of up to 1 MB
//@audio_file The audio file
//@recognition_id Unique identifier of the speech recognition, which will be used in updateSpeechRecognitionInFile to send partially recognized text; pass 0 if partial results aren't needed
recognizeSpeechInFile audio_file:InputFile recognition_id:int64 = Text;

//@description Returns the 1-3 most probable languages of speech in voice notes @chat_id Identifier of the chat; pass 0 if none
getSpeechRecognitionLanguages chat_id:int53 = SpeechRecognitionLanguages;

//@description Returns the newest models for on-device speech recognition supported by the given version of the speech recognition library,
//-including models for speech language and voice activity detection. If the request fails or no models are returned, then built-in models or recognizeSpeech
//-must be used instead. The method is supposed to be called after an application update, before the first on-device speech recognition, and from application settings.
//-On-device speech recognition can be used only if getOption("can_recognize_speech") is true
//@version Version of the speech recognition library built into the application; must be positive
getSpeechRecognitionModels version:int32 = SpeechRecognitionModels;


//@description Returns the list of message sender identifiers that can be used to send messages in a chat @chat_id Chat identifier
getChatAvailableMessageSenders chat_id:int53 = ChatMessageSenders;

//@description Selects a message sender to send messages in a chat @chat_id Chat identifier @message_sender_id New message sender for the chat
setChatMessageSender chat_id:int53 message_sender_id:MessageSender = Ok;

//@description Sends a message. Returns the sent message
//@chat_id Target chat
//@topic_id Topic in which the message will be sent; pass null if none
//@reply_to Information about the message or story to be replied to; pass null if none
//@options Options to be used to send the message; pass null to use default options
//@reply_markup Markup for replying to the message; pass null if none; for bots only
//@input_message_content The content of the message to be sent
sendMessage chat_id:int53 topic_id:MessageTopic reply_to:InputMessageReplyTo options:messageSendOptions reply_markup:ReplyMarkup input_message_content:InputMessageContent = Message;

//@description Sends 2-10 messages grouped together into an album. Currently, only audio, document, photo, and video messages can be grouped into an album.
//-Documents and audio files can only be grouped in an album with messages of the same type. Returns the sent messages
//@chat_id Target chat
//@topic_id Topic in which the messages will be sent; pass null if none
//@reply_to Information about the message or story to be replied to; pass null if none
//@options Options to be used to send the messages; pass null to use default options
//@input_message_contents Contents of messages to be sent. At most 10 messages can be added to an album. All messages must have the same value of show_caption_above_media
sendMessageAlbum chat_id:int53 topic_id:MessageTopic reply_to:InputMessageReplyTo options:messageSendOptions input_message_contents:vector<InputMessageContent> = Messages;

//@description Invites a bot to a chat (if it is not yet a member) and sends it the /start command; requires can_invite_users member right.
//-Bots can't be invited to a private chat other than the chat with the bot.
//-Bots can't be invited to channels (although they can be added as admins) and secret chats. Returns the sent message
//@bot_user_id Identifier of the bot
//@chat_id Identifier of the target chat
//@parameter A hidden parameter sent to the bot for deep linking purposes (https://core.telegram.org/bots#deep-linking)
sendBotStartMessage bot_user_id:int53 chat_id:int53 parameter:string = Message;

//@description Sends the result of an inline query as a message. Returns the sent message. Always clears a chat draft message
//@chat_id Target chat
//@topic_id Topic in which the message will be sent; pass null if none
//@reply_to Information about the message or story to be replied to; pass null if none
//@options Options to be used to send the message; pass null to use default options
//@query_id Identifier of the inline query
//@result_id Identifier of the inline query result
//@hide_via_bot Pass true to hide the bot via which the message is sent. Can be used only for bots getOption("animation_search_bot_username") and getOption("photo_search_bot_username")
sendInlineQueryResultMessage chat_id:int53 topic_id:MessageTopic reply_to:InputMessageReplyTo options:messageSendOptions query_id:int64 result_id:string hide_via_bot:Bool = Message;

//@description Forwards previously sent messages. Returns the forwarded messages in the same order as the message identifiers passed in message_ids.
//-If a message can't be forwarded, null will be returned instead of the message
//@chat_id Identifier of the chat to which to forward messages
//@topic_id Topic in which the messages will be forwarded; message threads aren't supported; pass null if none
//@from_chat_id Identifier of the chat from which to forward messages
//@message_ids Identifiers of the messages to forward. Message identifiers must be in a strictly increasing order. At most 100 messages can be forwarded simultaneously.
//-A message can be forwarded only if messageProperties.can_be_forwarded
//@options Options to be used to send the messages; pass null to use default options
//@send_copy Pass true to copy the content of the messages without reference to the original sender. Always true if the messages are forwarded to a secret chat or are local.
//-Use messageProperties.can_be_copied and messageProperties.can_be_copied_to_secret_chat to check whether the message is suitable
//@remove_caption Pass true to remove media captions of message copies. Ignored if send_copy is false
forwardMessages chat_id:int53 topic_id:MessageTopic from_chat_id:int53 message_ids:vector<int53> options:messageSendOptions send_copy:Bool remove_caption:Bool = Messages;

//@description Sends messages from a quick reply shortcut. Requires a Telegram Business subscription. Can't be used to send paid messages
//@chat_id Identifier of the chat to which to send messages. The chat must be a private chat with a regular user
//@shortcut_id Unique identifier of the quick reply shortcut
//@sending_id Non-persistent identifier, which will be returned in the messageSendingStatePending object and can be used to match sent messages and corresponding updateNewMessage updates
sendQuickReplyShortcutMessages chat_id:int53 shortcut_id:int32 sending_id:int32 = Messages;

//@description Resends messages that failed to send. Can be called only for messages for which messageSendingStateFailed.can_retry is true
//-and after the time specified in messageSendingStateFailed.retry_after has passed. If a message is re-sent, the corresponding message that failed to send is deleted.
//-Returns the sent messages in the same order as the message identifiers passed in message_ids. If a message can't be re-sent, null will be returned instead of the message
//@chat_id Identifier of the chat to which to send messages
//@message_ids Identifiers of the messages to resend. Message identifiers must be in a strictly increasing order
//@quote New manually chosen quote from the message to be replied to; pass null if none. Ignored if more than one message is re-sent, or if messageSendingStateFailed.need_another_reply_quote == false
//@paid_message_star_count The number of Telegram Stars the user agreed to pay to send the messages. Ignored if messageSendingStateFailed.required_paid_message_star_count == 0
resendMessages chat_id:int53 message_ids:vector<int53> quote:inputTextQuote paid_message_star_count:int53 = Messages;

//@description Sends an ephemeral message that will be received only by one bot in a chat. Currently, only ephemeral bot commands and replies to bot ephemeral messages can be sent using the method.
//-The message is persistent across application restarts only if the message database is used. Returns the sent message
//@chat_id Target chat
//@topic_id Topic in which the message will be sent; pass null if none
//@receiver_user_id Identifier of the user who will receive the message
//@callback_query_id Identifier of the callback query that triggered the message; for bots only
//@replace_callback_query_message Pass true if the ephemeral message must replace the message from which the callback query originated; for bots only
//@reply_to Information about the message to be replied to; pass null if none. The message can be an incoming ephemeral message
//@protect_content Pass true if the content of the message must be protected from forwarding and saving; for bots only
//@sending_id Non-persistent identifier, which will be returned in the messageSendingStatePending object and can be used to match sent messages and corresponding updateNewMessage updates
//@only_preview Pass true to get a fake message instead of actually sending it
//@reply_markup Markup for replying to the message; pass null if none; for bots only
//@input_message_content The content of the message to be sent. Must be one of the following types: inputMessageText, inputMessageAnimation,
//-inputMessageAudio, inputMessageDocument, inputMessagePhoto, inputMessageRichMessage, inputMessageSticker, inputMessageVideo, inputMessageVideoNote, inputMessageVoiceNote,
//-inputMessageLocation, inputMessageVenue, or inputMessageContact
sendEphemeralMessage chat_id:int53 topic_id:MessageTopic receiver_user_id:int53 callback_query_id:int64 replace_callback_query_message:Bool reply_to:InputMessageReplyTo protect_content:Bool sending_id:int32 only_preview:Bool reply_markup:ReplyMarkup input_message_content:InputMessageContent = Message;

//@description Adds a local message to a chat. The message is persistent across application restarts only if the message database is used. Returns the added message
//@chat_id Target chat; channel direct messages chats aren't supported
//@sender_id Identifier of the sender of the message
//@reply_to Information about the message or story to be replied to; pass null if none
//@disable_notification Pass true to disable notification for the message
//@input_message_content The content of the message to be added
addLocalMessage chat_id:int53 sender_id:MessageSender reply_to:InputMessageReplyTo disable_notification:Bool input_message_content:InputMessageContent = Message;

//@description Deletes messages
//@chat_id Chat identifier
//@message_ids Identifiers of the messages to be deleted. Use messageProperties.can_be_deleted_only_for_self and messageProperties.can_be_deleted_for_all_users to get suitable messages
//@revoke Pass true to delete messages for all chat members. Always true for supergroups, channels, and secret chats
deleteMessages chat_id:int53 message_ids:vector<int53> revoke:Bool = Ok;

//@description Deletes an ephemeral message; for bots only
//@chat_id Chat identifier
//@receiver_user_id Identifier of the user who received the message
//@ephemeral_message_id Identifier of the message to be deleted
deleteEphemeralMessage chat_id:int53 receiver_user_id:int53 ephemeral_message_id:int32 = Ok;

//@description Deletes all messages sent by the specified message sender in a chat. Supported only for supergroups; requires can_delete_messages administrator right
//@chat_id Chat identifier
//@sender_id Identifier of the sender of messages to delete
deleteChatMessagesBySender chat_id:int53 sender_id:MessageSender = Ok;

//@description Deletes all messages between the specified dates in a chat. Supported only for private chats and basic groups. Messages sent in the last 30 seconds will not be deleted
//@chat_id Chat identifier
//@min_date The minimum date of the messages to delete
//@max_date The maximum date of the messages to delete
//@revoke Pass true to delete chat messages for all users; private chats only
deleteChatMessagesByDate chat_id:int53 min_date:int32 max_date:int32 revoke:Bool = Ok;


//@description Edits the text of a message (or the text of a game message). Returns the edited message after the edit is completed on the server side
//@chat_id The chat the message belongs to
//@message_id Identifier of the message. Use messageProperties.can_be_edited to check whether the message can be edited
//@reply_markup The new message reply markup; pass null if none; for bots only
//@input_message_content New text content of the message. Must be of the type inputMessageText or inputMessageRichMessage
editMessageText chat_id:int53 message_id:int53 reply_markup:ReplyMarkup input_message_content:InputMessageContent = Message;

//@description Edits the message content of a live location. Messages can be edited for a limited period of time specified in the live location.
//-Returns the edited message after the edit is completed on the server side
//@chat_id The chat the message belongs to
//@message_id Identifier of the message. Use messageProperties.can_be_edited to check whether the message can be edited
//@reply_markup The new message reply markup; pass null if none; for bots only
//@location New live location of the message; pass null to stop sharing the live location. If the new live_period isn't set to 0x7FFFFFFF,
//-then it must not exceed the current live_period by more than a day, and the live location expiration date must remain in the next 90 days
editMessageLiveLocation chat_id:int53 message_id:int53 reply_markup:ReplyMarkup location:liveLocation = Message;

//@description Edits the message content of a checklist. Returns the edited message after the edit is completed on the server side
//@chat_id The chat the message belongs to
//@message_id Identifier of the message. Use messageProperties.can_be_edited to check whether the message can be edited
//@reply_markup The new message reply markup; pass null if none; for bots only
//@checklist The new checklist. If some tasks were completed, this information will be kept
editMessageChecklist chat_id:int53 message_id:int53 reply_markup:ReplyMarkup checklist:inputChecklist = Message;

//@description Edits the media content of a message, including the message caption. If only the caption needs to be edited, use editMessageCaption instead.
//-The type of message content in an album can't be changed with the exception of replacing a photo with a video or vice versa.
//-Returns the edited message after the edit is completed on the server side
//@chat_id The chat the message belongs to
//@message_id Identifier of the message. Use messageProperties.can_edit_media to check whether the message can be edited
//@reply_markup The new message reply markup; pass null if none; for bots only
//@input_message_content New content of the message. Must be one of the following types: inputMessageAnimation, inputMessageAudio, inputMessageDocument, inputMessagePhoto, or inputMessageVideo
editMessageMedia chat_id:int53 message_id:int53 reply_markup:ReplyMarkup input_message_content:InputMessageContent = Message;

//@description Edits the message content caption. Returns the edited message after the edit is completed on the server side
//@chat_id The chat the message belongs to
//@message_id Identifier of the message. Use messageProperties.can_be_edited to check whether the message can be edited
//@reply_markup The new message reply markup; pass null if none; for bots only
//@caption New message content caption; 0-getOption("message_caption_length_max") characters; pass null to remove the caption
//@show_caption_above_media Pass true to show the caption above the media; otherwise, the caption will be shown below the media. May be true only for animation, photo, and video messages
editMessageCaption chat_id:int53 message_id:int53 reply_markup:ReplyMarkup caption:formattedText show_caption_above_media:Bool = Message;

//@description Edits the message reply markup; for bots only. Returns the edited message after the edit is completed on the server side
//@chat_id The chat the message belongs to
//@message_id Identifier of the message. Use messageProperties.can_be_edited to check whether the message can be edited
//@reply_markup The new message reply markup; pass null if none
editMessageReplyMarkup chat_id:int53 message_id:int53 reply_markup:ReplyMarkup = Message;

//@description Edits data of a widget sent by the bot; for bots only
//@chat_id The chat the message belongs to
//@message_id Identifier of the widget message
//@edit_public_data Pass true to edit public data of the widget
//@public_data New public data of the widget; ignored if edit_public_data is false
//@edit_chat_data Pass true to edit data of the widget that is specific to the chat
//@chat_data New data of the widget that is specific to the chat; ignored if edit_chat_data is false
editMessageWidgetData chat_id:int53 message_id:int53 edit_public_data:Bool public_data:string edit_chat_data:Bool chat_data:string = Ok;

//@description Edits the text of an inline text or game message sent via the bot; for bots only
//@inline_message_id Inline message identifier
//@reply_markup The new message reply markup; pass null if none
//@input_message_content New text content of the message. Must be of the type inputMessageText or inputMessageRichMessage; file upload isn't supported
editInlineMessageText inline_message_id:string reply_markup:ReplyMarkup input_message_content:InputMessageContent = Ok;

//@description Edits the content of a live location in an inline message sent via a bot; for bots only
//@inline_message_id Inline message identifier
//@reply_markup The new message reply markup; pass null if none
//@location New live location of the message; pass null to stop sharing the live location. If the new live_period isn't set to 0x7FFFFFFF,
//-then it must not exceed the current live_period by more than a day, and the live location expiration date must remain in the next 90 days
editInlineMessageLiveLocation inline_message_id:string reply_markup:ReplyMarkup location:liveLocation = Ok;

//@description Edits the media content of a message with a text, an animation, an audio, a document, a photo, or a video in an inline message sent via a bot; for bots only
//@inline_message_id Inline message identifier
//@reply_markup The new message reply markup; pass null if none; for bots only
//@input_message_content New content of the message. Must be one of the following types: inputMessageAnimation, inputMessageAudio, inputMessageDocument, inputMessagePhoto, or inputMessageVideo
editInlineMessageMedia inline_message_id:string reply_markup:ReplyMarkup input_message_content:InputMessageContent = Ok;

//@description Edits the caption of an inline message sent via a bot; for bots only
//@inline_message_id Inline message identifier
//@reply_markup The new message reply markup; pass null if none
//@caption New message content caption; pass null to remove the caption; 0-getOption("message_caption_length_max") characters
//@show_caption_above_media Pass true to show the caption above the media; otherwise, the caption will be shown below the media. May be true only for animation, photo, and video messages
editInlineMessageCaption inline_message_id:string reply_markup:ReplyMarkup caption:formattedText show_caption_above_media:Bool = Ok;

//@description Edits the reply markup of an inline message sent via a bot; for bots only
//@inline_message_id Inline message identifier
//@reply_markup The new message reply markup; pass null if none
editInlineMessageReplyMarkup inline_message_id:string reply_markup:ReplyMarkup = Ok;

//@description Edits data of a widget in an inline message sent via the bot; for bots only
//@inline_message_id Inline message identifier
//@edit_public_data Pass true to edit public data of the widget
//@public_data New public data of the widget; ignored if edit_public_data is false
//@edit_chat_data Pass true to edit data of the widget that is specific to the chat
//@chat_data New data of the widget that is specific to the chat; ignored if edit_chat_data is false
editInlineMessageWidgetData inline_message_id:string edit_public_data:Bool public_data:string edit_chat_data:Bool chat_data:string = Ok;

//@description Edits public data of a shared widget created by the bot; for bots only
//@widget_id Identifier of the shared widget
//@public_data New public data of the widget
//@cache_time Time during which the public data can be cached, in seconds; 5-3600. Pass 0 to keep the current value, which is 30 by default
editWidgetData widget_id:int64 public_data:string cache_time:int32 = Ok;

//@description Edits public data of the profile widget of the bot; for bots only
//@public_data New public data of the widget
//@cache_time Time during which the public data can be cached, in seconds; 5-3600. Pass 0 to keep the current value, which is 30 by default
editBotProfileWidgetData public_data:string cache_time:int32 = Ok;

//@description Edits data of the profile widget of the bot that is specific to a user; for bots only
//@user_id Identifier of the user
//@chat_data New data of the widget that is specific to the user
editBotProfileWidgetChatData user_id:int53 chat_data:string = Ok;

//@description Edits the text, media, or reply markup of an ephemeral message sent by the bot; for bots only
//@chat_id The chat the message belongs to
//@receiver_user_id Identifier of the user who received the message
//@ephemeral_message_id Identifier of the ephemeral message
//@reply_markup The new message reply markup; pass null if none
//@input_message_content New content of the message; pass null to edit only reply markup. Must be one of the following types: inputMessageText, inputMessageAnimation,
//-inputMessageAudio, inputMessageDocument, inputMessagePhoto, inputMessageRichMessage, inputMessageSticker, inputMessageVideo, inputMessageVideoNote, or inputMessageVoiceNote
editEphemeralMessage chat_id:int53 receiver_user_id:int53 ephemeral_message_id:int32 reply_markup:ReplyMarkup input_message_content:InputMessageContent = Ok;

//@description Edits the caption and reply markup of an ephemeral message sent by the bot; for bots only
//@chat_id The chat the message belongs to
//@receiver_user_id Identifier of the user who received the message
//@ephemeral_message_id Identifier of the ephemeral message
//@reply_markup The new message reply markup; pass null if none
//@caption New message content caption; pass null to remove the caption; 0-getOption("message_caption_length_max") characters
//@show_caption_above_media Pass true to show the caption above the media; otherwise, the caption will be shown below the media. May be true only for animation, photo, and video messages
editEphemeralMessageCaption chat_id:int53 receiver_user_id:int53 ephemeral_message_id:int32 reply_markup:ReplyMarkup caption:formattedText show_caption_above_media:Bool = Ok;

//@description Replies to a callback query with an ephemeral message; for bots only. Returns the sent message
//@callback_query_id Identifier of the callback query
//@replace_callback_query_message Pass true if the ephemeral message must replace the message from which the callback query originated
//@protect_content Pass true if the content of the message must be protected from forwarding and saving
//@reply_markup The new message reply markup; pass null if none
//@input_message_content New content of the message. Must be one of the following types: inputMessageText, inputMessageAnimation,
//-inputMessageAudio, inputMessageDocument, inputMessagePhoto, inputMessageRichMessage, inputMessageSticker, inputMessageVideo, inputMessageVideoNote, inputMessageVoiceNote,
//-inputMessageLocation, inputMessageVenue, or inputMessageContact
replyToCallbackQueryWithEphemeralMessage callback_query_id:int64 replace_callback_query_message:Bool protect_content:Bool reply_markup:ReplyMarkup input_message_content:InputMessageContent = Message;

//@description Edits the time when a scheduled message will be sent. The scheduling state of all messages in the same album or forwarded together with the message will also be changed
//@chat_id The chat the message belongs to
//@message_id Identifier of the message. Use messageProperties.can_edit_scheduling_state to check whether the message is suitable
//@scheduling_state The new message scheduling state; pass null to send the message immediately. Must be null for messages in the state messageSchedulingStateSendWhenVideoProcessed
editMessageSchedulingState chat_id:int53 message_id:int53 scheduling_state:MessageSchedulingState = Ok;

//@description Removes the ephemeral content of a message and reverts the message state to the original
//@chat_id The chat the message belongs to
//@message_id Identifier of the message
deleteMessageEphemeralContent chat_id:int53 message_id:int53 = Ok;


//@description Changes the fact-check of a message. Can only be used if messageProperties.can_set_fact_check == true
//@chat_id The channel chat the message belongs to
//@message_id Identifier of the message
//@text New text of the fact-check; 0-getOption("fact_check_length_max") characters; pass null to remove it. Only Bold, Italic, and TextUrl entities with https://t.me/ links are supported
setMessageFactCheck chat_id:int53 message_id:int53 text:formattedText = Ok;


//@description Sends a message on behalf of a business account; for bots only. Returns the message after it was sent
//@business_connection_id Unique identifier of the business connection on behalf of which to send the request
//@chat_id Target chat
//@reply_to Information about the message to be replied to; pass null if none
//@disable_notification Pass true to disable notification for the message
//@protect_content Pass true if the content of the message must be protected from forwarding and saving
//@effect_id Identifier of the effect to apply to the message
//@reply_markup Markup for replying to the message; pass null if none
//@input_message_content The content of the message to be sent
sendBusinessMessage business_connection_id:string chat_id:int53 reply_to:InputMessageReplyTo disable_notification:Bool protect_content:Bool effect_id:int64 reply_markup:ReplyMarkup input_message_content:InputMessageContent = BusinessMessage;

//@description Sends 2-10 messages grouped together into an album on behalf of a business account; for bots only.
//-Currently, only audio, document, photo, and video messages can be grouped into an album.
//-Documents and audio files can only be grouped in an album with messages of the same type. Returns the sent messages
//@business_connection_id Unique identifier of the business connection on behalf of which to send the request
//@chat_id Target chat
//@reply_to Information about the message to be replied to; pass null if none
//@disable_notification Pass true to disable notification for the message
//@protect_content Pass true if the content of the message must be protected from forwarding and saving
//@effect_id Identifier of the effect to apply to the message
//@input_message_contents Contents of messages to be sent. At most 10 messages can be added to an album. All messages must have the same value of show_caption_above_media
sendBusinessMessageAlbum business_connection_id:string chat_id:int53 reply_to:InputMessageReplyTo disable_notification:Bool protect_content:Bool effect_id:int64 input_message_contents:vector<InputMessageContent> = BusinessMessages;

//@description Edits the text of a text or game message sent on behalf of a business account; for bots only
//@business_connection_id Unique identifier of the business connection on behalf of which the message was sent
//@chat_id The chat the message belongs to
//@message_id Identifier of the message
//@reply_markup The new message reply markup; pass null if none
//@input_message_content New text content of the message. Must be of the type inputMessageText or inputMessageRichMessage
editBusinessMessageText business_connection_id:string chat_id:int53 message_id:int53 reply_markup:ReplyMarkup input_message_content:InputMessageContent = BusinessMessage;

//@description Edits the content of a live location in a message sent on behalf of a business account; for bots only
//@business_connection_id Unique identifier of the business connection on behalf of which the message was sent
//@chat_id The chat the message belongs to
//@message_id Identifier of the message
//@reply_markup The new message reply markup; pass null if none
//@location New live location of the message; pass null to stop sharing the live location. If the new live_period isn't set to 0x7FFFFFFF,
//-then it must not exceed the current live_period by more than a day, and the live location expiration date must remain in the next 90 days
editBusinessMessageLiveLocation business_connection_id:string chat_id:int53 message_id:int53 reply_markup:ReplyMarkup location:liveLocation = BusinessMessage;

//@description Edits the content of a checklist in a message sent on behalf of a business account; for bots only
//@business_connection_id Unique identifier of the business connection on behalf of which the message was sent
//@chat_id The chat the message belongs to
//@message_id Identifier of the message
//@reply_markup The new message reply markup; pass null if none
//@checklist The new checklist. If some tasks were completed, this information will be kept
editBusinessMessageChecklist business_connection_id:string chat_id:int53 message_id:int53 reply_markup:ReplyMarkup checklist:inputChecklist = BusinessMessage;

//@description Edits the media content of a message with a text, an animation, an audio, a document, a photo, or a video in a message sent on behalf of a business account; for bots only
//@business_connection_id Unique identifier of the business connection on behalf of which the message was sent
//@chat_id The chat the message belongs to
//@message_id Identifier of the message
//@reply_markup The new message reply markup; pass null if none; for bots only
//@input_message_content New content of the message. Must be one of the following types: inputMessageAnimation, inputMessageAudio, inputMessageDocument, inputMessagePhoto, or inputMessageVideo
editBusinessMessageMedia business_connection_id:string chat_id:int53 message_id:int53 reply_markup:ReplyMarkup input_message_content:InputMessageContent = BusinessMessage;

//@description Edits the caption of a message sent on behalf of a business account; for bots only
//@business_connection_id Unique identifier of the business connection on behalf of which the message was sent
//@chat_id The chat the message belongs to
//@message_id Identifier of the message
//@reply_markup The new message reply markup; pass null if none
//@caption New message content caption; pass null to remove the caption; 0-getOption("message_caption_length_max") characters
//@show_caption_above_media Pass true to show the caption above the media; otherwise, the caption will be shown below the media. May be true only for animation, photo, and video messages
editBusinessMessageCaption business_connection_id:string chat_id:int53 message_id:int53 reply_markup:ReplyMarkup caption:formattedText show_caption_above_media:Bool = BusinessMessage;

//@description Edits the reply markup of a message sent on behalf of a business account; for bots only
//@business_connection_id Unique identifier of the business connection on behalf of which the message was sent
//@chat_id The chat the message belongs to
//@message_id Identifier of the message
//@reply_markup The new message reply markup; pass null if none
editBusinessMessageReplyMarkup business_connection_id:string chat_id:int53 message_id:int53 reply_markup:ReplyMarkup = BusinessMessage;

//@description Stops a poll sent on behalf of a business account; for bots only
//@business_connection_id Unique identifier of the business connection on behalf of which the message with the poll was sent
//@chat_id The chat the message belongs to
//@message_id Identifier of the message containing the poll
//@reply_markup The new message reply markup; pass null if none
stopBusinessPoll business_connection_id:string chat_id:int53 message_id:int53 reply_markup:ReplyMarkup = BusinessMessage;

//@description Pins or unpins a message sent on behalf of a business account; for bots only
//@business_connection_id Unique identifier of the business connection on behalf of which the message was sent
//@chat_id The chat the message belongs to
//@message_id Identifier of the message
//@is_pinned Pass true to pin the message; pass false to unpin it
setBusinessMessageIsPinned business_connection_id:string chat_id:int53 message_id:int53 is_pinned:Bool = Ok;

//@description Reads a message on behalf of a business account; for bots only
//@business_connection_id Unique identifier of the business connection through which the message was received
//@chat_id The chat the message belongs to
//@message_id Identifier of the message
readBusinessMessage business_connection_id:string chat_id:int53 message_id:int53 = Ok;

//@description Deletes messages on behalf of a business account; for bots only
//@business_connection_id Unique identifier of the business connection through which the messages were received
//@message_ids Identifiers of the messages
deleteBusinessMessages business_connection_id:string message_ids:vector<int53> = Ok;

//@description Changes a story posted by the bot on behalf of a business account; for bots only
//@story_poster_chat_id Identifier of the chat that posted the story
//@story_id Identifier of the story to edit
//@content New content of the story
//@areas New clickable rectangular areas to be shown on the story media
//@caption New story caption
//@privacy_settings The new privacy settings for the story
editBusinessStory story_poster_chat_id:int53 story_id:int32 content:InputStoryContent areas:inputStoryAreas caption:formattedText privacy_settings:StoryPrivacySettings = Story;

//@description Deletes a story posted by the bot on behalf of a business account; for bots only
//@business_connection_id Unique identifier of the business connection
//@story_id Identifier of the story to delete
deleteBusinessStory business_connection_id:string story_id:int32 = Ok;

//@description Changes the first and last name of a business account; for bots only
//@business_connection_id Unique identifier of the business connection
//@first_name The new value of the first name for the business account; 1-64 characters
//@last_name The new value of the optional last name for the business account; 0-64 characters
setBusinessAccountName business_connection_id:string first_name:string last_name:string = Ok;

//@description Changes the bio of a business account; for bots only
//@business_connection_id Unique identifier of the business connection
//@bio The new value of the bio; 0-getOption("bio_length_max") characters without line feeds
setBusinessAccountBio business_connection_id:string bio:string = Ok;

//@description Changes a profile photo of a business account; for bots only
//@business_connection_id Unique identifier of the business connection
//@photo Profile photo to set; pass null to remove the photo
//@is_public Pass true to set the public photo, which will be visible even if the main photo is hidden by privacy settings
setBusinessAccountProfilePhoto business_connection_id:string photo:InputChatPhoto is_public:Bool = Ok;

//@description Changes the editable username of a business account; for bots only
//@business_connection_id Unique identifier of the business connection
//@username The new value of the username
setBusinessAccountUsername business_connection_id:string username:string = Ok;

//@description Changes settings for gift receiving of a business account; for bots only
//@business_connection_id Unique identifier of the business connection
//@settings The new settings
setBusinessAccountGiftSettings business_connection_id:string settings:giftSettings = Ok;

//@description Returns the Telegram Star amount owned by a business account; for bots only @business_connection_id Unique identifier of the business connection
getBusinessAccountStarAmount business_connection_id:string = StarAmount;

//@description Transfers Telegram Stars from the business account to the business bot; for bots only
//@business_connection_id Unique identifier of the business connection
//@star_count Number of Telegram Stars to transfer
transferBusinessAccountStars business_connection_id:string star_count:int53 = Ok;


//@description Checks the validity of a name for a quick reply shortcut. Can be called synchronously @name The name of the shortcut; 1-32 characters
checkQuickReplyShortcutName name:string = Ok;

//@description Loads quick reply shortcuts created by the current user. The loaded data will be sent through updateQuickReplyShortcut and updateQuickReplyShortcuts
loadQuickReplyShortcuts = Ok;

//@description Changes the name of a quick reply shortcut
//@shortcut_id Unique identifier of the quick reply shortcut
//@name New name for the shortcut. Use checkQuickReplyShortcutName to check its validity
setQuickReplyShortcutName shortcut_id:int32 name:string = Ok;

//@description Deletes a quick reply shortcut @shortcut_id Unique identifier of the quick reply shortcut
deleteQuickReplyShortcut shortcut_id:int32 = Ok;

//@description Changes the order of quick reply shortcuts @shortcut_ids The new order of quick reply shortcuts
reorderQuickReplyShortcuts shortcut_ids:vector<int32> = Ok;

//@description Loads quick reply messages that can be sent by a given quick reply shortcut. The loaded messages will be sent through updateQuickReplyShortcutMessages
//@shortcut_id Unique identifier of the quick reply shortcut
loadQuickReplyShortcutMessages shortcut_id:int32 = Ok;

//@description Deletes the specified quick reply messages
//@shortcut_id Unique identifier of the quick reply shortcut to which the messages belong
//@message_ids Unique identifiers of the messages
deleteQuickReplyShortcutMessages shortcut_id:int32 message_ids:vector<int53> = Ok;

//@description Adds a message to a quick reply shortcut. If the shortcut doesn't exist and there are fewer than getOption("quick_reply_shortcut_count_max") shortcuts, then a new shortcut is created.
//-The shortcut must not contain more than getOption("quick_reply_shortcut_message_count_max") messages after adding the new message. Returns the added message
//@shortcut_name Name of the target shortcut
//@reply_to_message_id Identifier of a quick reply message in the same shortcut to be replied to; pass 0 if none
//@input_message_content The content of the message to be added; inputMessagePaidMedia, inputMessageForwarded, and inputMessageLiveLocation aren't supported
addQuickReplyShortcutMessage shortcut_name:string reply_to_message_id:int53 input_message_content:InputMessageContent = QuickReplyMessage;

//@description Adds a message to a quick reply shortcut via an inline bot.
//-If the shortcut doesn't exist and there are fewer than getOption("quick_reply_shortcut_count_max") shortcuts, then a new shortcut is created.
//-The shortcut must not contain more than getOption("quick_reply_shortcut_message_count_max") messages after adding the new message. Returns the added message
//@shortcut_name Name of the target shortcut
//@reply_to_message_id Identifier of a quick reply message in the same shortcut to be replied to; pass 0 if none
//@query_id Identifier of the inline query
//@result_id Identifier of the inline query result
//@hide_via_bot Pass true to hide the bot via which the message is sent. Can be used only for bots getOption("animation_search_bot_username") and getOption("photo_search_bot_username")
addQuickReplyShortcutInlineQueryResultMessage shortcut_name:string reply_to_message_id:int53 query_id:int64 result_id:string hide_via_bot:Bool = QuickReplyMessage;

//@description Adds 2-10 messages grouped together into an album to a quick reply shortcut. Currently, only audio, document, photo, and video messages can be grouped into an album.
//-Documents and audio files can only be grouped in an album with messages of the same type. Returns the sent messages
//@shortcut_name Name of the target shortcut
//@reply_to_message_id Identifier of a quick reply message in the same shortcut to be replied to; pass 0 if none
//@input_message_contents Contents of messages to be sent. At most 10 messages can be added to an album. All messages must have the same value of show_caption_above_media
addQuickReplyShortcutMessageAlbum shortcut_name:string reply_to_message_id:int53 input_message_contents:vector<InputMessageContent> = QuickReplyMessages;

//@description Re-adds quick reply messages that failed to add. Can be called only for messages for which messageSendingStateFailed.can_retry is true
//-and after the time specified in messageSendingStateFailed.retry_after has passed. If a message is re-added, the corresponding message that failed to send is deleted.
//-Returns the sent messages in the same order as the message identifiers passed in message_ids. If a message can't be re-added, null will be returned instead of the message
//@shortcut_name Name of the target shortcut
//@message_ids Identifiers of the quick reply messages to re-add. Message identifiers must be in a strictly increasing order
readdQuickReplyShortcutMessages shortcut_name:string message_ids:vector<int53> = QuickReplyMessages;

//@description Asynchronously edits the text, media, or caption of a quick reply message. Use quickReplyMessage.can_be_edited to check whether a message can be edited.
//-A media message can be edited only to a media message. Checklist messages can be edited only to a checklist message.
//-The type of message content in an album can't be changed with the exception of replacing a photo with a video or vice versa
//@shortcut_id Unique identifier of the quick reply shortcut with the message
//@message_id Identifier of the message
//@input_message_content New content of the message. Must be one of the following types: inputMessageAnimation, inputMessageAudio,
//-inputMessageChecklist, inputMessageDocument, inputMessagePhoto, inputMessageRichMessage, inputMessageText, or inputMessageVideo
editQuickReplyMessage shortcut_id:int32 message_id:int53 input_message_content:InputMessageContent = Ok;


//@description Loads welcome messages of a chat; requires can_send_welcome_messages administrator right in the chat. The loaded messages will be sent through updateChatWelcomeMessages
//@chat_id The identifier of the chat
loadChatWelcomeMessages chat_id:int53 = Ok;

//@description Adds a message to the list of welcome messages of a chat; requires can_send_welcome_messages administrator right in the chat.
//-There can be up to getOption("welcome_message_count_max") welcome messages in a chat
//@chat_id The identifier of the chat
//@input_message_content The content of the message to be sent. Must be one of the following types: inputMessageText, inputMessageAnimation,
//-inputMessageAudio, inputMessageDocument, inputMessagePhoto, inputMessageRichMessage, inputMessageSticker, inputMessageVideo, inputMessageVideoNote, inputMessageVoiceNote,
//-inputMessageLocation, inputMessageVenue, or inputMessageContact
addChatWelcomeMessage chat_id:int53 input_message_content:InputMessageContent = Ok;

//@description Edits a welcome message of a chat; requires can_send_welcome_messages administrator right in the chat
//@chat_id The identifier of the chat
//@welcome_message_id The identifier of the welcome message
//@input_message_content New content of the message. Must be one of the following types: inputMessageText, inputMessageAnimation,
//-inputMessageAudio, inputMessageDocument, inputMessagePhoto, inputMessageRichMessage, inputMessageSticker, inputMessageVideo, inputMessageVideoNote, or inputMessageVoiceNote
editChatWelcomeMessage chat_id:int53 welcome_message_id:int32 input_message_content:InputMessageContent = Ok;

//@description Deletes a welcome message of a chat; requires can_send_welcome_messages administrator right in the chat
//@chat_id The identifier of the chat
//@welcome_message_id The identifier of the welcome message
deleteChatWelcomeMessage chat_id:int53 welcome_message_id:int32 = Ok;

//@description Deletes all welcome messages of a chat; requires can_send_welcome_messages administrator right in the chat @chat_id The identifier of the chat
deleteAllChatWelcomeMessages chat_id:int53 = Ok;


//@description Returns the list of custom emoji that can be used as forum topic icon by all users
getForumTopicDefaultIcons = Stickers;

//@description Creates a topic in a forum supergroup chat or a chat with a bot with topics; requires can_manage_topics administrator or can_create_topics member right in the supergroup
//@chat_id Identifier of the chat
//@name Name of the topic; 1-128 characters
//@is_name_implicit Pass true if the name of the topic wasn't entered explicitly; for chats with bots only
//@icon Icon of the topic. The icon color must be one of 0x6FB9F0, 0xFFD67E, 0xCB86DB, 0x8EEE98, 0xFF93B2, or 0xFB6F5F.
//-Telegram Premium users can use any custom emoji as topic icon; other users can use only a custom emoji returned by getForumTopicDefaultIcons
createForumTopic chat_id:int53 name:string is_name_implicit:Bool icon:forumTopicIcon = ForumTopicInfo;

//@description Edits the title and icon of a topic in a forum supergroup chat or a chat with a bot with topics; for supergroup chats, requires can_manage_topics administrator right
//-unless the user is the creator of the topic
//@chat_id Identifier of the chat
//@forum_topic_id Forum topic identifier
//@name New name of the topic; 0-128 characters. If empty, the previous topic name is kept
//@edit_icon_custom_emoji Pass true to edit the icon of the topic. The icon of the General topic can't be edited
//@icon_custom_emoji_id Identifier of the new custom emoji for the topic icon; pass 0 to remove the custom emoji. Ignored if edit_icon_custom_emoji is false.
//-Telegram Premium users can use any custom emoji; other users can use only a custom emoji returned by getForumTopicDefaultIcons
editForumTopic chat_id:int53 forum_topic_id:int32 name:string edit_icon_custom_emoji:Bool icon_custom_emoji_id:int64 = Ok;

//@description Returns information about a topic in a forum supergroup chat or a chat with a bot with topics
//@chat_id Identifier of the chat
//@forum_topic_id Forum topic identifier
getForumTopic chat_id:int53 forum_topic_id:int32 = ForumTopic;

//@description Returns messages in a topic in a forum supergroup chat or a chat with a bot with topics. The messages are returned in reverse chronological order
//-(i.e., in order of decreasing message.id). For optimal performance, the number of returned messages is chosen by TDLib
//@chat_id Chat identifier
//@forum_topic_id Forum topic identifier
//@from_message_id Identifier of the message starting from which history must be fetched; use 0 to get results from the last message
//@offset Specify 0 to get results from exactly the message from_message_id or a negative number from -99 to -1 to get additionally -offset newer messages
//@limit The maximum number of messages to be returned; must be positive and can't be greater than 100. If the offset is negative, then the limit must be greater than or equal to -offset.
//-For optimal performance, the number of returned messages is chosen by TDLib and can be smaller than the specified limit
getForumTopicHistory chat_id:int53 forum_topic_id:int32 from_message_id:int53 offset:int32 limit:int32 = Messages;

//@description Returns an HTTPS link to a topic in a forum supergroup chat or a chat with a bot. This is an offline method @chat_id Identifier of the chat @forum_topic_id Forum topic identifier
getForumTopicLink chat_id:int53 forum_topic_id:int32 = MessageLink;

//@description Returns found forum topics in a forum supergroup chat or a chat with a bot with topics. This is a temporary method for getting information about the topic list from the server
//@chat_id Identifier of the chat
//@query Query to search for in the forum topic's name
//@icon_custom_emoji_id If non-zero, then only topics with the icon with the given custom emoji identifier will be returned; must be 0 in chats with bots
//@exclude_open Pass true to exclude open topics; must be false in chats with bots
//@exclude_closed Pass true to exclude closed topics; must be false in chats with bots
//@offset_date The date starting from which the results need to be fetched. Use 0 or any date in the future to get results from the last topic
//@offset_message_id The message identifier of the last message in the last found topic, or 0 for the first request
//@offset_forum_topic_id The forum topic identifier of the last found topic, or 0 for the first request
//@limit The maximum number of forum topics to be returned; up to 100. For optimal performance, the number of returned forum topics is chosen by TDLib and can be smaller than the specified limit
getForumTopics chat_id:int53 query:string icon_custom_emoji_id:int64 exclude_open:Bool exclude_closed:Bool offset_date:int32 offset_message_id:int53 offset_forum_topic_id:int32 limit:int32 = ForumTopics;

//@description Returns the list of custom emoji that are most often used as icons of recent topics in a forum supergroup chat @chat_id Identifier of the chat
getForumTopicPopularIcons chat_id:int53 = Stickers;

//@description Changes the notification settings of a forum topic in a forum supergroup chat or a chat with a bot with topics
//@chat_id Chat identifier
//@forum_topic_id Forum topic identifier
//@notification_settings New notification settings for the forum topic. If the topic is muted for more than 366 days, it is considered to be muted forever
setForumTopicNotificationSettings chat_id:int53 forum_topic_id:int32 notification_settings:chatNotificationSettings = Ok;

//@description Toggles whether a topic is closed in a forum supergroup chat; requires can_manage_topics administrator right in the supergroup unless the user is the creator of the topic
//@chat_id Identifier of the chat
//@forum_topic_id Forum topic identifier
//@is_closed Pass true to close the topic; pass false to reopen it
toggleForumTopicIsClosed chat_id:int53 forum_topic_id:int32 is_closed:Bool = Ok;

//@description Toggles whether the General topic is hidden in a forum supergroup chat; requires can_manage_topics administrator right in the supergroup
//@chat_id Identifier of the chat
//@is_hidden Pass true to hide and close the General topic; pass false to unhide it
toggleGeneralForumTopicIsHidden chat_id:int53 is_hidden:Bool = Ok;

//@description Changes the pinned state of a topic in a forum supergroup chat or a chat with a bot with topics; requires can_manage_topics administrator right in the supergroup.
//-There can be up to getOption("pinned_forum_topic_count_max") pinned forum topics
//@chat_id Chat identifier
//@forum_topic_id Forum topic identifier
//@is_pinned Pass true to pin the topic; pass false to unpin it
toggleForumTopicIsPinned chat_id:int53 forum_topic_id:int32 is_pinned:Bool = Ok;

//@description Changes the order of pinned topics in a forum supergroup chat or a chat with a bot with topics; requires can_manage_topics administrator right in the supergroup
//@chat_id Chat identifier
//@forum_topic_ids The new list of identifiers of the pinned forum topics
setPinnedForumTopics chat_id:int53 forum_topic_ids:vector<int32> = Ok;

//@description Deletes all messages from a topic in a forum supergroup chat or a chat with a bot with topics; requires can_delete_messages administrator right in the supergroup
//-unless the user is the creator of the topic, the topic has no messages from other users and has at most 11 messages
//@chat_id Identifier of the chat
//@forum_topic_id Forum topic identifier
deleteForumTopic chat_id:int53 forum_topic_id:int32 = Ok;

//@description Marks all mentions in a topic in a forum supergroup chat as read
//@chat_id Chat identifier
//@forum_topic_id Identifier of the forum topic in which mentions are marked as read
readAllForumTopicMentions chat_id:int53 forum_topic_id:int32 = Ok;

//@description Marks all reactions in a topic in a forum supergroup chat or a chat with a bot with topics as read
//@chat_id Chat identifier
//@forum_topic_id Identifier of the forum topic in which reactions are marked as read
readAllForumTopicReactions chat_id:int53 forum_topic_id:int32 = Ok;

//@description Marks all poll votes in a topic in a forum supergroup chat as read
//@chat_id Chat identifier
//@forum_topic_id Identifier of the forum topic in which poll votes are marked as read
readAllForumTopicPollVotes chat_id:int53 forum_topic_id:int32 = Ok;

//@description Removes all pinned messages from a topic in a forum supergroup chat or a chat with a bot with topics; requires can_pin_messages member right in the supergroup
//@chat_id Identifier of the chat
//@forum_topic_id Identifier of the forum topic in which messages will be unpinned
unpinAllForumTopicMessages chat_id:int53 forum_topic_id:int32 = Ok;


//@description Returns parameters for creating a new passkey as a JSON-serialized string
getPasskeyParameters = Text;

//@description Adds a passkey allowed to be used for the login by the current user and returns the added passkey. Call getPasskeyParameters to get parameters for creating the passkey
//@client_data JSON-encoded client data
//@attestation_object Passkey attestation object
addLoginPasskey client_data:string attestation_object:bytes = Passkey;

//@description Returns the list of passkeys allowed to be used for the login by the current user
getLoginPasskeys = Passkeys;

//@description Removes a passkey from the list of passkeys allowed to be used for the login by the current user @passkey_id Unique identifier of the passkey to remove
removeLoginPasskey passkey_id:string = Ok;


//@description Returns information about an emoji reaction. Returns a 404 error if the reaction is not found @emoji Text representation of the reaction
getEmojiReaction emoji:string = EmojiReaction;

//@description Returns TGS stickers with generic animations for custom emoji reactions
getCustomEmojiReactionAnimations = Stickers;

//@description Returns reactions that can be added to a message.
//-The list can change after updateActiveEmojiReactions, updateChatAvailableReactions for the chat, or updateMessageInteractionInfo for the message
//@chat_id Identifier of the chat to which the message belongs
//@message_id Identifier of the message
//@row_size Number of reactions per row; 5-25
getMessageAvailableReactions chat_id:int53 message_id:int53 row_size:int32 = AvailableReactions;

//@description Clears the list of recently used reactions
clearRecentReactions = Ok;

//@description Adds a reaction or a tag to a message. Use getMessageAvailableReactions to receive the list of available reactions for the message
//@chat_id Identifier of the chat to which the message belongs
//@message_id Identifier of the message
//@reaction_type Type of the reaction to add. Use addPendingPaidMessageReaction instead to add the paid reaction
//@is_big Pass true if the reaction is added with a big animation
//@update_recent_reactions Pass true if the reaction needs to be added to recent reactions; tags are never added to the list of recent reactions
addMessageReaction chat_id:int53 message_id:int53 reaction_type:ReactionType is_big:Bool update_recent_reactions:Bool = Ok;

//@description Removes a reaction from a message. A chosen reaction can always be removed
//@chat_id Identifier of the chat to which the message belongs
//@message_id Identifier of the message
//@reaction_type Type of the reaction to remove. The paid reaction can't be removed
removeMessageReaction chat_id:int53 message_id:int53 reaction_type:ReactionType = Ok;

//@description Deletes all recent reactions added by the specified sender in a chat. Supported only for basic groups and supergroups; requires can_delete_messages administrator right
//@chat_id Chat identifier
//@sender_id Identifier of the sender of reactions to delete
deleteAllRecentMessageReactionsFromSender chat_id:int53 sender_id:MessageSender = Ok;

//@description Deletes all reactions added by the specified sender on a message
//@chat_id Chat identifier
//@message_id Identifier of the message containing the reactions. Use messageProperties.can_delete_reactions to check whether the method can be used for a message
//@sender_id Identifier of the sender of reactions to delete
deleteMessageReactionsFromSender chat_id:int53 message_id:int53 sender_id:MessageSender = Ok;

//@description Returns the list of message sender identifiers that can be used to send a paid reaction in a chat @chat_id Chat identifier
getChatAvailablePaidMessageReactionSenders chat_id:int53 = MessageSenders;

//@description Adds the paid message reaction to a message. Use getMessageAvailableReactions to check whether the reaction is available for the message
//@chat_id Identifier of the chat to which the message belongs
//@message_id Identifier of the message
//@star_count Number of Telegram Stars to be used for the reaction. The total number of pending paid reactions must not exceed getOption("paid_reaction_star_count_max")
//@type Type of the paid reaction; pass null if the user didn't choose the reaction type explicitly, for example, if the reaction is set from the message bubble
addPendingPaidMessageReaction chat_id:int53 message_id:int53 star_count:int53 type:PaidReactionType = Ok;

//@description Applies all pending paid reactions on a message @chat_id Identifier of the chat to which the message belongs @message_id Identifier of the message
commitPendingPaidMessageReactions chat_id:int53 message_id:int53 = Ok;

//@description Removes all pending paid reactions on a message @chat_id Identifier of the chat to which the message belongs @message_id Identifier of the message
removePendingPaidMessageReactions chat_id:int53 message_id:int53 = Ok;

//@description Changes the type of the paid message reaction of the current user on a message. The message must have a paid reaction added by the current user
//@chat_id Identifier of the chat to which the message belongs
//@message_id Identifier of the message
//@type New type of the paid reaction
setPaidMessageReactionType chat_id:int53 message_id:int53 type:PaidReactionType = Ok;

//@description Sets reactions on a message; for bots only
//@chat_id Identifier of the chat to which the message belongs
//@message_id Identifier of the message
//@reaction_types Types of the reaction to set; pass an empty list to remove the reactions
//@is_big Pass true if the reactions are added with a big animation
setMessageReactions chat_id:int53 message_id:int53 reaction_types:vector<ReactionType> is_big:Bool = Ok;

//@description Returns reactions added for a message, along with their sender
//@chat_id Identifier of the chat to which the message belongs
//@message_id Identifier of the message. Use message.interaction_info.reactions.can_get_added_reactions to check whether added reactions can be received for the message
//@reaction_type Type of the reactions to return; pass null to return all added reactions; reactionTypePaid isn't supported
//@offset Offset of the first entry to return as received from the previous request; use an empty string to get the first chunk of results
//@limit The maximum number of reactions to be returned; must be positive and can't be greater than 100
getMessageAddedReactions chat_id:int53 message_id:int53 reaction_type:ReactionType offset:string limit:int32 = AddedReactions;

//@description Changes the type of the default reaction for the current user @reaction_type New type of the default reaction. The paid reaction can't be set as default
setDefaultReactionType reaction_type:ReactionType = Ok;

//@description Returns tags used in Saved Messages or a Saved Messages topic
//@saved_messages_topic_id Identifier of the Saved Messages topic whose tags will be returned; pass 0 to get all Saved Messages tags
getSavedMessagesTags saved_messages_topic_id:int53 = SavedMessagesTags;

//@description Changes the label of a Saved Messages tag; for Telegram Premium users only @tag The tag whose label will be changed @label New label for the tag; 0-12 characters
setSavedMessagesTagLabel tag:ReactionType label:string = Ok;

//@description Returns information about a message effect. Returns a 404 error if the effect is not found @effect_id Unique identifier of the effect
getMessageEffect effect_id:int64 = MessageEffect;


//@description Searches for a given quote in a text. Returns the start position of the found quote in UTF-16 code units. Returns a 404 error if the quote is not found. Can be called synchronously
//@text Text in which to search for the quote
//@quote Quote to search for
//@quote_position Approximate quote position in UTF-16 code units
searchQuote text:formattedText quote:formattedText quote_position:int32 = FoundPosition;

//@description Returns all entities (mentions, hashtags, cashtags, bot commands, bank card numbers, TON blockchain addresses, URLs, and email addresses) found in the text. Can be called synchronously
//@text The text in which to look for entities
getTextEntities text:string = TextEntities;

//@description Returns positions of all emoji found in the text in order of their appearance. Can be called synchronously
//@text The text in which to look for emoji
getTextEmojiRanges text:string = TextRanges;

//@description Parses Bold, Italic, Underline, Strikethrough, Spoiler, CustomEmoji, BlockQuote, ExpandableBlockQuote, Code, Pre, PreCode, TextUrl,
//-MentionName, and DateTime entities from a marked-up text. Can be called synchronously
//@text The text to parse
//@parse_mode Text parse mode
parseTextEntities text:string parse_mode:TextParseMode = FormattedText;

//@description Parses Markdown entities in a human-friendly format, ignoring markup errors. Can be called synchronously
//@text The text to parse. For example, "__italic__ ~~strikethrough~~ ||spoiler|| **bold** `code` ```pre``` __[italic__ text_url](telegram.org) __italic**bold italic__bold**"
parseMarkdown text:formattedText = FormattedText;

//@description Replaces text entities with Markdown formatting in a human-friendly format. Entities that can't be represented in Markdown unambiguously are kept as is. Can be called synchronously
//@text The text
getMarkdownText text:formattedText = FormattedText;

//@description Returns an emoji for the flag of the given country. Returns an empty string on failure. Can be called synchronously
//@country_code A two-letter ISO 3166-1 alpha-2 country code as received from getCountries
getCountryFlagEmoji country_code:string = Text;

//@description Returns the MIME type of a file, guessed by its extension. Returns an empty string on failure. Can be called synchronously
//@file_name The name of the file or path to the file
getFileMimeType file_name:string = Text;

//@description Returns the extension of a file, guessed by its MIME type. Returns an empty string on failure. Can be called synchronously @mime_type The MIME type of the file
getFileExtension mime_type:string = Text;

//@description Removes potentially dangerous characters from the name of a file. Returns an empty string on failure. Can be called synchronously
//@file_name File name or path to the file
cleanFileName file_name:string = Text;

//@description Returns a string stored in the local database from the specified localization target and language pack by its key.
//-Returns a 404 error if the string is not found. Can be called synchronously
//@language_pack_database_path Path to the language pack database in which strings are stored
//@localization_target Localization target to which the language pack belongs
//@language_pack_id Language pack identifier
//@key Language pack key of the string to be returned
getLanguagePackString language_pack_database_path:string localization_target:string language_pack_id:string key:string = LanguagePackStringValue;

//@description Converts a JSON-serialized string to the corresponding JsonValue object. Can be called synchronously @json The JSON-serialized string
getJsonValue json:string = JsonValue;

//@description Converts a JsonValue object to the corresponding JSON-serialized string. Can be called synchronously @json_value The JsonValue object
getJsonString json_value:JsonValue = Text;

//@description Converts a themeParameters object to the corresponding JSON-serialized string. Can be called synchronously @theme Theme parameters to convert to JSON
getThemeParametersJsonString theme:themeParameters = Text;


//@description Adds an option to a poll
//@chat_id Identifier of the chat to which the poll belongs
//@message_id Identifier of the message containing the poll. Use messagePoll.can_add_option to check whether an option can be added
//@option The new option
addPollOption chat_id:int53 message_id:int53 option:inputPollOption = Ok;

//@description Deletes an option from a poll
//@chat_id Identifier of the chat to which the poll belongs
//@message_id Identifier of the message containing the poll
//@option_id Unique identifier of the option. Use pollOptionProperties.can_be_deleted to check whether the option can be deleted by the user
deletePollOption chat_id:int53 message_id:int53 option_id:string = Ok;

//@description Changes the user answer to a poll
//@chat_id Identifier of the chat to which the poll belongs
//@message_id Identifier of the message containing the poll
//@option_ids 0-based identifiers of answer options chosen by the user. The user can choose more than 1 answer option only if the poll allows multiple answers
setPollAnswer chat_id:int53 message_id:int53 option_ids:vector<int32> = Ok;

//@description Returns message senders who voted for the specified option in a poll; use poll.can_get_voters to check whether the method can be used.
//-For optimal performance, the number of returned users is chosen by TDLib
//@chat_id Identifier of the chat to which the poll belongs
//@message_id Identifier of the message containing the poll
//@option_id 0-based identifier of the answer option
//@offset Number of voters to skip in the result; must be non-negative
//@limit The maximum number of voters to be returned; must be positive and can't be greater than 50. For optimal performance,
//-the number of returned voters is chosen by TDLib and can be smaller than the specified limit, even if the end of the voter list has not been reached
getPollVoters chat_id:int53 message_id:int53 option_id:int32 offset:int32 limit:int32 = PollVoters;

//@description Returns statistics of poll votes in a poll
//@chat_id Identifier of the chat to which the poll belongs
//@message_id Identifier of the message containing the poll. Use messageProperties.can_get_poll_vote_statistics to check whether the method can be used for a message
//@is_dark Pass true if a dark theme is used by the application
getPollVoteStatistics chat_id:int53 message_id:int53 is_dark:Bool = PollVoteStatistics;

//@description Stops a poll
//@chat_id Identifier of the chat to which the poll belongs
//@message_id Identifier of the message containing the poll. Use messageProperties.can_be_edited to check whether the poll can be stopped
//@reply_markup The new message reply markup; pass null if none; for bots only
stopPoll chat_id:int53 message_id:int53 reply_markup:ReplyMarkup = Ok;


//@description Adds tasks to a checklist in a message
//@chat_id Identifier of the chat with the message
//@message_id Identifier of the message containing the checklist. Use messageProperties.can_add_tasks to check whether the tasks can be added
//@tasks List of added tasks
addChecklistTasks chat_id:int53 message_id:int53 tasks:vector<inputChecklistTask> = Ok;

//@description Marks tasks of a checklist in a message as done or not done
//@chat_id Identifier of the chat with the message
//@message_id Identifier of the message containing the checklist. Use messageProperties.can_mark_tasks_as_done to check whether the tasks can be marked as done or not done
//@marked_as_done_task_ids Identifiers of tasks that were marked as done
//@marked_as_not_done_task_ids Identifiers of tasks that were marked as not done
markChecklistTasksAsDone chat_id:int53 message_id:int53 marked_as_done_task_ids:vector<int32> marked_as_not_done_task_ids:vector<int32> = Ok;


//@description Hides a suggested action @action Suggested action to hide
hideSuggestedAction action:SuggestedAction = Ok;

//@description Hides the list of contacts who have close birthdays for 24 hours
hideContactCloseBirthdays = Ok;


//@description Returns information about a business connection by its identifier; for bots only @connection_id Identifier of the business connection to return
getBusinessConnection connection_id:string = BusinessConnection;


//@description Returns information about a button of the type inlineKeyboardButtonTypeLoginUrl. The method needs to be called when the user presses the button
//@chat_id Chat identifier of the message with the button
//@message_id Message identifier of the message with the button. The message must not be scheduled
//@button_id Button identifier
getLoginUrlInfo chat_id:int53 message_id:int53 button_id:int53 = LoginUrlInfo;

//@description Returns an HTTP URL that can be used to automatically authorize the user on a website after clicking an inline button of the type inlineKeyboardButtonTypeLoginUrl.
//-Use the method getLoginUrlInfo to find whether a prior user confirmation is needed. If an error is returned, then the button must be handled as an ordinary URL button
//@chat_id Chat identifier of the message with the button
//@message_id Message identifier of the message with the button
//@button_id Button identifier
//@allow_write_access Pass true to allow the bot to send messages to the current user. Phone number access can't be requested using the button
getLoginUrl chat_id:int53 message_id:int53 button_id:int53 allow_write_access:Bool = HttpUrl;


//@description Shares users after pressing a keyboardButtonTypeRequestUsers or keyboardButtonTypeRequestManagedBot button with the bot
//@source Source of the button
//@button_id Identifier of the button
//@shared_user_ids Identifiers of the shared users
//@only_check Pass true to check that the users can be shared by the button instead of actually sharing them
shareUsersWithBot source:KeyboardButtonSource button_id:int32 shared_user_ids:vector<int53> only_check:Bool = Ok;

//@description Shares a chat after pressing a keyboardButtonTypeRequestChat button with the bot
//@source Source of the button
//@button_id Identifier of the button
//@shared_chat_id Identifier of the shared chat
//@only_check Pass true to check that the chat can be shared by the button instead of actually sharing it. Doesn't check bot_is_member and bot_administrator_rights restrictions.
//-If the bot must be a member, then all chats from getGroupsInCommon and all chats where the user can add the bot are suitable. In the latter case, the bot will be automatically added to the chat.
//-If the bot must be an administrator, then all chats where the bot already has the requested rights or can be added to administrators by the user are suitable.
//-In the latter case, the bot will be automatically granted the requested rights
shareChatWithBot source:KeyboardButtonSource button_id:int32 shared_chat_id:int53 only_check:Bool = Ok;


//@description Sends an inline query to a bot and returns its results. Returns an error with code 502 if the bot fails to answer the query before the query timeout expires
//@bot_user_id Identifier of the target bot
//@chat_id Identifier of the chat where the query was sent
//@user_location Location of the user; pass null if unknown or the bot doesn't need the user's location
//@query Text of the query
//@offset Offset of the first entry to return; use an empty string to get the first chunk of results
getInlineQueryResults bot_user_id:int53 chat_id:int53 user_location:location query:string offset:string = InlineQueryResults;

//@description Sets the result of an inline query; for bots only
//@inline_query_id Identifier of the inline query
//@is_personal Pass true if results may be cached and returned only for the user who sent the query. By default, results may be returned to any user who sends the same query
//@button Button to be shown above inline query results; pass null if none
//@results The results of the query
//@cache_time Allowed time to cache the results of the query, in seconds
//@next_offset Offset for the next inline query; pass an empty string if there are no more results
answerInlineQuery inline_query_id:int64 is_personal:Bool button:inlineQueryResultsButton results:vector<InputInlineQueryResult> cache_time:int32 next_offset:string = Ok;

//@description Sets the result of a guest query; for bots only
//@guest_query_id Identifier of the guest query
//@result The result of the query
answerGuestQuery guest_query_id:int64 result:InputInlineQueryResult = InlineMessageId;

//@description Saves an inline message to be sent by the given user; for bots only
//@user_id Identifier of the user
//@result The description of the message
//@chat_types Types of the chats to which the message can be sent
savePreparedInlineMessage user_id:int53 result:InputInlineQueryResult chat_types:targetChatTypes = PreparedInlineMessageId;

//@description Returns an inline message prepared by a bot to be sent by the current user
//@bot_user_id Identifier of the bot that created the message
//@prepared_message_id Identifier of the prepared message
getPreparedInlineMessage bot_user_id:int53 prepared_message_id:string = PreparedInlineMessage;

//@description Saves a keyboard button to be shown to the given user; for bots only
//@user_id Identifier of the user
//@button The button; must be of the type keyboardButtonTypeRequestUsers, keyboardButtonTypeRequestChat, or keyboardButtonTypeRequestManagedBot
savePreparedKeyboardButton user_id:int53 button:keyboardButton = Text;

//@description Returns a keyboard button prepared by the bot for the user.
//-The button will be of the type keyboardButtonTypeRequestUsers, keyboardButtonTypeRequestChat, or keyboardButtonTypeRequestManagedBot
//@bot_user_id Identifier of the bot that created the button
//@prepared_button_id Identifier of the prepared button
getPreparedKeyboardButton bot_user_id:int53 prepared_button_id:string = KeyboardButton;


//@description Returns the highest-grossing Web App bots
//@offset Offset of the first entry to return as received from the previous request; use an empty string to get the first chunk of results
//@limit The maximum number of bots to be returned; up to 100
getGrossingWebAppBots offset:string limit:int32 = FoundUsers;

//@description Returns information about a Web App by its short name. Returns a 404 error if the Web App is not found
//@bot_user_id Identifier of the target bot
//@web_app_short_name Short name of the Web App
searchWebApp bot_user_id:int53 web_app_short_name:string = FoundWebApp;

//@description Returns a default placeholder for Web Apps of a bot. This is an offline method. Returns a 404 error if the placeholder isn't known
//@bot_user_id Identifier of the target bot
getWebAppPlaceholder bot_user_id:int53 = Outline;

//@description Returns an HTTPS URL of a Web App to open after a link of the type internalLinkTypeWebApp is clicked
//@chat_id Identifier of the chat in which the link was clicked; pass 0 if none
//@bot_user_id Identifier of the target bot
//@web_app_short_name Short name of the Web App
//@start_parameter Start parameter from internalLinkTypeWebApp
//@allow_write_access Pass true if the current user allowed the bot to send them messages
//@parameters Parameters to use to open the Web App
getWebAppLinkUrl chat_id:int53 bot_user_id:int53 web_app_short_name:string start_parameter:string allow_write_access:Bool parameters:webAppOpenParameters = WebAppUrl;

//@description Returns information needed to open the main Web App of a bot
//@chat_id Identifier of the chat in which the Web App is opened; pass 0 if none
//@bot_user_id Identifier of the target bot. If the bot is restricted for the current user, then show an error instead of calling the method
//@start_parameter Start parameter from internalLinkTypeMainWebApp
//@parameters Parameters to use to open the Web App
getMainWebApp chat_id:int53 bot_user_id:int53 start_parameter:string parameters:webAppOpenParameters = MainWebApp;

//@description Returns an HTTPS URL of a Web App to open from the side menu, a keyboardButtonTypeWebApp button, or an inlineQueryResultsButtonTypeWebApp button
//@bot_user_id Identifier of the target bot. If the bot is restricted for the current user, then show an error instead of calling the method
//@url The URL from a keyboardButtonTypeWebApp button, inlineQueryResultsButtonTypeWebApp button, or an empty string when the bot is opened from the side menu
//@parameters Parameters to use to open the Web App
getWebAppUrl bot_user_id:int53 url:string parameters:webAppOpenParameters = WebAppUrl;

//@description Returns an HTTPS URL of a Web App of a guard bot to open after receiving chatJoinResultGuardBotApprovalRequired
//@query_id Unique identifier of the join request as received in chatJoinResultGuardBotApprovalRequired
//@parameters Parameters to use to open the Web App
getGuardBotWebAppUrl query_id:int64 parameters:webAppOpenParameters = WebAppUrl;

//@description Sends data received from a keyboardButtonTypeWebApp Web App to a bot
//@bot_user_id Identifier of the target bot
//@button_text Text of the keyboardButtonTypeWebApp button that opened the Web App
//@data The data
sendWebAppData bot_user_id:int53 button_text:string data:string = Ok;

//@description Informs TDLib that a Web App is being opened from the attachment menu, a botMenuButton button, an internalLinkTypeAttachmentMenuBot link, or an inlineKeyboardButtonTypeWebApp button.
//-For each bot, a confirmation alert about data sent to the bot must be shown once
//@chat_id Identifier of the chat in which the Web App is opened. The Web App can't be opened in secret chats
//@bot_user_id Identifier of the bot providing the Web App. If the bot is restricted for the current user, then show an error instead of calling the method
//@url The URL from an inlineKeyboardButtonTypeWebApp button, a botMenuButton button, an internalLinkTypeAttachmentMenuBot link, or an empty string otherwise
//@topic_id Topic in which the message will be sent; pass null if none
//@reply_to Information about the message or story to be replied to in the message sent by the Web App; pass null if none
//@parameters Parameters to use to open the Web App
openWebApp chat_id:int53 bot_user_id:int53 url:string topic_id:MessageTopic reply_to:InputMessageReplyTo parameters:webAppOpenParameters = WebAppInfo;

//@description Informs TDLib that a previously opened Web App was closed @web_app_launch_id Identifier of the Web App launch, received from openWebApp
closeWebApp web_app_launch_id:int64 = Ok;

//@description Sets the result of interaction with a Web App and sends the corresponding message on behalf of the user to the chat from which the query originated; for bots only
//@web_app_query_id Identifier of the Web App query
//@result The result of the query
answerWebAppQuery web_app_query_id:string result:InputInlineQueryResult = InlineMessageId;

//@description Checks whether a file can be downloaded and saved locally by a Web App request
//@bot_user_id Identifier of the bot providing the Web App
//@file_name Name of the file
//@url URL of the file
checkWebAppFileDownload bot_user_id:int53 file_name:string url:string = Ok;

//@description Sets the result of a chat join query; for bots only
//@query_id Identifier of the query
//@result The result; must be null if a URL is passed
//@url URL of the Web App to open; must be empty if a result is passed
answerChatJoinRequestQuery query_id:int64 result:ChatJoinRequestResult url:string = Ok;


//@description Sends a callback query to a bot and returns an answer. Returns an error with code 502 if the bot fails to answer the query before the query timeout expires
//@chat_id Identifier of the chat with the message
//@message_id Identifier of the message from which the query originated. The message must not be scheduled
//@payload Query payload
getCallbackQueryAnswer chat_id:int53 message_id:int53 payload:CallbackQueryPayload = CallbackQueryAnswer;

//@description Sets the result of a callback query; for bots only
//@callback_query_id Identifier of the callback query
//@text Text of the answer
//@show_alert Pass true to show an alert to the user instead of a toast notification
//@url URL to be opened
//@cache_time Time during which the result of the query can be cached, in seconds
answerCallbackQuery callback_query_id:int64 text:string show_alert:Bool url:string cache_time:int32 = Ok;

//@description Sets the result of a widget query; for bots only
//@widget_query_id Identifier of the widget query
//@data Data to be returned to the widget
answerWidgetQuery widget_query_id:int64 data:string = Ok;


//@description Sends a widget query to a bot and returns an answer. Returns an error with code 502 if the bot fails to answer the query before the query timeout expires
//@chat_id Identifier of the chat with the message
//@message_id Identifier of the widget message from which the query originated. The message must not be scheduled
//@query_type Type of the query
//@data Data of the query
getWidgetQueryAnswer chat_id:int53 message_id:int53 query_type:WidgetQueryType data:bytes = WidgetQueryAnswer;

//@description Returns the current public data of a widget. Must be called only if the widget is visible on the screen and asked to poll its public data
//@chat_id Identifier of the chat with the message
//@message_id Identifier of the widget message. The message must not be scheduled
getWidgetPublicData chat_id:int53 message_id:int53 = WidgetPublicData;

//@description Sends a profile widget query to a bot and returns an answer. Returns an error with code 502 if the bot fails to answer the query before the query timeout expires
//@bot_user_id Identifier of the bot
//@query_type Type of the query
//@data Data of the query
getBotProfileWidgetQueryAnswer bot_user_id:int53 query_type:WidgetQueryType data:bytes = WidgetQueryAnswer;

//@description Returns the current public data of the profile widget of a bot. Must be called only if the widget is visible on the screen and asked to poll its public data
//@bot_user_id Identifier of the bot
getBotProfileWidgetPublicData bot_user_id:int53 = WidgetPublicData;


//@description Sets the result of a shipping query; for bots only
//@shipping_query_id Identifier of the shipping query
//@shipping_options Available shipping options
//@error_message An error message; empty on success
answerShippingQuery shipping_query_id:int64 shipping_options:vector<shippingOption> error_message:string = Ok;

//@description Sets the result of a pre-checkout query; for bots only @pre_checkout_query_id Identifier of the pre-checkout query @error_message An error message; empty on success
answerPreCheckoutQuery pre_checkout_query_id:int64 error_message:string = Ok;


//@description Updates the game score of the specified user in the game; for bots only
//@chat_id The chat to which the message with the game belongs
//@message_id Identifier of the message
//@edit_message Pass true to edit the game message to include the current scoreboard
//@user_id User identifier
//@score The new score
//@force Pass true to update the score even if it decreases. If the score is 0, the user will be deleted from the high score table
setGameScore chat_id:int53 message_id:int53 edit_message:Bool user_id:int53 score:int32 force:Bool = Message;

//@description Updates the game score of the specified user in a game; for bots only
//@inline_message_id Inline message identifier
//@edit_message Pass true to edit the game message to include the current scoreboard
//@user_id User identifier
//@score The new score
//@force Pass true to update the score even if it decreases. If the score is 0, the user will be deleted from the high score table
setInlineGameScore inline_message_id:string edit_message:Bool user_id:int53 score:int32 force:Bool = Ok;

//@description Returns the high scores for a game and some part of the high score table in the range of the specified user; for bots only
//@chat_id The chat that contains the message with the game
//@message_id Identifier of the message
//@user_id User identifier
getGameHighScores chat_id:int53 message_id:int53 user_id:int53 = GameHighScores;

//@description Returns game high scores and some part of the high score table in the range of the specified user; for bots only
//@inline_message_id Inline message identifier
//@user_id User identifier
getInlineGameHighScores inline_message_id:string user_id:int53 = GameHighScores;


//@description Deletes the default reply markup from a chat. Must be called after a one-time keyboard or a replyMarkupForceReply reply markup has been used or dismissed
//@chat_id Chat identifier
//@message_id The message identifier of the used keyboard
deleteChatReplyMarkup chat_id:int53 message_id:int53 = Ok;


//@description Sends a notification about user activity in a chat
//@chat_id Chat identifier
//@topic_id Identifier of the topic in which the action is performed; pass null if none
//@business_connection_id Unique identifier of the business connection on behalf of which to send the request; for bots only
//@action The action description; pass null to cancel the currently active action
sendChatAction chat_id:int53 topic_id:MessageTopic business_connection_id:string action:ChatAction = Ok;

//@description Sends a draft for a text message being generated; for bots only
//@chat_id Chat identifier
//@forum_topic_id The identifier of the forum topic in which the message will be sent; pass 0 if none
//@draft_id Unique identifier of the draft
//@can_stop Pass true to show the user a button to stop further drafts
//@keep_on_stop Pass true to keep the current draft when the user stops further generation
//@text Draft text of the message; pass null to show a "Thinking..." placeholder
sendTextMessageDraft chat_id:int53 forum_topic_id:int32 draft_id:int64 can_stop:Bool keep_on_stop:Bool text:formattedText = Ok;

//@description Sends a draft for a rich message being generated; for bots only
//@chat_id Chat identifier
//@forum_topic_id The identifier of the forum topic in which the message will be sent; pass 0 if none
//@draft_id Unique identifier of the draft
//@can_stop Pass true to show the user a button to stop further drafts
//@keep_on_stop Pass true to keep the current draft when the user stops further generation
//@message Draft of the message; file upload isn't supported
sendRichMessageDraft chat_id:int53 forum_topic_id:int32 draft_id:int64 can_stop:Bool keep_on_stop:Bool message:inputRichMessage = Ok;

//@description Stops a pending message generation by a bot
//@chat_id Identifier of the chat with the bot
//@topic_id Identifier of the topic in which the action is performed; pass null if none
//@draft_id Unique identifier of the message draft within the message thread
stopPendingMessage chat_id:int53 topic_id:MessageTopic draft_id:int64 = Ok;


//@description Informs TDLib that the chat is opened by the user.
//-Many useful activities depend on the chat being opened or closed (e.g., in supergroups and channels, all updates are received only for opened chats)
//@chat_id Chat identifier
openChat chat_id:int53 = Ok;

//@description Informs TDLib that the chat is closed by the user. Many useful activities depend on the chat being opened or closed @chat_id Chat identifier
closeChat chat_id:int53 = Ok;

//@description Informs TDLib that messages are being viewed by the user.
//-Sponsored messages must be marked as viewed only when the entire text of the message is shown on the screen (excluding the button).
//-Many useful activities depend on whether the messages are currently being viewed or not
//-(e.g., marking messages as read, incrementing a view counter, updating a view counter, removing deleted messages in supergroups and channels)
//@chat_id Chat identifier
//@message_ids The identifiers of the messages being viewed
//@source Source of the message view; pass null to guess the source based on the chat open state
//@force_read Pass true to mark as read the specified messages even if the chat is closed
viewMessages chat_id:int53 message_ids:vector<int53> source:MessageSource force_read:Bool = Ok;

//@description Informs TDLib that the message content has been opened (e.g., the user has opened a photo, video, document, location, or venue, or has listened to an audio file or voice note message).
//-An updateMessageContentOpened update will be generated if something has changed
//@chat_id Chat identifier of the message
//@message_id Identifier of the message with the opened content
openMessageContent chat_id:int53 message_id:int53 = Ok;

//@description Informs TDLib that a message with an animated emoji was clicked by the user. Returns a big animated sticker to be played or a 404 error if the usual animation needs to be played
//@chat_id Chat identifier of the message
//@message_id Identifier of the clicked message
clickAnimatedEmojiMessage chat_id:int53 message_id:int53 = Sticker;

//@description Informs TDLib that an audio file was listened to by the user
//@audio_file_id Identifier of the file with the audio
//@duration Duration of listening to the audio, in seconds
listenToAudio audio_file_id:int32 duration:int32 = Ok;

//@description Informs TDLib about details of a message view by the user from a chat, a message thread, or a forum topic history. The method must be called if
//-the message wasn't seen for more than 300 milliseconds, the viewport was destroyed, or the total view duration exceeded 5 minutes
//@chat_id Chat identifier
//@message_id The identifier of the message being viewed
//@time_in_view_ms The amount of time the message was seen by at least 1 pixel, in milliseconds
//@active_time_in_view_ms The amount of time the message was seen by at least 1 pixel within 15 seconds after any action from the user, in milliseconds
//@height_to_viewport_ratio_per_mille The ratio of the full message height to the viewport height in 1/1000 fractions, even for message previews;
//-0 if the full message height is unknown
//@seen_range_ratio_per_mille The ratio of the viewed message height to the full message height in 1/1000 fractions; 0-1000; 0 if the full message height is unknown
//@source Source of the message view; pass null if unknown
//@recommendation The newsfeed recommendation that led to the message view; pass null if the view isn't related to a recommendation
sendMessageViewMetrics chat_id:int53 message_id:int53 time_in_view_ms:int32 active_time_in_view_ms:int32 height_to_viewport_ratio_per_mille:int32 seen_range_ratio_per_mille:int32 source:MessageSource recommendation:newsfeedRecommendation = Ok;

//@description Returns an HTTPS or a tg: link with the given type. Can be called before authorization
//@type Expected type of the link
//@is_http Pass true to create an HTTPS link (only available for some link types); pass false to create a tg: link
getInternalLink type:InternalLinkType is_http:Bool = HttpUrl;

//@description Returns information about the type of internal link. Returns a 404 error if the link is not internal. Can be called before authorization @link The link
getInternalLinkType link:string = InternalLinkType;

//@description Returns information about an action to be done when the current user clicks an external link. Don't use this method for links from secret chats
//-if link preview is disabled in secret chats, and use getLinkWebBrowserType directly
//@link The link
getExternalLinkInfo link:string = LoginUrlInfo;

//@description Returns an HTTP URL that can be used to automatically authorize the current user on a website after clicking an HTTP link.
//-Use the method getExternalLinkInfo to find whether a prior user confirmation is needed. May return an empty link if just a toast about successful login has to be shown
//@link The HTTP link
//@allow_write_access Pass true if the current user allowed the bot that was returned in getExternalLinkInfo to send them messages
getExternalLink link:string allow_write_access:Bool = HttpUrl;

//@description Returns the type of the web browser that must be used to open the link
//@link The HTTP link
getLinkWebBrowserType link:string = WebBrowserType;

//@description Returns information about an OAuth deep link. Use checkOauthRequestMatchCode, acceptOauthRequest, or declineOauthRequest to process the link
//@url URL of the link
//@in_app_origin Origin of the OAuth request if the request was received from the in-app browser; pass an empty string otherwise
getOauthLinkInfo url:string in_app_origin:string = OauthLinkInfo;

//@description Checks a match-code for an OAuth authorization request. If it fails, then the authorization request has failed. Otherwise,
//-an authorization confirmation dialog must be shown and the link must be processed using acceptOauthRequest or declineOauthRequest
//@url URL of the OAuth deep link
//@match_code The matching code chosen by the user
checkOauthRequestMatchCode url:string match_code:string = Ok;

//@description Accepts an OAuth authorization request. Returns an HTTP URL to open after successful authorization.
//-May return an empty link if just a toast about successful login has to be shown
//@url URL of the OAuth deep link
//@match_code The matching code chosen by the user
//@allow_write_access Pass true if the current user allowed the bot that was returned in getOauthLinkInfo to send them messages
//@allow_phone_number_access Pass true if the current user allowed the bot that was returned in getOauthLinkInfo to access their phone number
//@ton_connect_connect_data Pass data required to access the user's TON wallet via TON Connect if the current user allowed this; pass null if the access wasn't requested or the user declined access
acceptOauthRequest url:string match_code:string allow_write_access:Bool allow_phone_number_access:Bool ton_connect_connect_data:tonConnectConnectData = HttpUrl;

//@description Declines an OAuth authorization request
//@url URL of the OAuth deep link
declineOauthRequest url:string = Ok;


//@description Marks all mentions in a chat as read @chat_id Chat identifier
readAllChatMentions chat_id:int53 = Ok;

//@description Marks all reactions in a chat as read @chat_id Chat identifier
readAllChatReactions chat_id:int53 = Ok;

//@description Marks all poll votes in a chat as read @chat_id Chat identifier
readAllChatPollVotes chat_id:int53 = Ok;


//@description Returns an existing chat corresponding to a given user
//@user_id User identifier
//@force Pass true to create the chat without a network request. In this case, all information about the chat except its type, title, and photo can be incorrect
createPrivateChat user_id:int53 force:Bool = Chat;

//@description Returns an existing chat corresponding to a known basic group
//@basic_group_id Basic group identifier
//@force Pass true to create the chat without a network request. In this case, all information about the chat except its type, title, and photo can be incorrect
createBasicGroupChat basic_group_id:int53 force:Bool = Chat;

//@description Returns an existing chat corresponding to a known supergroup or channel
//@supergroup_id Supergroup or channel identifier
//@force Pass true to create the chat without a network request. In this case, all information about the chat except its type, title, and photo can be incorrect
createSupergroupChat supergroup_id:int53 force:Bool = Chat;

//@description Returns an existing chat corresponding to a known secret chat @secret_chat_id Secret chat identifier
createSecretChat secret_chat_id:int32 = Chat;

//@description Creates a new basic group and sends a corresponding messageBasicGroupChatCreate. Returns information about the newly created chat
//@user_ids Identifiers of users to be added to the basic group; may be empty to create a basic group without other members
//@title Title of the new basic group; 1-128 characters
//@message_auto_delete_time Message auto-delete time value, in seconds; must be from 0 up to 365 * 86400 and be divisible by 86400. If 0, then messages aren't deleted automatically
createNewBasicGroupChat user_ids:vector<int53> title:string message_auto_delete_time:int32 = CreatedBasicGroupChat;

//@description Creates a new supergroup or channel and sends a corresponding messageSupergroupChatCreate. Returns the newly created chat
//@title Title of the new chat; 1-128 characters
//@is_forum Pass true to create a forum supergroup chat
//@is_channel Pass true to create a channel chat; ignored if a forum is created
//@param_description Chat description; 0-255 characters
//@location Chat location if a location-based supergroup is being created; pass null to create an ordinary supergroup chat
//@message_auto_delete_time Message auto-delete time value, in seconds; must be from 0 up to 365 * 86400 and be divisible by 86400. If 0, then messages aren't deleted automatically
//@for_import Pass true to create a supergroup for importing messages using importMessages
createNewSupergroupChat title:string is_forum:Bool is_channel:Bool description:string location:chatLocation message_auto_delete_time:int32 for_import:Bool = Chat;

//@description Creates a new secret chat. Returns the newly created chat @user_id Identifier of the target user
createNewSecretChat user_id:int53 = Chat;

//@description Creates a new supergroup from an existing basic group and sends a corresponding messageChatUpgradeTo and messageChatUpgradeFrom; requires owner privileges.
//-Deactivates the original basic group
//@chat_id Identifier of the chat to upgrade
upgradeBasicGroupChatToSupergroupChat chat_id:int53 = Chat;


//@description Returns chat lists to which the chat can be added. This is an offline method @chat_id Chat identifier
getChatListsToAddChat chat_id:int53 = ChatLists;

//@description Adds a chat to a chat list. A chat can't be simultaneously in the Main and Archive chat lists, so it is automatically removed from the other one if needed
//@chat_id Chat identifier
//@chat_list The chat list. Use getChatListsToAddChat to get suitable chat lists
addChatToList chat_id:int53 chat_list:ChatList = Ok;

//@description Returns information about a chat folder by its identifier @chat_folder_id Chat folder identifier
getChatFolder chat_folder_id:int32 = ChatFolder;

//@description Creates a new chat folder. Returns information about the created chat folder.
//-There can be up to getOption("chat_folder_count_max") chat folders, but the limit can be increased with Telegram Premium
//@folder The new chat folder
createChatFolder folder:chatFolder = ChatFolderInfo;

//@description Edits an existing chat folder. Returns information about the edited chat folder @chat_folder_id Chat folder identifier @folder The edited chat folder
editChatFolder chat_folder_id:int32 folder:chatFolder = ChatFolderInfo;

//@description Deletes an existing chat folder
//@chat_folder_id Chat folder identifier
//@leave_chat_ids Identifiers of the chats to leave. The chats must be pinned or always included in the folder
deleteChatFolder chat_folder_id:int32 leave_chat_ids:vector<int53> = Ok;

//@description Returns identifiers of pinned or always included chats from a chat folder that are suggested to be left when the chat folder is deleted
//@chat_folder_id Chat folder identifier
getChatFolderChatsToLeave chat_folder_id:int32 = Chats;

//@description Returns the approximate number of chats in a chat folder being created. Main and archive chat lists must be fully preloaded for this function to work correctly
//@folder The new chat folder
getChatFolderChatCount folder:chatFolder = Count;

//@description Changes the order of chat folders
//@chat_folder_ids Identifiers of chat folders in the new correct order
//@main_chat_list_position Position of the main chat list among chat folders; 0-based. Can be non-zero only for Premium users
reorderChatFolders chat_folder_ids:vector<int32> main_chat_list_position:int32 = Ok;

//@description Toggles whether chat folder tags are enabled @are_tags_enabled Pass true to enable folder tags; pass false to disable them
toggleChatFolderTags are_tags_enabled:Bool = Ok;

//@description Returns recommended chat folders for the current user
getRecommendedChatFolders = RecommendedChatFolders;

//@description Returns the default icon name for a folder. Can be called synchronously @folder Chat folder
getChatFolderDefaultIconName folder:chatFolder = ChatFolderIcon;

//@description Returns identifiers of chats from a chat folder, suitable for adding to a chat folder invite link @chat_folder_id Chat folder identifier
getChatsForChatFolderInviteLink chat_folder_id:int32 = Chats;

//@description Creates a new invite link for a chat folder. A link can be created for a chat folder if it has only pinned and included chats
//@chat_folder_id Chat folder identifier
//@name Name of the link; 0-32 characters
//@chat_ids Identifiers of chats to be accessible by the invite link. Use getChatsForChatFolderInviteLink to get suitable chats.
//-Basic groups will be automatically converted to supergroups before link creation
createChatFolderInviteLink chat_folder_id:int32 name:string chat_ids:vector<int53> = ChatFolderInviteLink;

//@description Returns invite links created by the current user for a shareable chat folder @chat_folder_id Chat folder identifier
getChatFolderInviteLinks chat_folder_id:int32 = ChatFolderInviteLinks;

//@description Edits an invite link for a chat folder
//@chat_folder_id Chat folder identifier
//@invite_link Invite link to be edited
//@name New name of the link; 0-32 characters
//@chat_ids New identifiers of chats to be accessible by the invite link. Use getChatsForChatFolderInviteLink to get suitable chats.
//-Basic groups will be automatically converted to supergroups before link editing
editChatFolderInviteLink chat_folder_id:int32 invite_link:string name:string chat_ids:vector<int53> = ChatFolderInviteLink;

//@description Deletes an invite link for a chat folder
//@chat_folder_id Chat folder identifier
//@invite_link Invite link to be deleted
deleteChatFolderInviteLink chat_folder_id:int32 invite_link:string = Ok;

//@description Checks the validity of an invite link for a chat folder and returns information about the corresponding chat folder @invite_link Invite link to be checked
checkChatFolderInviteLink invite_link:string = ChatFolderInviteLinkInfo;

//@description Adds a chat folder by an invite link
//@invite_link Invite link for the chat folder
//@chat_ids Identifiers of the chats added to the chat folder. The chats are automatically joined if they aren't joined yet
addChatFolderByInviteLink invite_link:string chat_ids:vector<int53> = Ok;

//@description Returns new chats added to a shareable chat folder by its owner. The method must be called at most once in getOption("chat_folder_new_chats_update_period") for the given chat folder
//@chat_folder_id Chat folder identifier
getChatFolderNewChats chat_folder_id:int32 = Chats;

//@description Processes new chats added to a shareable chat folder by its owner
//@chat_folder_id Chat folder identifier
//@added_chat_ids Identifiers of the new chats that are added to the chat folder. The chats are automatically joined if they aren't joined yet
processChatFolderNewChats chat_folder_id:int32 added_chat_ids:vector<int53> = Ok;

//@description Returns settings for automatic moving of chats to and from the Archive chat list
getArchiveChatListSettings = ArchiveChatListSettings;

//@description Changes settings for automatic moving of chats to and from the Archive chat list @settings New settings
setArchiveChatListSettings settings:archiveChatListSettings = Ok;


//@description Changes the chat title. Supported only for basic groups, supergroups, and channels. Requires can_change_info member right
//@chat_id Chat identifier
//@title New title of the chat; 1-128 characters
setChatTitle chat_id:int53 title:string = Ok;

//@description Changes the photo of a chat. Supported only for basic groups, supergroups, and channels. Requires can_change_info member right
//@chat_id Chat identifier
//@photo New chat photo; pass null to delete the chat photo
setChatPhoto chat_id:int53 photo:InputChatPhoto = Ok;

//@description Changes the accent color and background custom emoji of a channel chat. Requires can_change_info administrator right
//@chat_id Chat identifier
//@accent_color_id Identifier of the accent color to use. The chat must have at least accentColor.min_channel_chat_boost_level boost level to pass the corresponding color
//@background_custom_emoji_id Identifier of a custom emoji to be shown on the reply header and link preview background; 0 if none.
//-Use chatBoostLevelFeatures.can_set_background_custom_emoji to check whether a custom emoji can be set
setChatAccentColor chat_id:int53 accent_color_id:int32 background_custom_emoji_id:int64 = Ok;

//@description Changes the accent color and background custom emoji for the profile of a supergroup or channel chat. Requires can_change_info administrator right
//@chat_id Chat identifier
//@profile_accent_color_id Identifier of the accent color to use for the profile; pass -1 if none. The chat must have at least profileAccentColor.min_supergroup_chat_boost_level for supergroups
//-or profileAccentColor.min_channel_chat_boost_level for channels boost level to pass the corresponding color
//@profile_background_custom_emoji_id Identifier of a custom emoji to be shown on the chat's profile photo background; 0 if none.
//-Use chatBoostLevelFeatures.can_set_profile_background_custom_emoji to check whether a custom emoji can be set
setChatProfileAccentColor chat_id:int53 profile_accent_color_id:int32 profile_background_custom_emoji_id:int64 = Ok;

//@description Changes the message auto-delete or self-destruct (for secret chats) time in a chat. Requires can_change_info administrator right in basic groups, supergroups, and channels.
//-Message auto-delete time can't be changed in a chat with the current user (Saved Messages) and the chat 777000 (Telegram)
//@chat_id Chat identifier
//@message_auto_delete_time New time value, in seconds; unless the chat is secret, it must be from 0 up to 365 * 86400 and be divisible by 86400. If 0, then messages aren't deleted automatically
setChatMessageAutoDeleteTime chat_id:int53 message_auto_delete_time:int32 = Ok;

//@description Changes the emoji status of a chat. Use chatBoostLevelFeatures.can_set_emoji_status to check whether an emoji status can be set. Requires can_change_info administrator right
//@chat_id Chat identifier
//@emoji_status New emoji status; pass null to remove the emoji status
setChatEmojiStatus chat_id:int53 emoji_status:emojiStatus = Ok;

//@description Changes the chat members' permissions. Supported only for basic groups and supergroups. Requires can_restrict_members administrator right
//@chat_id Chat identifier
//@permissions New non-administrator members' permissions in the chat
setChatPermissions chat_id:int53 permissions:chatPermissions = Ok;

//@description Sets the background in a specific chat.
//-Supported only in private and secret chats with non-deleted users, and in chats with a sufficient boost level and can_change_info administrator right
//@chat_id Chat identifier
//@background The input background to use; pass null to create a new filled or chat theme background
//@type Background type; pass null to use the default background type for the chosen background; backgroundTypeChatTheme isn't supported for private and secret chats.
//-Use chatBoostLevelFeatures.chat_theme_background_count and chatBoostLevelFeatures.can_set_custom_background to check whether the background type can be set in the boosted chat
//@dark_theme_dimming Dimming of the background in dark themes, as a percentage; 0-100. Applied only to Wallpaper and Fill types of background
//@only_for_self Pass true to set the background only for self; pass false to set the background for all chat users. Always false for backgrounds set in boosted chats.
//-The background can be set for both users only by Telegram Premium users and if the set background isn't of the type inputBackgroundPrevious
setChatBackground chat_id:int53 background:InputBackground type:BackgroundType dark_theme_dimming:int32 only_for_self:Bool = Ok;

//@description Deletes the background in a specific chat
//@chat_id Chat identifier
//@restore_previous Pass true to restore the previously set background. Can be used only in private and secret chats with non-deleted users if userFullInfo.set_chat_background == true.
//-Supposed to be used from messageChatSetBackground messages with the currently set background that was set for both sides by the other user
deleteChatBackground chat_id:int53 restore_previous:Bool = Ok;

//@description Returns gift chat themes available to the current user
//@offset Offset of the first entry to return as received from the previous request; use an empty string to get the first chunk of results
//@limit The maximum number of chat themes to return
getGiftChatThemes offset:string limit:int32 = GiftChatThemes;

//@description Changes the chat theme. Supported only in private and secret chats @chat_id Chat identifier @theme New chat theme; pass null to return the default theme
setChatTheme chat_id:int53 theme:InputChatTheme = Ok;

//@description Changes the draft message in a chat or a topic
//@chat_id Chat identifier
//@topic_id Topic in which the draft will be changed; pass null to change the draft for the chat itself
//@draft_message New draft message; pass null to remove the draft
setChatDraftMessage chat_id:int53 topic_id:MessageTopic draft_message:draftMessage = Ok;

//@description Changes default parameters for text composition with AI in a chat; not supported in secret chats
//@chat_id Chat identifier
//@text_composition_parameters New default parameters; pass null to reset them
setChatTextCompositionParameters chat_id:int53 text_composition_parameters:textCompositionParameters = Ok;

//@description Changes the notification settings of a chat. Notification settings of a chat with the current user (Saved Messages) can't be changed
//@chat_id Chat identifier
//@notification_settings New notification settings for the chat. If the chat is muted for more than 366 days, it is considered to be muted forever
setChatNotificationSettings chat_id:int53 notification_settings:chatNotificationSettings = Ok;

//@description Changes the ability of users to save, forward, or copy chat content. Requires owner privileges in basic groups, supergroups, and channels.
//-Requires Telegram Premium to enable protected content in private chats. Not available in Saved Messages and private chats with bots or support accounts
//@chat_id Chat identifier
//@has_protected_content New value of has_protected_content
toggleChatHasProtectedContent chat_id:int53 has_protected_content:Bool = Ok;

//@description Processes a request to disable has_protected_content in a chat
//@chat_id Chat identifier
//@request_message_id Identifier of the message with the request. The message must be incoming and have content of the type messageChatHasProtectedContentDisableRequested
//@approve Pass true to approve the request; pass false to reject the request
processChatHasProtectedContentDisableRequest chat_id:int53 request_message_id:int53 approve:Bool = Ok;

//@description Changes the view_as_topics setting of a forum chat or Saved Messages @chat_id Chat identifier @view_as_topics New value of view_as_topics
toggleChatViewAsTopics chat_id:int53 view_as_topics:Bool = Ok;

//@description Changes the translatable state of a chat @chat_id Chat identifier @is_translatable New value of is_translatable
toggleChatIsTranslatable chat_id:int53 is_translatable:Bool = Ok;

//@description Changes the marked as unread state of a chat @chat_id Chat identifier @is_marked_as_unread New value of is_marked_as_unread
toggleChatIsMarkedAsUnread chat_id:int53 is_marked_as_unread:Bool = Ok;

//@description Changes the value of the default disable_notification parameter, used when a message is sent to a chat
//@chat_id Chat identifier
//@default_disable_notification New value of default_disable_notification
toggleChatDefaultDisableNotification chat_id:int53 default_disable_notification:Bool = Ok;

//@description Changes reactions available in a chat. Available in basic groups, supergroups, and channels. Requires can_change_info member right
//@chat_id Identifier of the chat
//@available_reactions Reactions available in the chat. All explicitly specified emoji reactions must be active.
//-In channel chats, up to the chat's boost level custom emoji reactions can be explicitly specified
setChatAvailableReactions chat_id:int53 available_reactions:ChatAvailableReactions = Ok;

//@description Changes application-specific data associated with a chat @chat_id Chat identifier @client_data New value of client_data
setChatClientData chat_id:int53 client_data:string = Ok;

//@description Changes information about a chat. Available in basic groups, supergroups, and channels. Requires can_change_info member right
//@chat_id Identifier of the chat
//@param_description New chat description; 0-255 characters
setChatDescription chat_id:int53 description:string = Ok;

//@description Changes the discussion group of a channel chat; requires can_change_info administrator right in the channel if it is specified
//@chat_id Identifier of the channel chat.
//-Pass 0 to remove a link from the supergroup passed in the second argument to a linked channel chat (requires can_pin_messages member right in the supergroup)
//@discussion_chat_id Identifier of a new channel's discussion group. Use 0 to remove the discussion group. Use the method getSuitableDiscussionChats to find all suitable groups.
//-Basic group chats must first be upgraded to supergroup chats.
//-If new chat members don't have access to old messages in the supergroup, then toggleSupergroupIsAllHistoryAvailable must be used first to change that
setChatDiscussionGroup chat_id:int53 discussion_chat_id:int53 = Ok;

//@description Changes direct messages group settings for a channel chat; requires owner privileges in the chat
//@chat_id Identifier of the channel chat
//@is_enabled Pass true if the direct messages group is enabled for the channel chat; pass false otherwise
//@paid_message_star_count The new number of Telegram Stars that must be paid for each message that is sent to the direct messages chat
//-unless the sender is an administrator of the channel chat; 0-getOption("paid_message_star_count_max").
//-The channel will receive getOption("paid_message_earnings_per_mille") Telegram Stars for each 1000 Telegram Stars paid for message sending.
//-Requires supergroupFullInfo.can_enable_paid_messages for positive amounts
setChatDirectMessagesGroup chat_id:int53 is_enabled:Bool paid_message_star_count:int53 = Ok;

//@description Changes the location of a chat. Use supergroupFullInfo.can_set_location to check whether the method can be used
//@chat_id Chat identifier
//@location New location for the chat; must be valid and not null
setChatLocation chat_id:int53 location:chatLocation = Ok;

//@description Changes the slow mode delay of a chat. Available only in supergroups; requires can_restrict_members administrator right
//@chat_id Chat identifier
//@slow_mode_delay New slow mode delay for the chat, in seconds; must be one of 0, 5, 10, 30, 60, 300, 900, or 3600
setChatSlowModeDelay chat_id:int53 slow_mode_delay:int32 = Ok;

//@description Pins a message in a chat. A message can be pinned only if messageProperties.can_be_pinned
//@chat_id Identifier of the chat
//@message_id Identifier of the new pinned message
//@disable_notification Pass true to disable notification about the pinned message. Notifications are always disabled in channels and private chats
//@only_for_self Pass true to pin the message only for self; private chats only
pinChatMessage chat_id:int53 message_id:int53 disable_notification:Bool only_for_self:Bool = Ok;

//@description Removes a pinned message from a chat;
//-requires can_pin_messages member right if the chat is a basic group or supergroup, or can_edit_messages administrator right if the chat is a channel
//@chat_id Identifier of the chat
//@message_id Identifier of the removed pinned message
unpinChatMessage chat_id:int53 message_id:int53 = Ok;

//@description Removes all pinned messages from a chat;
//-requires can_pin_messages member right if the chat is a basic group or supergroup, or can_edit_messages administrator right if the chat is a channel
//@chat_id Identifier of the chat
unpinAllChatMessages chat_id:int53 = Ok;


//@description Adds the current user as a new member to a chat. Private and secret chats can't be joined using this method @chat_id Chat identifier
joinChat chat_id:int53 = ChatJoinResult;

//@description Removes the current user from chat members. Private and secret chats can't be left using this method @chat_id Chat identifier
leaveChat chat_id:int53 = Ok;

//@description Changes whether a channel chat is hidden from chat lists, so that its messages are shown only in the newsfeed.
//-Can be used to join a channel to show it only in the newsfeed. Can be used only if getOption("is_newsfeed_available").
//-If getOption("need_premium_for_newsfeed"), then the method can be used only by Telegram Premium users
//@chat_id Chat identifier of the channel
//@is_hidden_from_chat_lists Pass true to hide the channel from chat lists; pass false to show it in chat lists
toggleChatIsHiddenFromChatLists chat_id:int53 is_hidden_from_chat_lists:Bool = ChatJoinResult;

//@description Adds a new member to a chat; requires can_invite_users member right. Members can't be added to private or secret chats. Returns information about members who weren't added
//@chat_id Chat identifier
//@user_id Identifier of the user
//@forward_limit The number of earlier messages from the chat to be forwarded to the new member; up to 100. Ignored for supergroups and channels, or if the added user is a bot
addChatMember chat_id:int53 user_id:int53 forward_limit:int32 = FailedToAddMembers;

//@description Adds multiple new members to a chat; requires can_invite_users member right. Currently, this method is available only in supergroups and channels.
//-This method can't be used to join a chat. Members can't be added to a channel if it has more than 200 members. Returns information about members who weren't added
//@chat_id Chat identifier
//@user_ids Identifiers of the users to be added to the chat. The maximum number of added users is 20 for supergroups and 100 for channels
addChatMembers chat_id:int53 user_ids:vector<int53> = FailedToAddMembers;

//@description Changes the status of a chat member; requires can_invite_users member right to add a chat member, can_promote_members administrator right to change administrator rights of the member,
//-and can_restrict_members administrator right to change restrictions of a user. This function is currently not suitable for transferring chat ownership; use transferChatOwnership instead.
//-Use addChatMember or banChatMember if some additional parameters need to be passed
//@chat_id Chat identifier
//@member_id Member identifier. Chats can only be banned and unbanned in supergroups and channels
//@status The new status of the member in the chat
setChatMemberStatus chat_id:int53 member_id:MessageSender status:ChatMemberStatus = Ok;

//@description Changes the tag or custom title of a chat member; requires can_manage_tags administrator right to change the tag of other users; for basic groups and supergroups only
//@chat_id Chat identifier
//@user_id Identifier of the user whose tag is changed. Chats can't have member tags
//@tag The new tag of the member in the chat; 0-16 characters without emoji
setChatMemberTag chat_id:int53 user_id:int53 tag:string = Ok;

//@description Bans a member in a chat; requires can_restrict_members administrator right. Members can't be banned in private or secret chats.
//-In supergroups and channels, the user will not be able to return to the group on their own using invite links, etc., unless unbanned first
//@chat_id Chat identifier
//@member_id Member identifier
//@banned_until_date Point in time (Unix timestamp) when the user will be unbanned; 0 if never. If the user is banned for more than 366 days
//-or for less than 30 seconds from the current time, the user is considered to be banned forever. Ignored in basic groups and if a chat is banned
//@revoke_messages Pass true to delete all messages in the chat for the user who is being removed. Always true for supergroups and channels
banChatMember chat_id:int53 member_id:MessageSender banned_until_date:int32 revoke_messages:Bool = Ok;

//@description Checks whether the current session can be used to transfer chat ownership to another user
canTransferOwnership = CanTransferOwnershipResult;

//@description Changes the owner of a chat; for basic groups, supergroups, and channel chats only; requires owner privileges in the chat.
//-Use the method canTransferOwnership to check whether the ownership can be transferred from the current session
//@chat_id Chat identifier
//@user_id Identifier of the user to whom to transfer the ownership. The ownership can't be transferred to a bot or to a deleted user
//@password The 2-step verification password of the current user
transferChatOwnership chat_id:int53 user_id:int53 password:string = Ok;

//@description Returns the user who will become the owner of the chat after 7 days if the current user does not return to the supergroup or channel during that period or immediately for basic groups;
//-requires owner privileges in the chat. Available only in basic groups, supergroups, and channel chats
//@chat_id Chat identifier
getChatOwnerAfterLeaving chat_id:int53 = User;

//@description Returns information about a single member of a chat @chat_id Chat identifier @member_id Member identifier
getChatMember chat_id:int53 member_id:MessageSender = ChatMember;

//@description Searches for a specified query in the first name, last name, and usernames of the members of a specified chat. Requires administrator rights if the chat is a channel
//@chat_id Chat identifier
//@query Query to search for
//@limit The maximum number of users to be returned; up to 200
//@filter The type of users to search for; pass null to search among all chat members
searchChatMembers chat_id:int53 query:string limit:int32 filter:ChatMembersFilter = ChatMembers;

//@description Returns a list of administrators of the chat with their custom titles @chat_id Chat identifier
getChatAdministrators chat_id:int53 = ChatAdministrators;


//@description Clears message drafts in all chats @exclude_secret_chats Pass true to keep local message drafts in secret chats
clearAllDraftMessages exclude_secret_chats:Bool = Ok;


//@description Returns the current state of stake dice
getStakeDiceState = StakeDiceState;


//@description Returns a saved notification sound by its identifier. Returns a 404 error if there is no saved notification sound with the specified identifier
//@notification_sound_id Identifier of the notification sound
getSavedNotificationSound notification_sound_id:int64 = NotificationSound;

//@description Returns the list of saved notification sounds. If a sound isn't in the list, then the default sound needs to be used
getSavedNotificationSounds = NotificationSounds;

//@description Adds a new notification sound to the list of saved notification sounds. The new notification sound is added to the top of the list.
//-If it is already in the list, its position isn't changed
//@sound Notification sound file to add
addSavedNotificationSound sound:InputFile = NotificationSound;

//@description Removes a notification sound from the list of saved notification sounds @notification_sound_id Identifier of the notification sound
removeSavedNotificationSound notification_sound_id:int64 = Ok;


//@description Returns the list of chats with non-default notification settings for new messages
//@scope If specified, only chats from the scope will be returned; pass null to return chats from all scopes
//@compare_sound Pass true to include in the response chats with only non-default sound
getChatNotificationSettingsExceptions scope:NotificationSettingsScope compare_sound:Bool = Chats;

//@description Returns the notification settings for chats of a given type @scope Types of chats for which to return the notification settings information
getScopeNotificationSettings scope:NotificationSettingsScope = ScopeNotificationSettings;

//@description Changes notification settings for chats of a given type
//@scope Types of chats for which to change the notification settings
//@notification_settings The new notification settings for the given scope
setScopeNotificationSettings scope:NotificationSettingsScope notification_settings:scopeNotificationSettings = Ok;

//@description Changes notification settings for reactions @notification_settings The new notification settings for reactions
setReactionNotificationSettings notification_settings:reactionNotificationSettings = Ok;

//@description Resets all chat and scope notification settings to their default values. By default, all chats are unmuted and message previews are shown
resetAllNotificationSettings = Ok;


//@description Changes the pinned state of a chat. There can be up to getOption("pinned_chat_count_max")/getOption("pinned_archived_chat_count_max")
//-pinned non-secret chats and the same number of secret chats in the main/archive chat list. The limit can be increased with Telegram Premium
//@chat_list Chat list in which to change the pinned state of the chat
//@chat_id Chat identifier
//@is_pinned Pass true to pin the chat; pass false to unpin it
toggleChatIsPinned chat_list:ChatList chat_id:int53 is_pinned:Bool = Ok;

//@description Changes the order of pinned chats @chat_list Chat list in which to change the order of pinned chats @chat_ids The new list of pinned chats
setPinnedChats chat_list:ChatList chat_ids:vector<int53> = Ok;

//@description Traverses all chats in a chat list and marks all messages in the chats as read @chat_list Chat list in which to mark all chats as read
readChatList chat_list:ChatList = Ok;


//@description Returns the current weather in the given location @location The location
getCurrentWeather location:location = CurrentWeather;


//@description Returns a story
//@story_poster_chat_id Identifier of the chat that posted the story
//@story_id Story identifier
//@only_local Pass true to get only locally available information without sending network requests
getStory story_poster_chat_id:int53 story_id:int32 only_local:Bool = Story;

//@description Returns supergroup and channel chats in which the current user has the right to post stories. The chats must be rechecked with canPostStory before actually trying to post a story there
getChatsToPostStories = Chats;

//@description Checks whether the current user can post a story on behalf of a chat; requires can_post_stories administrator right for supergroup and channel chats
//@chat_id Chat identifier. Pass the Saved Messages chat identifier when posting a story on behalf of the current user
canPostStory chat_id:int53 = CanPostStoryResult;

//@description Posts a new story on behalf of a chat; requires can_post_stories administrator right for supergroup and channel chats. Returns a temporary story
//@chat_id Identifier of the chat that will post the story. Pass the Saved Messages chat identifier when posting a story on behalf of the current user
//@content Content of the story
//@areas Clickable rectangular areas to be shown on the story media; pass null if none
//@caption Story caption; pass null to use an empty caption; 0-getOption("story_caption_length_max") characters; can have entities only if getOption("can_use_text_entities_in_story_caption")
//@music Music to be attached to the story; pass null if none. The music can be up to 60 seconds long. The bot getOption("audio_search_bot_username") can be used to find the music files
//@privacy_settings The privacy settings for the story; ignored for stories posted on behalf of supergroup and channel chats
//@album_ids Identifiers of story albums to which the story will be added upon posting. An album can have up to getOption("story_album_size_max") stories
//@active_period Period after which the story is moved to the archive, in seconds; must be one of 6 * 3600, 12 * 3600, 86400, or 2 * 86400 for Telegram Premium users, and 86400 otherwise
//@from_story_full_id Full identifier of the original story whose content was used to create the story; pass null if the story isn't a repost of another story
//@is_posted_to_chat_page Pass true to keep the story accessible after expiration
//@protect_content Pass true if the content of the story must be protected from forwarding and screenshotting
postStory chat_id:int53 content:InputStoryContent areas:inputStoryAreas caption:formattedText music:inputAudio privacy_settings:StoryPrivacySettings album_ids:vector<int32> active_period:int32 from_story_full_id:storyFullId is_posted_to_chat_page:Bool protect_content:Bool = Story;

//@description Starts a new live story on behalf of a chat; requires can_post_stories administrator right for channel chats
//@chat_id Identifier of the chat that will start the live story. Pass the Saved Messages chat identifier when starting a live story on behalf of the current user, or a channel chat identifier
//@privacy_settings The privacy settings for the story; ignored for stories posted on behalf of channel chats
//@protect_content Pass true if the content of the story must be protected from screenshotting
//@is_rtmp_stream Pass true to create an RTMP stream instead of an ordinary group call
//@enable_messages Pass true to allow viewers of the story to send messages
//@paid_message_star_count The minimum number of Telegram Stars that must be paid by viewers for each sent message to the call; 0-getOption("paid_group_call_message_star_count_max")
startLiveStory chat_id:int53 privacy_settings:StoryPrivacySettings protect_content:Bool is_rtmp_stream:Bool enable_messages:Bool paid_message_star_count:int53 = StartLiveStoryResult;

//@description Changes the content and caption of a story. Can be called only if story.can_be_edited == true
//@story_poster_chat_id Identifier of the chat that posted the story
//@story_id Identifier of the story to edit
//@content New content of the story; pass null to keep the current content
//@areas New clickable rectangular areas to be shown on the story media; pass null to keep the current areas. Areas can't be edited if the story content isn't changed
//@caption New story caption; pass null to keep the current caption
editStory story_poster_chat_id:int53 story_id:int32 content:InputStoryContent areas:inputStoryAreas caption:formattedText = Ok;

//@description Changes the cover of a video story. Can be called only if story.can_be_edited == true and the story isn't being edited now
//@story_poster_chat_id Identifier of the chat that posted the story
//@story_id Identifier of the story to edit
//@cover_frame_timestamp New timestamp of the frame that will be used as the video thumbnail
editStoryCover story_poster_chat_id:int53 story_id:int32 cover_frame_timestamp:double = Ok;

//@description Changes the music attached to a story. Can be called only if story.can_be_edited == true and the story isn't being edited now
//@story_poster_chat_id Identifier of the chat that posted the story
//@story_id Identifier of the story to edit
//@music The new music; pass null to remove music from the story. The music can be up to 60 seconds long
editStoryMusic story_poster_chat_id:int53 story_id:int32 music:inputAudio = Ok;

//@description Changes the privacy settings of a story. The method can be called only for stories posted on behalf of the current user and if story.can_set_privacy_settings == true
//@story_id Identifier of the story
//@privacy_settings The new privacy settings for the story
setStoryPrivacySettings story_id:int32 privacy_settings:StoryPrivacySettings = Ok;

//@description Toggles whether a story is accessible after expiration. Can be called only if story.can_toggle_is_posted_to_chat_page == true
//@story_poster_chat_id Identifier of the chat that posted the story
//@story_id Identifier of the story
//@is_posted_to_chat_page Pass true to make the story accessible after expiration; pass false to make it private
toggleStoryIsPostedToChatPage story_poster_chat_id:int53 story_id:int32 is_posted_to_chat_page:Bool = Ok;

//@description Deletes a previously posted story. Can be called only if story.can_be_deleted == true
//@story_poster_chat_id Identifier of the chat that posted the story
//@story_id Identifier of the story to delete
deleteStory story_poster_chat_id:int53 story_id:int32 = Ok;

//@description Returns the list of chats with non-default notification settings for stories
getStoryNotificationSettingsExceptions = Chats;

//@description Loads more active stories from a story list. The loaded stories will be sent through updates. Active stories are sorted by
//-the pair (active_stories.order, active_stories.chat_id) in descending order. Returns a 404 error if all active stories have been loaded
//@story_list The story list in which to load active stories
loadActiveStories story_list:StoryList = Ok;

//@description Changes the story list in which stories from the chat are shown
//@chat_id Identifier of the chat that posted stories
//@story_list New list for active stories posted by the chat
setChatActiveStoriesList chat_id:int53 story_list:StoryList = Ok;

//@description Returns the list of active stories posted by the given chat @chat_id Chat identifier
getChatActiveStories chat_id:int53 = ChatActiveStories;

//@description Returns the list of stories that were posted by the given chat to its chat page. If from_story_id == 0, then pinned stories are returned first.
//-Then, stories are returned in reverse chronological order (i.e., in order of decreasing story.id). For optimal performance, the number of returned stories is chosen by TDLib
//@chat_id Chat identifier
//@from_story_id Identifier of the story starting from which stories must be returned; use 0 to get results from pinned and the newest story
//@limit The maximum number of stories to be returned.
//-For optimal performance, the number of returned stories is chosen by TDLib and can be smaller than the specified limit
getChatPostedToChatPageStories chat_id:int53 from_story_id:int32 limit:int32 = Stories;

//@description Returns the list of all stories posted by the given chat; requires can_edit_stories administrator right in the chat.
//-The stories are returned in reverse chronological order (i.e., in order of decreasing story.id). For optimal performance, the number of returned stories is chosen by TDLib
//@chat_id Chat identifier
//@from_story_id Identifier of the story starting from which stories must be returned; use 0 to get results from the last story
//@limit The maximum number of stories to be returned.
//-For optimal performance, the number of returned stories is chosen by TDLib and can be smaller than the specified limit
getChatArchivedStories chat_id:int53 from_story_id:int32 limit:int32 = Stories;

//@description Changes the list of pinned stories on a chat page; requires can_edit_stories administrator right in the chat
//@chat_id Identifier of the chat that posted the stories
//@story_ids New list of pinned stories. All stories must be posted to the chat page first. There can be up to getOption("pinned_story_count_max") pinned stories on a chat page
setChatPinnedStories chat_id:int53 story_ids:vector<int32> = Ok;

//@description Informs TDLib that a story is opened and is being viewed by the user
//@story_poster_chat_id The identifier of the chat that posted the opened story
//@story_id The identifier of the story
openStory story_poster_chat_id:int53 story_id:int32 = Ok;

//@description Informs TDLib that a story is closed by the user
//@story_poster_chat_id The identifier of the poster of the story to close
//@story_id The identifier of the story
closeStory story_poster_chat_id:int53 story_id:int32 = Ok;

//@description Returns reactions that can be chosen for a story @row_size Number of reactions per row; 5-25
getStoryAvailableReactions row_size:int32 = AvailableReactions;

//@description Changes the chosen reaction on a story that has already been sent; not supported for live stories
//@story_poster_chat_id The identifier of the poster of the story
//@story_id The identifier of the story
//@reaction_type Type of the reaction to set; pass null to remove the reaction. Custom emoji reactions can be used only by Telegram Premium users. Paid reactions can't be set
//@update_recent_reactions Pass true if the reaction needs to be added to recent reactions
setStoryReaction story_poster_chat_id:int53 story_id:int32 reaction_type:ReactionType update_recent_reactions:Bool = Ok;

//@description Returns interactions with a story. The method can be called only for stories posted on behalf of the current user
//@story_id Story identifier
//@query Query to search for in names, usernames, and titles; may be empty to get all relevant interactions
//@only_contacts Pass true to get only interactions by contacts; pass false to get all relevant interactions
//@prefer_forwards Pass true to get forwards and reposts first, then reactions, then other views; pass false to get interactions sorted just by interaction date
//@prefer_with_reaction Pass true to get interactions with a reaction first; pass false to get interactions sorted just by interaction date. Ignored if prefer_forwards == true
//@offset Offset of the first entry to return as received from the previous request; use an empty string to get the first chunk of results
//@limit The maximum number of story interactions to return
getStoryInteractions story_id:int32 query:string only_contacts:Bool prefer_forwards:Bool prefer_with_reaction:Bool offset:string limit:int32 = StoryInteractions;

//@description Returns interactions with a story posted in a chat. Can be used only if the story is posted on behalf of a chat and the user is an administrator in the chat
//@story_poster_chat_id The identifier of the poster of the story
//@story_id Story identifier
//@reaction_type Pass the default heart reaction or a suggested reaction type to receive only interactions with the specified reaction type; pass null to receive all interactions;
//-reactionTypePaid isn't supported
//@prefer_forwards Pass true to get forwards and reposts first, then reactions, then other views; pass false to get interactions sorted just by interaction date
//@offset Offset of the first entry to return as received from the previous request; use an empty string to get the first chunk of results
//@limit The maximum number of story interactions to return
getChatStoryInteractions story_poster_chat_id:int53 story_id:int32 reaction_type:ReactionType prefer_forwards:Bool offset:string limit:int32 = StoryInteractions;

//@description Reports a story to the Telegram moderators
//@story_poster_chat_id The identifier of the poster of the story to report
//@story_id The identifier of the story to report
//@option_id Option identifier chosen by the user; leave empty for the initial request
//@text Additional report details; 0-1024 characters; leave empty for the initial request
reportStory story_poster_chat_id:int53 story_id:int32 option_id:bytes text:string = ReportStoryResult;

//@description Activates stealth mode for stories, which hides all views of stories from the current user in the last "story_stealth_mode_past_period" seconds
//-and for the next "story_stealth_mode_future_period" seconds; for Telegram Premium users only
activateStoryStealthMode = Ok;

//@description Returns forwards of a story as a message to public chats and reposts by public channels.
//-Can be used only if the story is posted on behalf of the current user or story.can_get_statistics == true.
//-For optimal performance, the number of returned messages and stories is chosen by TDLib
//@story_poster_chat_id The identifier of the poster of the story
//@story_id The identifier of the story
//@offset Offset of the first entry to return as received from the previous request; use an empty string to get the first chunk of results
//@limit The maximum number of messages and stories to be returned; must be positive and can't be greater than 100.
//-For optimal performance, the number of returned objects is chosen by TDLib and can be smaller than the specified limit
getStoryPublicForwards story_poster_chat_id:int53 story_id:int32 offset:string limit:int32 = PublicForwards;

//@description Returns the list of story albums owned by the given chat @chat_id Chat identifier
getChatStoryAlbums chat_id:int53 = StoryAlbums;

//@description Returns the list of stories added to the given story album. For optimal performance, the number of returned stories is chosen by TDLib
//@chat_id Chat identifier
//@story_album_id Story album identifier
//@offset Offset of the first entry to return; use 0 to get results from the first album story
//@limit The maximum number of stories to be returned. For optimal performance, the number of returned stories is chosen by TDLib and can be smaller than the specified limit
getStoryAlbumStories chat_id:int53 story_album_id:int32 offset:int32 limit:int32 = Stories;

//@description Creates an album of stories; requires can_edit_stories administrator right for supergroup and channel chats
//@story_poster_chat_id Identifier of the chat that posted the stories
//@name Name of the album; 1-12 characters
//@story_ids Identifiers of stories to add to the album; 0-getOption("story_album_size_max") identifiers
createStoryAlbum story_poster_chat_id:int53 name:string story_ids:vector<int32> = StoryAlbum;

//@description Changes the order of story albums. If the albums are owned by a supergroup or a channel chat, then requires can_edit_stories administrator right in the chat
//@chat_id Identifier of the chat that owns the stories
//@story_album_ids New order of story albums
reorderStoryAlbums chat_id:int53 story_album_ids:vector<int32> = Ok;

//@description Deletes a story album. If the album is owned by a supergroup or a channel chat, then requires can_edit_stories administrator right in the chat
//@chat_id Identifier of the chat that owns the stories
//@story_album_id Identifier of the story album
deleteStoryAlbum chat_id:int53 story_album_id:int32 = Ok;

//@description Changes the name of an album of stories.
//-If the album is owned by a supergroup or a channel chat, then requires can_edit_stories administrator right in the chat. Returns the changed album
//@chat_id Identifier of the chat that owns the stories
//@story_album_id Identifier of the story album
//@name New name of the album; 1-12 characters
setStoryAlbumName chat_id:int53 story_album_id:int32 name:string = StoryAlbum;

//@description Adds stories to the beginning of a previously created story album. If the album is owned by a supergroup or a channel chat, then
//-requires can_edit_stories administrator right in the chat. Returns the changed album
//@chat_id Identifier of the chat that owns the stories
//@story_album_id Identifier of the story album
//@story_ids Identifiers of the stories to add to the album; 1-getOption("story_album_size_max") identifiers.
//-If after addition the album has more than getOption("story_album_size_max") stories, then the last ones are removed from the album
addStoryAlbumStories chat_id:int53 story_album_id:int32 story_ids:vector<int32> = StoryAlbum;

//@description Removes stories from an album. If the album is owned by a supergroup or a channel chat, then
//-requires can_edit_stories administrator right in the chat. Returns the changed album
//@chat_id Identifier of the chat that owns the stories
//@story_album_id Identifier of the story album
//@story_ids Identifiers of the stories to remove from the album
removeStoryAlbumStories chat_id:int53 story_album_id:int32 story_ids:vector<int32> = StoryAlbum;

//@description Changes the order of stories in an album. If the album is owned by a supergroup or a channel chat, then
//-requires can_edit_stories administrator right in the chat. Returns the changed album
//@chat_id Identifier of the chat that owns the stories
//@story_album_id Identifier of the story album
//@story_ids Identifiers of the stories to move to the beginning of the album. All other stories are placed in the current order after the specified stories
reorderStoryAlbumStories chat_id:int53 story_album_id:int32 story_ids:vector<int32> = StoryAlbum;


//@description Returns the list of features available on the specific chat boost level. This is an offline method
//@is_channel Pass true to get the list of features for channels; pass false to get the list of features for supergroups
//@level Chat boost level
getChatBoostLevelFeatures is_channel:Bool level:int32 = ChatBoostLevelFeatures;

//@description Returns the list of features available for different chat boost levels. This is an offline method
//@is_channel Pass true to get the list of features for channels; pass false to get the list of features for supergroups
getChatBoostFeatures is_channel:Bool = ChatBoostFeatures;

//@description Returns the list of available chat boost slots for the current user
getAvailableChatBoostSlots = ChatBoostSlots;

//@description Returns the current boost status for a supergroup or a channel chat @chat_id Identifier of the chat
getChatBoostStatus chat_id:int53 = ChatBoostStatus;

//@description Boosts a chat and returns the list of available chat boost slots for the current user after the boost
//@chat_id Identifier of the chat
//@slot_ids Identifiers of boost slots of the current user from which to apply boosts to the chat
boostChat chat_id:int53 slot_ids:vector<int32> = ChatBoostSlots;

//@description Returns an HTTPS link to boost the specified supergroup or channel chat @chat_id Identifier of the chat
getChatBoostLink chat_id:int53 = ChatBoostLink;

//@description Returns information about a link to boost a chat. Can be called for any internal link of the type internalLinkTypeChatBoost @url The link to boost a chat
getChatBoostLinkInfo url:string = ChatBoostLinkInfo;

//@description Returns the list of boosts applied to a chat; requires administrator rights in the chat
//@chat_id Identifier of the chat
//@only_gift_codes Pass true to receive only boosts received from gift codes and giveaways created by the chat
//@offset Offset of the first entry to return as received from the previous request; use an empty string to get the first chunk of results
//@limit The maximum number of boosts to be returned; up to 100. For optimal performance, the number of returned boosts can be smaller than the specified limit
getChatBoosts chat_id:int53 only_gift_codes:Bool offset:string limit:int32 = FoundChatBoosts;

//@description Returns the list of boosts applied to a chat by a given user; requires administrator rights in the chat; for bots only
//@chat_id Identifier of the chat
//@user_id Identifier of the user
getUserChatBoosts chat_id:int53 user_id:int53 = FoundChatBoosts;


//@description Returns information about a bot that can be added to the attachment or side menu @bot_user_id Bot's user identifier
getAttachmentMenuBot bot_user_id:int53 = AttachmentMenuBot;

//@description Adds a bot to or removes it from the attachment and side menus. The bot can be added to the menus only if userTypeBot.can_be_added_to_attachment_menu == true
//@bot_user_id Bot's user identifier
//@is_added Pass true to add the bot to the attachment menu; pass false to remove the bot from the attachment menu
//@allow_write_access Pass true if the current user allowed the bot to send them messages. Ignored if is_added is false
toggleBotIsAddedToAttachmentMenu bot_user_id:int53 is_added:Bool allow_write_access:Bool = Ok;


//@description Returns up to 8 emoji statuses that must be shown right after the default Premium badge in the emoji status list for self status
getThemedEmojiStatuses = EmojiStatusCustomEmojis;

//@description Returns recent emoji statuses for self status
getRecentEmojiStatuses = EmojiStatuses;

//@description Returns available upgraded gift emoji statuses for self status
getUpgradedGiftEmojiStatuses = EmojiStatuses;

//@description Returns default emoji statuses for self status
getDefaultEmojiStatuses = EmojiStatusCustomEmojis;

//@description Clears the list of recently used emoji statuses for self status
clearRecentEmojiStatuses = Ok;


//@description Returns up to 8 emoji statuses that must be shown in the emoji status list for chats
getThemedChatEmojiStatuses = EmojiStatusCustomEmojis;

//@description Returns default emoji statuses for chats
getDefaultChatEmojiStatuses = EmojiStatusCustomEmojis;

//@description Returns the list of emoji statuses, which can't be used as chat emoji status, even if they are from a sticker set with is_allowed_as_chat_emoji_status == true
getDisallowedChatEmojiStatuses = EmojiStatusCustomEmojis;


//@description Downloads a file from the cloud. Download progress and completion of the download will be notified through updateFile updates
//@file_id Identifier of the file to download
//@priority Priority of the download (1-32). The higher the priority, the earlier the file will be downloaded.
//-If the priorities of two files are equal, then the last one for which downloadFile/addFileToDownloads was called will be downloaded first
//@offset The starting position from which the file needs to be downloaded
//@limit Number of bytes that need to be downloaded starting from the "offset" position before the download will automatically be canceled; use 0 to download without a limit
//@synchronous Pass true to return the response only after the file download has succeeded, has failed, has been canceled, or a new downloadFile request
//-with different offset/limit parameters was sent; pass false to return the file state immediately, just after the download has been started
downloadFile file_id:int32 priority:int32 offset:int53 limit:int53 synchronous:Bool = File;

//@description Returns the size of the downloaded prefix of a file from a given offset, in bytes
//@file_id Identifier of the file
//@offset Offset from which the downloaded prefix size needs to be calculated
getFileDownloadedPrefixSize file_id:int32 offset:int53 = FileDownloadedPrefixSize;

//@description Stops the downloading of a file. If a file has already been downloaded, does nothing
//@file_id Identifier of a file to stop downloading
//@only_if_pending Pass true to stop downloading only if it hasn't been started, i.e., the request hasn't been sent to the server
cancelDownloadFile file_id:int32 only_if_pending:Bool = Ok;

//@description Returns a suggested name for saving a file in a given directory @file_id Identifier of the file @directory Directory in which the file is expected to be saved
getSuggestedFileName file_id:int32 directory:string = Text;

//@description Preliminarily uploads a file to the cloud before sending it in a message, which can be useful for uploading voice and video notes that are being recorded.
//-In all other cases, there is no need to upload a file in advance. Updates updateFile will be used to notify about upload progress.
//-The upload will not be completed until the file is sent in a message
//@file File to upload
//@file_type File type; pass null if unknown
//@priority Priority of the upload (1-32). The higher the priority, the earlier the file will be uploaded.
//-If the priorities of two files are equal, then the first one for which preliminaryUploadFile was called will be uploaded first
preliminaryUploadFile file:InputFile file_type:FileType priority:int32 = File;

//@description Stops the preliminary uploading of a file. Supported only for files uploaded by using preliminaryUploadFile @file_id Identifier of the file to stop uploading
cancelPreliminaryUploadFile file_id:int32 = Ok;

//@description Writes a part of a generated file.
//-This method is intended to be used only if the application has no direct access to TDLib's file system, because it is usually slower than a direct write to the destination file
//@generation_id The identifier of the generation process
//@offset The offset from which to write the data to the file
//@data The data to write
writeGeneratedFilePart generation_id:int64 offset:int53 data:bytes = Ok;

//@description Informs TDLib about file generation progress
//@generation_id The identifier of the generation process
//@expected_size Expected size of the generated file, in bytes; 0 if unknown
//@local_prefix_size The number of bytes already generated
setFileGenerationProgress generation_id:int64 expected_size:int53 local_prefix_size:int53 = Ok;

//@description Finishes the file generation
//@generation_id The identifier of the generation process
//@error If passed, the file generation has failed and must be terminated; pass null if the file generation succeeded
finishFileGeneration generation_id:int64 error:error = Ok;

//@description Reads a part of a file from the TDLib file cache and returns the read bytes. This method is intended to be used only
//-if the application has no direct access to TDLib's file system, because it is usually slower than a direct read from the file
//@file_id Identifier of the file. The file must be located in the TDLib file cache
//@offset The offset from which to read the file
//@count Number of bytes to read. An error will be returned if there are not enough bytes available in the file from the specified position.
//-Pass 0 to read all available data from the specified position
readFilePart file_id:int32 offset:int53 count:int53 = Data;

//@description Deletes a file from the TDLib file cache @file_id Identifier of the file to delete
deleteFile file_id:int32 = Ok;

//@description Adds a file from a message to the list of file downloads. Download progress and completion of the download will be notified through updateFile updates.
//-If the message database is used, the list of file downloads is persistent across application restarts. The downloading is independent of download using downloadFile,
//-i.e., it continues if downloadFile is canceled or is used to download a part of the file
//@file_id Identifier of the file to download
//@chat_id Chat identifier of the message with the file
//@message_id Message identifier
//@priority Priority of the download (1-32). The higher the priority, the earlier the file will be downloaded.
//-If the priorities of two files are equal, then the last one for which downloadFile/addFileToDownloads was called will be downloaded first
addFileToDownloads file_id:int32 chat_id:int53 message_id:int53 priority:int32 = File;

//@description Changes the pause state of a file in the file download list
//@file_id Identifier of the downloaded file
//@is_paused Pass true if the download is paused
toggleDownloadIsPaused file_id:int32 is_paused:Bool = Ok;

//@description Changes the pause state of all files in the file download list @are_paused Pass true to pause all downloads; pass false to unpause them
toggleAllDownloadsArePaused are_paused:Bool = Ok;

//@description Removes a file from the file download list @file_id Identifier of the downloaded file @delete_from_cache Pass true to delete the file from the TDLib file cache
removeFileFromDownloads file_id:int32 delete_from_cache:Bool = Ok;

//@description Removes all files from the file download list
//@only_active Pass true to remove only active downloads, including paused
//@only_completed Pass true to remove only completed downloads
//@delete_from_cache Pass true to delete the file from the TDLib file cache
removeAllFilesFromDownloads only_active:Bool only_completed:Bool delete_from_cache:Bool = Ok;

//@description Searches for files in the file download list or recently downloaded files from the list
//@query Query to search for; may be empty to return all downloaded files
//@only_active Pass true to search only for active downloads, including paused
//@only_completed Pass true to search only for completed downloads
//@offset Offset of the first entry to return as received from the previous request; use an empty string to get the first chunk of results
//@limit The maximum number of files to be returned
searchFileDownloads query:string only_active:Bool only_completed:Bool offset:string limit:int32 = FoundFileDownloads;


//@description Informs TDLib that application or reCAPTCHA verification has been completed. Can be called before authorization
//@verification_id Unique identifier for the verification process as received from updateApplicationVerificationRequired or updateApplicationRecaptchaVerificationRequired
//@token Play Integrity API token for the Android application, or secret from a push notification for the iOS application for application verification, or reCAPTCHA token for reCAPTCHA verifications;
//-pass an empty string to abort verification and receive the error "VERIFICATION_FAILED" for the request
setApplicationVerificationToken verification_id:int53 token:string = Ok;


//@description Returns information about a file with messages exported from another application @message_file_head Beginning of the message file; up to the first 100 lines
getMessageFileType message_file_head:string = MessageFileType;

//@description Returns a confirmation text to be shown to the user before starting message import
//@chat_id Identifier of a chat to which the messages will be imported.
//-It must be an identifier of a private chat with a mutual contact or an identifier of a supergroup chat with can_change_info member right
getMessageImportConfirmationText chat_id:int53 = Text;

//@description Imports messages exported from another application
//@chat_id Identifier of a chat to which the messages will be imported.
//-It must be an identifier of a private chat with a mutual contact or an identifier of a supergroup chat with can_change_info member right
//@message_file File with messages to import. Only inputFileLocal and inputFileGenerated are supported. The file must not be previously uploaded
//@attached_files Files used in the imported messages. Only inputFileLocal and inputFileGenerated are supported. The files must not be previously uploaded
importMessages chat_id:int53 message_file:InputFile attached_files:vector<InputFile> = Ok;


//@description Replaces the current primary invite link for a chat with a new primary invite link. Available in basic groups, supergroups, and channels.
//-Requires administrator privileges and can_invite_users right
//@chat_id Chat identifier
replacePrimaryChatInviteLink chat_id:int53 = ChatInviteLink;

//@description Creates a new invite link for a chat. Available in basic groups, supergroups, and channels. Requires administrator privileges and can_invite_users right in the chat
//@chat_id Chat identifier
//@name Invite link name; 0-32 characters
//@expiration_date Point in time (Unix timestamp) when the link will expire; pass 0 if never
//@member_limit The maximum number of chat members who can join the chat via the link simultaneously; 0-99999; pass 0 if not limited
//@creates_join_request Pass true if users joining the chat via the link need to be approved by chat administrators. In this case, member_limit must be 0
createChatInviteLink chat_id:int53 name:string expiration_date:int32 member_limit:int32 creates_join_request:Bool = ChatInviteLink;

//@description Creates a new subscription invite link for a channel chat. Requires can_invite_users right in the chat
//@chat_id Chat identifier
//@name Invite link name; 0-32 characters
//@subscription_pricing Information about the subscription plan that will be applied to the users joining the chat via the link.
//-The subscription period must be 2592000 in the production environment, and 60 or 300 if the Telegram test environment is used
createChatSubscriptionInviteLink chat_id:int53 name:string subscription_pricing:starSubscriptionPricing = ChatInviteLink;

//@description Edits a non-primary invite link for a chat. Available in basic groups, supergroups, and channels.
//-If the link creates a subscription, then expiration_date, member_limit, and creates_join_request must not be used.
//-Requires administrator privileges and can_invite_users right in the chat for own links and owner privileges for other links
//@chat_id Chat identifier
//@invite_link Invite link to be edited
//@name Invite link name; 0-32 characters
//@expiration_date Point in time (Unix timestamp) when the link will expire; pass 0 if never
//@member_limit The maximum number of chat members who can join the chat via the link simultaneously; 0-99999; pass 0 if not limited
//@creates_join_request Pass true if users joining the chat via the link need to be approved by chat administrators. In this case, member_limit must be 0
editChatInviteLink chat_id:int53 invite_link:string name:string expiration_date:int32 member_limit:int32 creates_join_request:Bool = ChatInviteLink;

//@description Edits a subscription invite link for a channel chat. Requires can_invite_users right in the chat for own links and owner privileges for other links
//@chat_id Chat identifier
//@invite_link Invite link to be edited
//@name Invite link name; 0-32 characters
editChatSubscriptionInviteLink chat_id:int53 invite_link:string name:string = ChatInviteLink;

//@description Returns information about an invite link. Requires administrator privileges and can_invite_users right in the chat to get own links and owner privileges to get other links
//@chat_id Chat identifier
//@invite_link Invite link to get
getChatInviteLink chat_id:int53 invite_link:string = ChatInviteLink;

//@description Returns the list of chat administrators with the number of their invite links. Requires owner privileges in the chat @chat_id Chat identifier
getChatInviteLinkCounts chat_id:int53 = ChatInviteLinkCounts;

//@description Returns invite links for a chat created by the specified administrator.
//-Requires administrator privileges and can_invite_users right in the chat to get own links and owner privileges to get other links
//@chat_id Chat identifier
//@creator_user_id User identifier of a chat administrator. Must be an identifier of the current user for non-owners
//@is_revoked Pass true if revoked links need to be returned instead of active or expired
//@offset_date Creation date of an invite link starting after which to return invite links; use 0 to get results from the beginning
//@offset_invite_link Invite link starting after which to return invite links; use an empty string to get results from the beginning
//@limit The maximum number of invite links to return; up to 100
getChatInviteLinks chat_id:int53 creator_user_id:int53 is_revoked:Bool offset_date:int32 offset_invite_link:string limit:int32 = ChatInviteLinks;

//@description Returns chat members who joined a chat via an invite link. Requires administrator privileges and can_invite_users right in the chat for own links and owner privileges for other links
//@chat_id Chat identifier
//@invite_link Invite link for which to return chat members
//@only_with_expired_subscription Pass true if the link is a subscription link and only members with an expired subscription must be returned
//@offset_member A chat member from which to return next chat members; pass null to get results from the beginning
//@limit The maximum number of chat members to return; up to 100
getChatInviteLinkMembers chat_id:int53 invite_link:string only_with_expired_subscription:Bool offset_member:chatInviteLinkMember limit:int32 = ChatInviteLinkMembers;

//@description Revokes an invite link for a chat. Available in basic groups, supergroups, and channels.
//-Requires administrator privileges and can_invite_users right in the chat for own links and owner privileges for other links.
//-If a primary link is revoked, then, in addition to the revoked link, the new primary link is returned
//@chat_id Chat identifier
//@invite_link Invite link to be revoked
revokeChatInviteLink chat_id:int53 invite_link:string = ChatInviteLinks;

//@description Deletes a revoked chat invite link. Requires administrator privileges and can_invite_users right in the chat for own links and owner privileges for other links
//@chat_id Chat identifier
//@invite_link Invite link to delete
deleteRevokedChatInviteLink chat_id:int53 invite_link:string = Ok;

//@description Deletes all revoked chat invite links created by a given chat administrator.
//-Requires administrator privileges and can_invite_users right in the chat for own links and owner privileges for other links
//@chat_id Chat identifier
//@creator_user_id User identifier of a chat administrator whose links will be deleted. Must be an identifier of the current user for non-owners
deleteAllRevokedChatInviteLinks chat_id:int53 creator_user_id:int53 = Ok;

//@description Checks the validity of an invite link for a chat and returns information about the corresponding chat @invite_link Invite link to be checked
checkChatInviteLink invite_link:string = ChatInviteLinkInfo;

//@description Uses an invite link to add the current user to the chat if possible @invite_link Invite link to use
joinChatByInviteLink invite_link:string = ChatJoinResult;

//@description Returns pending join requests in a chat
//@chat_id Chat identifier
//@invite_link Invite link for which to return join requests. If empty, all join requests will be returned.
//-Requires administrator privileges and can_invite_users right in the chat for own links and owner privileges for other links
//@query A query to search for in the first names, last names, and usernames of the users to return
//@offset_request A chat join request from which to return next requests; pass null to get results from the beginning
//@limit The maximum number of requests to join the chat to return
getChatJoinRequests chat_id:int53 invite_link:string query:string offset_request:chatJoinRequest limit:int32 = ChatJoinRequests;

//@description Handles a pending join request in a chat
//@chat_id Chat identifier
//@user_id Identifier of the user who sent the request
//@approve Pass true to approve the request; pass false to decline it
processChatJoinRequest chat_id:int53 user_id:int53 approve:Bool = Ok;

//@description Handles all pending join requests for a given link in a chat
//@chat_id Chat identifier
//@invite_link Invite link for which to process join requests. If empty, all join requests will be processed.
//-Requires administrator privileges and can_invite_users right in the chat for own links and owner privileges for other links
//@approve Pass true to approve all requests; pass false to decline them
processChatJoinRequests chat_id:int53 invite_link:string approve:Bool = Ok;


//@description Approves a suggested post in a channel direct messages chat
//@chat_id Chat identifier of the channel direct messages chat
//@message_id Identifier of the message with the suggested post. Use messageProperties.can_be_approved to check whether the suggested post can be approved
//@send_date Point in time (Unix timestamp) when the post is expected to be published; pass 0 if the date has already been chosen. If specified,
//-then the date must be in the future, but at most getOption("suggested_post_send_delay_max") seconds in the future
approveSuggestedPost chat_id:int53 message_id:int53 send_date:int32 = Ok;

//@description Declines a suggested post in a channel direct messages chat
//@chat_id Chat identifier of the channel direct messages chat
//@message_id Identifier of the message with the suggested post. Use messageProperties.can_be_declined to check whether the suggested post can be declined
//@comment Comment for the creator of the suggested post; 0-128 characters
declineSuggestedPost chat_id:int53 message_id:int53 comment:string = Ok;

//@description Sends a suggested post based on a previously sent message in a channel direct messages chat. Can also be used to suggest a price or time change for an existing suggested post.
//-Returns the sent message
//@chat_id Identifier of the channel direct messages chat
//@message_id Identifier of the message in the chat that will be sent as a suggested post. Use messageProperties.can_add_offer to check whether an offer can be added
//-or messageProperties.can_edit_suggested_post_info to check whether the price or sending time of the post can be changed
//@options Options to be used to send the message. New information about the suggested post must always be specified
addOffer chat_id:int53 message_id:int53 options:messageSendOptions = Message;


//@description Creates a new call
//@user_id Identifier of the user to be called
//@protocol The call protocols supported by the application
//@is_video Pass true to create a video call
createCall user_id:int53 protocol:callProtocol is_video:Bool = CallId;

//@description Accepts an incoming call @call_id Call identifier @protocol The call protocols supported by the application
acceptCall call_id:int32 protocol:callProtocol = Ok;

//@description Sends call signaling data @call_id Call identifier @data The data
sendCallSignalingData call_id:int32 data:bytes = Ok;

//@description Discards a call
//@call_id Call identifier
//@is_disconnected Pass true if the user was disconnected
//@invite_link If the call was upgraded to a group call, pass the invite link to the group call
//@duration The call duration, in seconds
//@is_video Pass true if the call was a video call
//@connection_id Identifier of the connection used during the call
discardCall call_id:int32 is_disconnected:Bool invite_link:string duration:int32 is_video:Bool connection_id:int64 = Ok;

//@description Sends a call rating
//@call_id Call identifier
//@rating Call rating; 1-5
//@comment An optional user comment if the rating is less than 5
//@problems List of the exact types of problems with the call, specified by the user
sendCallRating call_id:InputCall rating:int32 comment:string problems:vector<CallProblem> = Ok;

//@description Sends debug information for a call to Telegram servers @call_id Call identifier @debug_information Debug information in application-specific format
sendCallDebugInformation call_id:InputCall debug_information:string = Ok;

//@description Sends a log file for a call to Telegram servers @call_id Call identifier @log_file Call log file. Only inputFileLocal and inputFileGenerated are supported
sendCallLog call_id:InputCall log_file:InputFile = Ok;

//@description Returns a model for recovery of lost packets in calls @version Version of the model supported by the application; currently, 1 can be passed
getCallPacketRecoveryModel version:int32 = CallPacketRecoveryModel;


//@description Returns the list of participant identifiers on whose behalf a video chat in the chat can be joined @chat_id Chat identifier
getVideoChatAvailableParticipants chat_id:int53 = MessageSenders;

//@description Changes the default participant identifier on whose behalf a video chat in the chat will be joined
//@chat_id Chat identifier
//@default_participant_id Default group call participant identifier to join the video chats in the chat
setVideoChatDefaultParticipant chat_id:int53 default_participant_id:MessageSender = Ok;

//@description Creates a video chat (a group call bound to a chat); for basic groups, supergroups, and channels only; requires can_manage_video_chats administrator right
//@chat_id Identifier of a chat in which the video chat will be created
//@title Group call title; if empty, the chat title will be used
//@start_date Point in time (Unix timestamp) when the group call is expected to be started by an administrator; 0 to start the video chat immediately.
//-The date must be at least 10 seconds and at most 8 days in the future
//@is_rtmp_stream Pass true to create an RTMP stream instead of an ordinary video chat
createVideoChat chat_id:int53 title:string start_date:int32 is_rtmp_stream:Bool = GroupCallId;

//@description Creates a new group call that isn't bound to a chat @join_parameters Parameters to join the call; pass null to only create a call link without joining the call
createGroupCall join_parameters:groupCallJoinParameters = GroupCallInfo;

//@description Returns the RTMP URL for streaming to the video chat of a chat; requires can_manage_video_chats administrator right @chat_id Chat identifier
getVideoChatRtmpUrl chat_id:int53 = RtmpUrl;

//@description Replaces the current RTMP URL for streaming to the video chat of a chat; requires owner privileges in the chat @chat_id Chat identifier
replaceVideoChatRtmpUrl chat_id:int53 = RtmpUrl;

//@description Returns the RTMP URL for streaming to a live story; requires can_post_stories administrator right for channel chats @chat_id Chat identifier
getLiveStoryRtmpUrl chat_id:int53 = RtmpUrl;

//@description Replaces the current RTMP URL for streaming to a live story; requires owner privileges for channel chats @chat_id Chat identifier
replaceLiveStoryRtmpUrl chat_id:int53 = RtmpUrl;

//@description Returns information about a group call @group_call_id Group call identifier
getGroupCall group_call_id:int32 = GroupCall;

//@description Starts a scheduled video chat @group_call_id Group call identifier of the video chat
startScheduledVideoChat group_call_id:int32 = Ok;

//@description Toggles whether the current user will receive a notification when the video chat starts; for scheduled video chats only
//@group_call_id Group call identifier
//@enabled_start_notification New value of the enabled_start_notification setting
toggleVideoChatEnabledStartNotification group_call_id:int32 enabled_start_notification:Bool = Ok;

//@description Joins a regular group call that is not bound to a chat @input_group_call The group call to join @join_parameters Parameters to join the call
joinGroupCall input_group_call:InputGroupCall join_parameters:groupCallJoinParameters = GroupCallInfo;

//@description Joins an active video chat. Returns the join response payload for tgcalls
//@group_call_id Group call identifier
//@participant_id Identifier of a group call participant that will be used to join the call; pass null to join as self
//@join_parameters Parameters to join the call
//@invite_hash Invite hash as received from internalLinkTypeVideoChat
joinVideoChat group_call_id:int32 participant_id:MessageSender join_parameters:groupCallJoinParameters invite_hash:string = Text;

//@description Joins a group call of an active live story. Returns the join response payload for tgcalls
//@group_call_id Group call identifier
//@join_parameters Parameters to join the call
joinLiveStory group_call_id:int32 join_parameters:groupCallJoinParameters = Text;

//@description Starts screen sharing in a joined group call; not supported in live stories. Returns the join response payload for tgcalls
//@group_call_id Group call identifier
//@audio_source_id Screen sharing audio channel synchronization source identifier; received from tgcalls
//@payload Group call join payload; received from tgcalls
startGroupCallScreenSharing group_call_id:int32 audio_source_id:int32 payload:string = Text;

//@description Pauses or unpauses screen sharing in a joined group call; not supported in live stories
//@group_call_id Group call identifier
//@is_paused Pass true to pause screen sharing; pass false to unpause it
toggleGroupCallScreenSharingIsPaused group_call_id:int32 is_paused:Bool = Ok;

//@description Ends screen sharing in a joined group call; not supported in live stories @group_call_id Group call identifier
endGroupCallScreenSharing group_call_id:int32 = Ok;

//@description Sets the title of a video chat; requires groupCall.can_be_managed right @group_call_id Group call identifier @title New group call title; 1-64 characters
setVideoChatTitle group_call_id:int32 title:string = Ok;

//@description Toggles whether new participants of a video chat can be unmuted only by administrators of the video chat. Requires groupCall.can_toggle_mute_new_participants right
//@group_call_id Group call identifier
//@mute_new_participants New value of the mute_new_participants setting
toggleVideoChatMuteNewParticipants group_call_id:int32 mute_new_participants:Bool = Ok;

//@description Toggles whether participants of a group call can send messages there. Requires groupCall.can_toggle_are_messages_allowed right
//@group_call_id Group call identifier
//@are_messages_allowed New value of the are_messages_allowed setting
toggleGroupCallAreMessagesAllowed group_call_id:int32 are_messages_allowed:Bool = Ok;

//@description Returns information about the user or the chat that streams to a live story; for live stories that aren't an RTMP stream only @group_call_id Group call identifier
getLiveStoryStreamer group_call_id:int32 = GroupCallParticipant;

//@description Returns the list of message sender identifiers on whose behalf messages can be sent to a live story @group_call_id Group call identifier
getLiveStoryAvailableMessageSenders group_call_id:int32 = ChatMessageSenders;

//@description Selects a message sender to send messages in a live story call
//@group_call_id Group call identifier
//@message_sender_id New message sender for the group call
setLiveStoryMessageSender group_call_id:int32 message_sender_id:MessageSender = Ok;

//@description Sends a message to other participants of a group call. Requires groupCall.can_send_messages right
//@group_call_id Group call identifier
//@text Text of the message to send; 1-getOption("group_call_message_text_length_max") characters for non-live-stories; see updateGroupCallMessageLevels for live story restrictions,
//-which depend on paid_message_star_count. Can't contain line feeds for live stories.
//-Can contain only Bold, Italic, Underline, Strikethrough, Spoiler, CustomEmoji, and DateTime entities for live stories
//@paid_message_star_count The number of Telegram Stars the user agreed to pay to send the message; for live stories only; 0-getOption("paid_group_call_message_star_count_max").
//-Must be 0 for messages sent to live stories posted by the current user
sendGroupCallMessage group_call_id:int32 text:formattedText paid_message_star_count:int53 = Ok;

//@description Adds a pending paid reaction in a live story group call. Can't be used in live stories posted by the current user.
//-Call commitPendingLiveStoryReactions or removePendingLiveStoryReactions to actually send all pending reactions when the undo timer is over or abort the sending
//@group_call_id Group call identifier
//@star_count Number of Telegram Stars to be used for the reaction. The total number of pending paid reactions must not exceed getOption("paid_group_call_message_star_count_max")
addPendingLiveStoryReaction group_call_id:int32 star_count:int53 = Ok;

//@description Applies all pending paid reactions in a live story group call @group_call_id Group call identifier
commitPendingLiveStoryReactions group_call_id:int32 = Ok;

//@description Removes all pending paid reactions in a live story group call @group_call_id Group call identifier
removePendingLiveStoryReactions group_call_id:int32 = Ok;

//@description Deletes messages in a group call; for live story calls only. Requires groupCallMessage.can_be_deleted right
//@group_call_id Group call identifier
//@message_ids Identifiers of the messages to be deleted
//@report_spam Pass true to report the messages as spam
deleteGroupCallMessages group_call_id:int32 message_ids:vector<int32> report_spam:Bool = Ok;

//@description Deletes all messages sent by the specified message sender in a group call; for live story calls only. Requires groupCall.can_delete_messages right
//@group_call_id Group call identifier
//@sender_id Identifier of the sender of messages to delete
//@report_spam Pass true to report the messages as spam
deleteGroupCallMessagesBySender group_call_id:int32 sender_id:MessageSender report_spam:Bool = Ok;

//@description Returns the list of top live story donors @group_call_id Group call identifier of the live story
getLiveStoryTopDonors group_call_id:int32 = LiveStoryDonors;

//@description Invites a user to an active group call; for group calls not bound to a chat only. Sends a service message of the type messageGroupCall.
//-The group call can have at most getOption("group_call_participant_count_max") participants
//@group_call_id Group call identifier
//@user_id User identifier
//@is_video Pass true if the group call is a video call
inviteGroupCallParticipant group_call_id:int32 user_id:int53 is_video:Bool = InviteGroupCallParticipantResult;

//@description Declines an invitation to an active group call via messageGroupCall. Can be called both by the sender and the receiver of the invitation
//@chat_id Identifier of the chat with the message
//@message_id Identifier of the message of the type messageGroupCall
declineGroupCallInvitation chat_id:int53 message_id:int53 = Ok;

//@description Bans users from a group call not bound to a chat; requires groupCall.is_owned. Only the owner of the group call can invite the banned users back
//@group_call_id Group call identifier
//@user_ids Identifiers of group call participants to ban; identifiers of unknown users from the update updateGroupCallParticipants can also be passed to the method
banGroupCallParticipants group_call_id:int32 user_ids:vector<int64> = Ok;

//@description Invites users to an active video chat. Sends a service message of the type messageInviteVideoChatParticipants to the chat bound to the group call
//@group_call_id Group call identifier
//@user_ids User identifiers. At most 10 users can be invited simultaneously
inviteVideoChatParticipants group_call_id:int32 user_ids:vector<int53> = Ok;

//@description Returns an invite link to a video chat in a public chat
//@group_call_id Group call identifier
//@can_self_unmute Pass true if the invite link needs to contain an invite hash, passing which to joinVideoChat would allow the invited user to unmute themselves.
//-Requires groupCall.can_be_managed right
getVideoChatInviteLink group_call_id:int32 can_self_unmute:Bool = HttpUrl;

//@description Revokes an invite link for a group call. Requires groupCall.can_be_managed right for video chats or groupCall.is_owned otherwise @group_call_id Group call identifier
revokeGroupCallInviteLink group_call_id:int32 = Ok;

//@description Starts recording of an active group call; for video chats only. Requires groupCall.can_be_managed right
//@group_call_id Group call identifier
//@title Group call recording title; 0-64 characters
//@record_video Pass true to record a video file instead of an audio file
//@use_portrait_orientation Pass true to use portrait orientation for video instead of the landscape one
startGroupCallRecording group_call_id:int32 title:string record_video:Bool use_portrait_orientation:Bool = Ok;

//@description Ends recording of an active group call; for video chats only. Requires groupCall.can_be_managed right @group_call_id Group call identifier
endGroupCallRecording group_call_id:int32 = Ok;

//@description Toggles whether the current user's video is paused @group_call_id Group call identifier @is_my_video_paused Pass true if the current user's video is paused
toggleGroupCallIsMyVideoPaused group_call_id:int32 is_my_video_paused:Bool = Ok;

//@description Toggles whether the current user's video is enabled @group_call_id Group call identifier @is_my_video_enabled Pass true if the current user's video is enabled
toggleGroupCallIsMyVideoEnabled group_call_id:int32 is_my_video_enabled:Bool = Ok;

//@description Changes the minimum number of Telegram Stars that must be paid by a general participant for each sent message to a live story call. Requires groupCall.can_be_managed right
//@group_call_id Group call identifier; must be an identifier of a live story call
//@paid_message_star_count The new minimum number of Telegram Stars; 0-getOption("paid_group_call_message_star_count_max")
setGroupCallPaidMessageStarCount group_call_id:int32 paid_message_star_count:int53 = Ok;

//@description Informs TDLib that the speaking state of a participant of an active group call has changed. Returns the identifier of the participant if it is found
//@group_call_id Group call identifier
//@audio_source Group call participant's synchronization audio source identifier, or 0 for the current user
//@is_speaking Pass true if the user is speaking
setGroupCallParticipantIsSpeaking group_call_id:int32 audio_source:int32 is_speaking:Bool = MessageSender;

//@description Toggles whether a participant of an active group call is muted, unmuted, or allowed to unmute themselves; not supported for live stories
//@group_call_id Group call identifier
//@participant_id Participant identifier
//@is_muted Pass true to mute the user; pass false to unmute them
toggleGroupCallParticipantIsMuted group_call_id:int32 participant_id:MessageSender is_muted:Bool = Ok;

//@description Changes the volume level of a participant of an active group call; not supported for live stories. If the current user can manage the group call or is the owner of the group call,
//-then the participant's volume level will be changed for all users with the default volume level
//@group_call_id Group call identifier
//@participant_id Participant identifier
//@volume_level New participant's volume level; 1-20000 in hundredths of a percent
setGroupCallParticipantVolumeLevel group_call_id:int32 participant_id:MessageSender volume_level:int32 = Ok;

//@description Toggles whether a group call participant's hand is raised; for video chats only
//@group_call_id Group call identifier
//@participant_id Participant identifier
//@is_hand_raised Pass true if the user's hand needs to be raised. Only the user's own hand can be raised. Requires groupCall.can_be_managed right to lower other users' hands
toggleGroupCallParticipantIsHandRaised group_call_id:int32 participant_id:MessageSender is_hand_raised:Bool = Ok;

//@description Returns information about participants of a non-joined group call that is not bound to a chat
//@input_group_call The group call whose participants will be returned
//@limit The maximum number of participants to return; must be positive
getGroupCallParticipants input_group_call:InputGroupCall limit:int32 = GroupCallParticipants;

//@description Loads more participants of a group call; not supported in live stories. The loaded participants will be received through updates.
//-Use the field groupCall.loaded_all_participants to check whether all participants have already been loaded
//@group_call_id Group call identifier. The group call must be previously received through getGroupCall and must be joined or being joined
//@limit The maximum number of participants to load; up to 100
loadGroupCallParticipants group_call_id:int32 limit:int32 = Ok;

//@description Leaves a group call @group_call_id Group call identifier
leaveGroupCall group_call_id:int32 = Ok;

//@description Ends a group call. Requires groupCall.can_be_managed right for video chats and live stories or groupCall.is_owned otherwise @group_call_id Group call identifier
endGroupCall group_call_id:int32 = Ok;

//@description Returns information about available streams in a video chat or a live story @group_call_id Group call identifier
getGroupCallStreams group_call_id:int32 = GroupCallStreams;

//@description Returns a file with a segment of a video chat or live story in a modified OGG format for audio or MPEG-4 format for video
//@group_call_id Group call identifier
//@time_offset Point in time when the stream segment begins; Unix timestamp in milliseconds
//@scale Segment duration scale; 0-1. Segment's duration is 1000/(2**scale) milliseconds
//@channel_id Identifier of an audio/video channel to get as received from tgcalls
//@video_quality Video quality as received from tgcalls; pass null to get the worst available quality
getGroupCallStreamSegment group_call_id:int32 time_offset:int53 scale:int32 channel_id:int32 video_quality:GroupCallVideoQuality = Data;

//@description Encrypts group call data before sending it over the network using tgcalls
//@group_call_id Group call identifier. The call must not be a video chat
//@data_channel Data channel for which data is encrypted
//@data Data to encrypt
//@unencrypted_prefix_size Size of the data prefix that must be kept unencrypted
encryptGroupCallData group_call_id:int32 data_channel:GroupCallDataChannel data:bytes unencrypted_prefix_size:int32 = Data;

//@description Decrypts group call data received by tgcalls
//@group_call_id Group call identifier. The call must not be a video chat
//@participant_id Identifier of the group call participant who sent the data
//@data_channel Data channel for which data was encrypted; pass null if unknown
//@data Data to decrypt
decryptGroupCallData group_call_id:int32 participant_id:MessageSender data_channel:GroupCallDataChannel data:bytes = Data;


//@description Changes the block list of a message sender. Currently, only users and supergroup chats can be blocked
//@sender_id Identifier of a message sender to block/unblock
//@block_list New block list for the message sender; pass null to unblock the message sender
setMessageSenderBlockList sender_id:MessageSender block_list:BlockList = Ok;

//@description Blocks the original sender of a message in the Replies chat
//@message_id The identifier of an incoming message in the Replies chat
//@delete_message Pass true to delete the message
//@delete_all_messages Pass true to delete all messages from the same sender
//@report_spam Pass true to report the sender to the Telegram moderators
blockMessageSenderFromReplies message_id:int53 delete_message:Bool delete_all_messages:Bool report_spam:Bool = Ok;

//@description Returns users and chats that were blocked by the current user
//@block_list Block list from which to return users
//@offset Number of users and chats to skip in the result; must be non-negative
//@limit The maximum number of users and chats to return; up to 100
getBlockedMessageSenders block_list:BlockList offset:int32 limit:int32 = MessageSenders;


//@description Adds a user to the contact list or edits an existing contact by their user identifier
//@user_id Identifier of the user
//@contact The contact to add or edit; phone number may be empty and needs to be specified only if known
//@share_phone_number Pass true to share the current user's phone number with the new contact. A corresponding rule to userPrivacySettingShowPhoneNumber will be added if needed.
//-Use the field userFullInfo.need_phone_number_privacy_exception to check whether the current user needs to be asked to share their phone number
addContact user_id:int53 contact:importedContact share_phone_number:Bool = Ok;

//@description Adds new contacts or edits existing contacts by their phone numbers; contacts' user identifiers are ignored
//@contacts The list of contacts to import or edit
importContacts contacts:vector<importedContact> = ImportedContacts;

//@description Returns all contacts of the user
getContacts = Users;

//@description Searches for the specified query in the first names, last names, and usernames of the known user contacts
//@query Query to search for; may be empty to return all contacts
//@limit The maximum number of users to be returned
searchContacts query:string limit:int32 = Users;

//@description Removes users from the contact list @user_ids Identifiers of users to be deleted
removeContacts user_ids:vector<int53> = Ok;

//@description Returns the total number of imported contacts
getImportedContactCount = Count;

//@description Changes imported contacts using the list of contacts saved on the device. Imports newly added contacts and, if at least the file database is enabled, deletes recently deleted contacts.
//-The query result depends on the result of the previous query, so only one query is possible at the same time
//@contacts The new list of contacts to import
changeImportedContacts contacts:vector<importedContact> = ImportedContacts;

//@description Clears all imported contacts; the contact list remains unchanged
clearImportedContacts = Ok;

//@description Changes the list of close friends of the current user @user_ids User identifiers of close friends; the users must be contacts of the current user
setCloseFriends user_ids:vector<int53> = Ok;

//@description Returns all close friends of the current user
getCloseFriends = Users;

//@description Changes a personal profile photo of a contact user
//@user_id User identifier
//@photo Profile photo to set; pass null to delete the photo; inputChatPhotoPrevious isn't supported in this function
setUserPersonalProfilePhoto user_id:int53 photo:InputChatPhoto = Ok;

//@description Changes a note of a contact user
//@user_id User identifier
//@note Note to set for the user; 0-getOption("user_note_text_length_max") characters. Only Bold, Italic, Underline, Strikethrough, Spoiler, CustomEmoji, and DateTime entities are allowed
setUserNote user_id:int53 note:formattedText = Ok;

//@description Suggests a profile photo to another regular user with common messages and allowing non-paid messages
//@user_id User identifier
//@photo Profile photo to suggest; inputChatPhotoPrevious isn't supported in this function
suggestUserProfilePhoto user_id:int53 photo:InputChatPhoto = Ok;

//@description Suggests a birthdate to another regular user with common messages and allowing non-paid messages
//@user_id User identifier
//@birthdate Birthdate to suggest
suggestUserBirthdate user_id:int53 birthdate:birthdate = Ok;

//@description Toggles whether the bot can manage the emoji status of the current user
//@bot_user_id User identifier of the bot
//@can_manage_emoji_status Pass true if the bot is allowed to change the emoji status of the user; pass false otherwise
toggleBotCanManageEmojiStatus bot_user_id:int53 can_manage_emoji_status:Bool = Ok;

//@description Changes the emoji status of a user; for bots only @user_id Identifier of the user @emoji_status New emoji status; pass null to switch to the default badge
setUserEmojiStatus user_id:int53 emoji_status:emojiStatus = Ok;

//@description Returns messages in the personal chat of a given user; for bots only
//@user_id User identifier
//@limit The maximum number of messages to be returned; 1-20
getPersonalChatHistory user_id:int53 limit:int32 = Messages;


//@description Searches for a user by their phone number. Returns a 404 error if the user can't be found
//@phone_number Phone number to search for
//@only_local Pass true to get only locally available information without sending network requests
searchUserByPhoneNumber phone_number:string only_local:Bool = User;

//@description Shares the phone number of the current user with a mutual contact. Supposed to be called when the user clicks on chatActionBarSharePhoneNumber
//@user_id Identifier of the user with whom to share the phone number. The user must be a mutual contact
sharePhoneNumber user_id:int53 = Ok;


//@description Returns the profile photos of a user. Personal and public photos aren't returned
//@user_id User identifier
//@offset The number of photos to skip; must be non-negative
//@limit The maximum number of photos to be returned; up to 100
getUserProfilePhotos user_id:int53 offset:int32 limit:int32 = ChatPhotos;


//@description Returns the list of profile audio files of a user
//@user_id User identifier
//@offset The number of audio files to skip; must be non-negative
//@limit The maximum number of audio files to be returned; up to 100
getUserProfileAudios user_id:int53 offset:int32 limit:int32 = Audios;

//@description Checks whether a file is in the profile audio files of the current user. Returns a 404 error if it isn't @file_id Identifier of the audio file to check
isProfileAudio file_id:int32 = Ok;

//@description Adds an audio file to the beginning of the profile audio files of the current user @audio The audio to add
addProfileAudio audio:inputAudio = Ok;

//@description Changes the position of an audio file in the profile audio files of the current user
//@file_id Identifier of the file from profile audio files whose position will be changed
//@after_file_id Identifier of the file from profile audio files after which the file will be positioned; pass 0 to move the file to the beginning of the list
setProfileAudioPosition file_id:int32 after_file_id:int32 = Ok;

//@description Removes an audio file from the profile audio files of the current user @file_id Identifier of the audio file to be removed
removeProfileAudio file_id:int32 = Ok;


//@description Returns the outline of a sticker. This is an offline method. Returns a 404 error if the outline isn't known
//@sticker_file_id File identifier of the sticker
//@for_animated_emoji Pass true to get the outline scaled for animated emoji
//@for_clicked_animated_emoji_message Pass true to get the outline scaled for a clicked animated emoji message
getStickerOutline sticker_file_id:int32 for_animated_emoji:Bool for_clicked_animated_emoji_message:Bool = Outline;

//@description Returns the outline of a sticker as an SVG path. This is an offline method. Returns an empty string if the outline isn't known
//@sticker_file_id File identifier of the sticker
//@for_animated_emoji Pass true to get the outline scaled for animated emoji
//@for_clicked_animated_emoji_message Pass true to get the outline scaled for a clicked animated emoji message
getStickerOutlineSvgPath sticker_file_id:int32 for_animated_emoji:Bool for_clicked_animated_emoji_message:Bool = Text;

//@description Returns stickers from the installed sticker sets that correspond to any of the given emoji or can be found by sticker-specific keywords.
//-If the query is non-empty, then favorite, recently used, or trending stickers may also be returned
//@sticker_type Type of the stickers to return
//@query Search query; a space-separated list of emojis or a keyword prefix. If empty, returns all known installed stickers
//@limit The maximum number of stickers to be returned
//@chat_id Chat identifier for which to return stickers. Available custom emoji stickers may be different for different chats
getStickers sticker_type:StickerType query:string limit:int32 chat_id:int53 = Stickers;

//@description Returns unique emoji that correspond to stickers to be found by getStickers(sticker_type, query, 1000000, chat_id)
//@sticker_type Type of the stickers to search for
//@query Search query
//@chat_id Chat identifier for which to find stickers
//@return_only_main_emoji Pass true if only the main emoji for each found sticker must be included in the result
getAllStickerEmojis sticker_type:StickerType query:string chat_id:int53 return_only_main_emoji:Bool = Emojis;

//@description Searches for stickers from public sticker sets that correspond to any of the given emoji
//@sticker_type Type of the stickers to return
//@emojis Space-separated list of emojis to search for
//@query Query to search for; may be empty to search for emoji only
//@input_language_codes List of possible IETF language tags of the user's input language; may be empty if unknown
//@offset The offset from which to return the stickers; must be non-negative
//@limit The maximum number of stickers to be returned; 0-100
searchStickers sticker_type:StickerType emojis:string query:string input_language_codes:vector<string> offset:int32 limit:int32 = Stickers;

//@description Returns greeting stickers from regular sticker sets that can be used for the start page of other users
getGreetingStickers = Stickers;

//@description Returns premium stickers from regular sticker sets @limit The maximum number of stickers to be returned; 0-100
getPremiumStickers limit:int32 = Stickers;

//@description Returns a list of installed sticker sets @sticker_type Type of the sticker sets to return
getInstalledStickerSets sticker_type:StickerType = StickerSets;

//@description Returns a list of archived sticker sets
//@sticker_type Type of the sticker sets to return
//@offset_sticker_set_id Identifier of the sticker set from which to return the result; use 0 to get results from the beginning
//@limit The maximum number of sticker sets to return; up to 100
getArchivedStickerSets sticker_type:StickerType offset_sticker_set_id:int64 limit:int32 = StickerSets;

//@description Returns a list of trending sticker sets. For optimal performance, the number of returned sticker sets is chosen by TDLib
//@sticker_type Type of the sticker sets to return
//@offset The offset from which to return the sticker sets; must be non-negative
//@limit The maximum number of sticker sets to be returned; up to 100.
//-For optimal performance, the number of returned sticker sets is chosen by TDLib and can be smaller than the specified limit, even if the end of the list has not been reached
getTrendingStickerSets sticker_type:StickerType offset:int32 limit:int32 = TrendingStickerSets;

//@description Returns a list of sticker sets attached to a file, including regular, mask, and emoji sticker sets. Currently, only animations, photos, and videos can have attached sticker sets
//@file_id File identifier
getAttachedStickerSets file_id:int32 = StickerSets;

//@description Returns information about a sticker set by its identifier @set_id Identifier of the sticker set
getStickerSet set_id:int64 = StickerSet;

//@description Returns the name of a sticker set by its identifier @set_id Identifier of the sticker set
getStickerSetName set_id:int64 = Text;

//@description Searches for a sticker set by its name @name Name of the sticker set @ignore_cache Pass true to ignore the local cache of sticker sets and always send a network request
searchStickerSet name:string ignore_cache:Bool = StickerSet;

//@description Searches for installed sticker sets by looking for the specified query in their title and name
//@sticker_type Type of the sticker sets to search for
//@query Query to search for
//@limit The maximum number of sticker sets to return
searchInstalledStickerSets sticker_type:StickerType query:string limit:int32 = StickerSets;

//@description Searches for sticker sets by looking for the specified query in their title and name. Excludes installed sticker sets from the results
//@sticker_type Type of the sticker sets to return
//@query Query to search for
searchStickerSets sticker_type:StickerType query:string = StickerSets;

//@description Installs/uninstalls or activates/archives a sticker set
//@set_id Identifier of the sticker set
//@is_installed The new value of is_installed
//@is_archived The new value of is_archived. A sticker set can't be installed and archived simultaneously
changeStickerSet set_id:int64 is_installed:Bool is_archived:Bool = Ok;

//@description Informs the server that some trending sticker sets have been viewed by the user @sticker_set_ids Identifiers of viewed trending sticker sets
viewTrendingStickerSets sticker_set_ids:vector<int64> = Ok;

//@description Changes the order of installed sticker sets
//@sticker_type Type of the sticker sets to reorder
//@sticker_set_ids Identifiers of installed sticker sets in the new correct order
reorderInstalledStickerSets sticker_type:StickerType sticker_set_ids:vector<int64> = Ok;

//@description Returns a list of recently used stickers
//@is_attached Pass true to return stickers and masks that were recently attached to photos or video files; pass false to return recently sent stickers
getRecentStickers is_attached:Bool = Stickers;

//@description Manually adds a new sticker to the list of recently used stickers. The new sticker is added to the top of the list.
//-If the sticker was already in the list, it is removed from the list first.
//-Only stickers belonging to a sticker set or in WEBP or WEBM format can be added to this list. Emoji stickers can't be added to recent stickers
//@is_attached Pass true to add the sticker to the list of stickers recently attached to photo or video files; pass false to add the sticker to the list of recently sent stickers
//@sticker Sticker file to add
addRecentSticker is_attached:Bool sticker:InputFile = Stickers;

//@description Removes a sticker from the list of recently used stickers
//@is_attached Pass true to remove the sticker from the list of stickers recently attached to photo or video files; pass false to remove the sticker from the list of recently sent stickers
//@sticker Sticker file to delete
removeRecentSticker is_attached:Bool sticker:InputFile = Ok;

//@description Clears the list of recently used stickers
//@is_attached Pass true to clear the list of stickers recently attached to photo or video files; pass false to clear the list of recently sent stickers
clearRecentStickers is_attached:Bool = Ok;

//@description Returns favorite stickers
getFavoriteStickers = Stickers;

//@description Adds a new sticker to the list of favorite stickers. The new sticker is added to the top of the list. If the sticker was already in the list, it is removed from the list first.
//-Only stickers belonging to a sticker set or in WEBP or WEBM format can be added to this list. Emoji stickers can't be added to favorite stickers
//@sticker Sticker file to add
addFavoriteSticker sticker:InputFile = Ok;

//@description Removes a sticker from the list of favorite stickers @sticker Sticker file to delete from the list
removeFavoriteSticker sticker:InputFile = Ok;

//@description Returns emoji corresponding to a sticker. The list is only for informational purposes, because a sticker is always sent with a fixed emoji from the corresponding Sticker object
//@sticker Sticker file identifier
getStickerEmojis sticker:InputFile = Emojis;

//@description Searches for emojis by keywords. Supported only if the file database is enabled. The order of results is unspecified
//@text Text to search for
//@input_language_codes List of possible IETF language tags of the user's input language; may be empty if unknown
searchEmojis text:string input_language_codes:vector<string> = EmojiKeywords;

//@description Returns emojis matching the keyword. Supported only if the file database is enabled. The order of results is unspecified
//@text Text to search for
//@input_language_codes List of possible IETF language tags of the user's input language; may be empty if unknown
getKeywordEmojis text:string input_language_codes:vector<string> = Emojis;

//@description Returns available emoji categories @type Type of emoji categories to return; pass null to get default emoji categories
getEmojiCategories type:EmojiCategoryType = EmojiCategories;

//@description Returns an animated emoji corresponding to a given emoji. Returns a 404 error if the emoji has no animated emoji @emoji The emoji
getAnimatedEmoji emoji:string = AnimatedEmoji;

//@description Returns an HTTP URL that can be used to automatically log in to the translation platform and suggest new emoji replacements. The URL will be valid for 30 seconds after generation
//@language_code Language code for which the emoji replacements will be suggested
getEmojiSuggestionsUrl language_code:string = HttpUrl;

//@description Returns the list of custom emoji stickers by their identifiers. Stickers are returned in arbitrary order. Only found stickers are returned
//@custom_emoji_ids Identifiers of custom emoji stickers. At most 200 custom emoji stickers can be received simultaneously
getCustomEmojiStickers custom_emoji_ids:vector<int64> = Stickers;

//@description Returns the default list of custom emoji stickers for placing on a chat photo
getDefaultChatPhotoCustomEmojiStickers = Stickers;

//@description Returns the default list of custom emoji stickers for placing on a profile photo
getDefaultProfilePhotoCustomEmojiStickers = Stickers;

//@description Returns the default list of custom emoji stickers for reply background
getDefaultBackgroundCustomEmojiStickers = Stickers;


//@description Returns saved animations
getSavedAnimations = Animations;

//@description Manually adds a new animation to the list of saved animations. The new animation is added to the beginning of the list. If the animation was already in the list, it is removed first.
//-Only non-secret video animations with MIME type "video/mp4" can be added to the list
//@animation The animation file to be added. Only animations known to the server (i.e., successfully sent via a message) can be added to the list
addSavedAnimation animation:InputFile = Ok;

//@description Removes an animation from the list of saved animations @animation Animation file to be removed
removeSavedAnimation animation:InputFile = Ok;


//@description Returns up to 20 recently used inline bots in the order of their last usage
getRecentInlineBots = Users;

//@description Returns the list of bots owned by the current user
getOwnedBots = Users;


//@description Searches for recently used hashtags by their prefix @prefix Hashtag prefix to search for @limit The maximum number of hashtags to be returned
searchHashtags prefix:string limit:int32 = Hashtags;

//@description Removes a hashtag from the list of recently used hashtags @hashtag Hashtag to delete
removeRecentHashtag hashtag:string = Ok;


//@description Returns a link preview by the text of a message. Do not call this function too often. Returns a 404 error if the text has no link preview
//@text Message text with formatting
//@link_preview_options Options to be used for generation of the link preview; pass null to use default link preview options
getLinkPreview text:formattedText link_preview_options:linkPreviewOptions = LinkPreview;

//@description Returns an instant view version of a web page if available. This is an offline method if only_local is true. Returns a 404 error if the web page has no instant view page
//@url The web page URL
//@only_local Pass true to get only locally available information without sending network requests
getWebPageInstantView url:string only_local:Bool = WebPageInstantView;


//@description Changes a profile photo for the current user
//@photo Profile photo to set
//@is_public Pass true to set the public photo, which will be visible even if the main photo is hidden by privacy settings
setProfilePhoto photo:InputChatPhoto is_public:Bool = Ok;

//@description Deletes a profile photo @profile_photo_id Identifier of the profile photo to delete
deleteProfilePhoto profile_photo_id:int64 = Ok;

//@description Changes the accent color and background custom emoji for the current user; for Telegram Premium users only
//@accent_color_id Identifier of the accent color to use
//@background_custom_emoji_id Identifier of a custom emoji to be shown on the reply header and link preview background; 0 if none
setAccentColor accent_color_id:int32 background_custom_emoji_id:int64 = Ok;

//@description Changes the color scheme for the current user based on an owned or a hosted upgraded gift; for Telegram Premium users only
//@upgraded_gift_colors_id Identifier of the upgradedGiftColors scheme to use
setUpgradedGiftColors upgraded_gift_colors_id:int64 = Ok;

//@description Changes the accent color and background custom emoji for the profile of the current user; for Telegram Premium users only
//@profile_accent_color_id Identifier of the accent color to use for the profile; pass -1 if none
//@profile_background_custom_emoji_id Identifier of a custom emoji to be shown on the user's profile photo background; 0 if none
setProfileAccentColor profile_accent_color_id:int32 profile_background_custom_emoji_id:int64 = Ok;

//@description Changes the first and last name of the current user
//@first_name The new value of the first name for the current user; 1-64 characters
//@last_name The new value of the optional last name for the current user; 0-64 characters
setName first_name:string last_name:string = Ok;

//@description Changes the bio of the current user @bio The new value of the user bio; 0-getOption("bio_length_max") characters without line feeds
setBio bio:string = Ok;

//@description Changes the editable username of the current user
//@username The new value of the username. Use an empty string to remove the username. The username can't be completely removed if there is another active or disabled username
setUsername username:string = Ok;

//@description Changes the active state for a username of the current user. The editable username can't be disabled.
//-May return an error with a message "USERNAMES_ACTIVE_TOO_MUCH" if the maximum number of active usernames has been reached
//@username The username to change
//@is_active Pass true to activate the username; pass false to disable it
toggleUsernameIsActive username:string is_active:Bool = Ok;

//@description Changes the order of active usernames of the current user @usernames The new order of active usernames. All currently active usernames must be specified
reorderActiveUsernames usernames:vector<string> = Ok;

//@description Changes the birthdate of the current user @birthdate The new value of the current user's birthdate; pass null to remove the birthdate
setBirthdate birthdate:birthdate = Ok;

//@description Changes the main profile tab of the current user @main_profile_tab The new value of the main profile tab
setMainProfileTab main_profile_tab:ProfileTab = Ok;

//@description Changes the personal chat of the current user
//@chat_id Identifier of the new personal chat; pass 0 to remove the chat. Use getSuitablePersonalChats to get suitable chats
setPersonalChat chat_id:int53 = Ok;

//@description Changes the emoji status of the current user; for Telegram Premium users only @emoji_status New emoji status; pass null to switch to the default badge
setEmojiStatus emoji_status:emojiStatus = Ok;

//@description Toggles whether the current user has sponsored messages enabled. The setting has no effect for users without Telegram Premium for whom sponsored messages are always enabled
//@has_sponsored_messages_enabled Pass true to enable sponsored messages for the current user; false to disable them
toggleHasSponsoredMessagesEnabled has_sponsored_messages_enabled:Bool = Ok;

//@description Changes the business location of the current user. Requires a Telegram Business subscription
//@location The new location of the business; pass null to remove the location
setBusinessLocation location:businessLocation = Ok;

//@description Changes the business opening hours of the current user. Requires a Telegram Business subscription
//@opening_hours The new opening hours of the business; pass null to remove the opening hours; up to 28 time intervals can be specified
setBusinessOpeningHours opening_hours:businessOpeningHours = Ok;

//@description Changes the business greeting message settings of the current user. Requires a Telegram Business subscription
//@greeting_message_settings The new settings for the greeting message of the business; pass null to disable the greeting message
setBusinessGreetingMessageSettings greeting_message_settings:businessGreetingMessageSettings = Ok;

//@description Changes the business away message settings of the current user. Requires a Telegram Business subscription
//@away_message_settings The new settings for the away message of the business; pass null to disable the away message
setBusinessAwayMessageSettings away_message_settings:businessAwayMessageSettings = Ok;

//@description Changes the business start page of the current user. Requires a Telegram Business subscription
//@start_page The new start page of the business; pass null to remove the custom start page
setBusinessStartPage start_page:inputBusinessStartPage = Ok;


//@description Sends a code to the specified phone number. Aborts the previous phone number verification if there was one. On success, returns information about the sent code
//@phone_number The phone number, in international format
//@settings Settings for the authentication of the user's phone number; pass null to use default settings
//@type Type of the request for which the code is sent
sendPhoneNumberCode phone_number:string settings:phoneNumberAuthenticationSettings type:PhoneNumberCodeType = AuthenticationCodeInfo;

//@description Sends a Firebase Authentication SMS to the specified phone number.
//-Works only after receiving a code of the type authenticationCodeTypeFirebaseAndroid or authenticationCodeTypeFirebaseIos
//@token Play Integrity API or SafetyNet Attestation API token for the Android application, or secret from a push notification for the iOS application
sendPhoneNumberFirebaseSms token:string = Ok;

//@description Reports that the authentication code wasn't delivered via SMS to the specified phone number; for official mobile applications only
//@mobile_network_code Current mobile network code
reportPhoneNumberCodeMissing mobile_network_code:string = Ok;

//@description Resends the authentication code sent to a phone number. Works only if the previously received authenticationCodeInfo.next_type was not null and the server-specified timeout has passed
//@reason Reason for code resending; pass null if unknown
resendPhoneNumberCode reason:ResendCodeReason = AuthenticationCodeInfo;

//@description Checks the authentication code and completes the request for which the code was sent if appropriate @code Authentication code to check
checkPhoneNumberCode code:string = Ok;


//@description Returns information about the business bot that is connected to the current user account. Returns a 404 error if there is no connected bot
getBusinessConnectedBot = BusinessConnectedBotInfo;

//@description Adds or changes the business bot that is connected to the current user account @bot Connection settings for the bot
setBusinessConnectedBot bot:businessConnectedBot = Ok;

//@description Confirms an unconfirmed business connection of the current user from another device @bot_user_id User identifier of the bot
confirmBusinessConnectedBot bot_user_id:int53 = Ok;

//@description Deletes the business bot that is connected to the current user account @bot_user_id Unique user identifier for the bot
deleteBusinessConnectedBot bot_user_id:int53 = Ok;

//@description Pauses or resumes the connected business bot in a specific chat
//@chat_id Chat identifier
//@is_paused Pass true to pause the connected bot in the chat; pass false to resume the bot
toggleBusinessConnectedBotChatIsPaused chat_id:int53 is_paused:Bool = Ok;

//@description Removes the connected business bot from a specific chat by adding the chat to businessRecipients.excluded_chat_ids @chat_id Chat identifier
removeBusinessConnectedBotFromChat chat_id:int53 = Ok;


//@description Returns business chat links created for the current account
getBusinessChatLinks = BusinessChatLinks;

//@description Creates a business chat link for the current account. Requires a Telegram Business subscription.
//-There can be up to getOption("business_chat_link_count_max") links created. Returns the created link
//@link_info Information about the link to create
createBusinessChatLink link_info:inputBusinessChatLink = BusinessChatLink;

//@description Edits a business chat link of the current account. Requires a Telegram Business subscription. Returns the edited link
//@link The link to edit
//@link_info New description of the link
editBusinessChatLink link:string link_info:inputBusinessChatLink = BusinessChatLink;

//@description Deletes a business chat link of the current account @link The link to delete
deleteBusinessChatLink link:string = Ok;

//@description Returns information about a business chat link @link_name Name of the link
getBusinessChatLinkInfo link_name:string = BusinessChatLinkInfo;


//@description Returns an HTTPS link that can be used to get information about the current user
//@remove_messages_fee Pass true to get a link that allows other users to send unpaid messages to the current user. By default, a temporary link is returned in this case
//@return_permanent_link Pass true to get a permanent link; ignored if remove_messages_fee is false. Can be used only if can_get_permanent_link is true in a previously received userLink
//@revoke_previous_links Pass true to revoke previously created links that allow other users to send unpaid messages to the current user;
//-ignored if remove_messages_fee is false. If return_permanent_link is true, then the permanent link is revoked too; otherwise, only temporary links are revoked
getUserLink remove_messages_fee:Bool return_permanent_link:Bool revoke_previous_links:Bool = UserLink;

//@description Searches for a user by a token from the user's link @token Token to search for
searchUserByToken token:string = User;

//@description Allows the current user to send unpaid messages to the given user, who requires payment for incoming messages, using a token from an internal link
//-of the type internalLinkTypePublicChat, internalLinkTypeUserPhoneNumber, or internalLinkTypeUserToken.
//-The first message sent to the user will be preceded by a messageUnpaidMessagesAllowedByLink message.
//-Repeated calls and calls for the current user have no effect
//@user_id Identifier of the user
//@token Token from the link
applyUnpaidMessagesToken user_id:int53 token:string = Ok;


//@description Sets the list of commands supported by the bot for the given user scope and language; for bots only
//@scope The scope to which the commands are relevant; pass null to change commands in the default bot command scope
//@language_code A two-letter ISO 639-1 language code. If empty, the commands will be applied to all users from the given scope for whose language there are no dedicated commands
//@commands List of the bot's commands
setCommands scope:BotCommandScope language_code:string commands:vector<botCommand> = Ok;

//@description Deletes commands supported by the bot for the given user scope and language; for bots only
//@scope The scope to which the commands are relevant; pass null to delete commands in the default bot command scope
//@language_code A two-letter ISO 639-1 language code or an empty string
deleteCommands scope:BotCommandScope language_code:string = Ok;

//@description Returns the list of commands supported by the bot for the given user scope and language; for bots only
//@scope The scope to which the commands are relevant; pass null to get commands in the default bot command scope
//@language_code A two-letter ISO 639-1 language code or an empty string
getCommands scope:BotCommandScope language_code:string = BotCommands;

//@description Sets the menu button for the given user or for all users; for bots only
//@user_id Identifier of the user or 0 to set the menu button for all users
//@menu_button New menu button
setMenuButton user_id:int53 menu_button:botMenuButton = Ok;

//@description Returns the menu button set by the bot for the given user; for bots only @user_id Identifier of the user or 0 to get the default menu button
getMenuButton user_id:int53 = BotMenuButton;

//@description Sets default administrator rights for adding the bot to basic group and supergroup chats; for bots only
//@default_group_administrator_rights Default administrator rights for adding the bot to basic group and supergroup chats; pass null to remove default rights
setDefaultGroupAdministratorRights default_group_administrator_rights:chatAdministratorRights = Ok;

//@description Sets default administrator rights for adding the bot to channel chats; for bots only
//@default_channel_administrator_rights Default administrator rights for adding the bot to channels; pass null to remove default rights
setDefaultChannelAdministratorRights default_channel_administrator_rights:chatAdministratorRights = Ok;


//@description Checks whether the specified bot can send messages to the user. Returns a 404 error if it can't and the access can be granted by a call to allowBotToSendMessages
//@bot_user_id Identifier of the target bot
canBotSendMessages bot_user_id:int53 = Ok;

//@description Allows the specified bot to send messages to the user @bot_user_id Identifier of the target bot
allowBotToSendMessages bot_user_id:int53 = Ok;

//@description Sends a custom request from a Web App
//@bot_user_id Identifier of the bot
//@method The method name
//@parameters JSON-serialized method parameters
sendWebAppCustomRequest bot_user_id:int53 method:string parameters:string = CustomRequestResult;


//@description Returns the list of media previews of a bot @bot_user_id Identifier of the target bot. The bot must have the main Web App
getBotMediaPreviews bot_user_id:int53 = BotMediaPreviews;

//@description Returns the list of media previews for the given language and the list of languages for which the bot has dedicated previews
//@bot_user_id Identifier of the target bot. The bot must be owned and must have the main Web App
//@language_code A two-letter ISO 639-1 language code for which to get previews. If empty, then default previews are returned
getBotMediaPreviewInfo bot_user_id:int53 language_code:string = BotMediaPreviewInfo;

//@description Adds a new media preview to the beginning of the list of media previews of a bot. Returns the added preview
//-after addition is completed server-side. The total number of previews must not exceed getOption("bot_media_preview_count_max") for the given language
//@bot_user_id Identifier of the target bot. The bot must be owned and must have the main Web App
//@language_code A two-letter ISO 639-1 language code for which the preview is added. If empty, then the preview will be shown to all users for whose languages there are no dedicated previews.
//-If non-empty, then there must be an official language pack of the same name, which is returned by getLocalizationTargetInfo
//@content Content of the added preview
addBotMediaPreview bot_user_id:int53 language_code:string content:InputStoryContent = BotMediaPreview;

//@description Replaces a media preview in the list of media previews of a bot. Returns the new preview after the edit is completed server-side
//@bot_user_id Identifier of the target bot. The bot must be owned and must have the main Web App
//@language_code Language code of the media preview to edit
//@file_id File identifier of the media to replace
//@content Content of the new preview
editBotMediaPreview bot_user_id:int53 language_code:string file_id:int32 content:InputStoryContent = BotMediaPreview;

//@description Changes the order of media previews in the list of media previews of a bot
//@bot_user_id Identifier of the target bot. The bot must be owned and must have the main Web App
//@language_code Language code of the media previews to reorder
//@file_ids File identifiers of the media in the new order
reorderBotMediaPreviews bot_user_id:int53 language_code:string file_ids:vector<int32> = Ok;

//@description Deletes media previews from the list of media previews of a bot
//@bot_user_id Identifier of the target bot. The bot must be owned and must have the main Web App
//@language_code Language code of the media previews to delete
//@file_ids File identifiers of the media to delete
deleteBotMediaPreviews bot_user_id:int53 language_code:string file_ids:vector<int32> = Ok;


//@description Checks whether a username can be set for a new bot or assigned as a secondary username to an existing bot. Use checkChatUsername to check a username for other chat types
//@username Username to be checked
//@is_secondary Pass true to check whether the username is suitable as a secondary username for an existing bot; pass false to check whether the username is suitable for createBot
checkBotUsername username:string is_secondary:Bool = CheckChatUsernameResult;

//@description Creates a bot that will be managed by another bot. Returns the created bot. May return an error with a message "BOT_CREATE_LIMIT_EXCEEDED"
//-if the user already owns the maximum allowed number of bots as per getOption("owned_bot_count_max"). An internal link "https://t.me/BotFather?start=deletebot" can be processed to handle the error
//@manager_bot_user_id Identifier of the bot that will manage the created bot
//@name Name of the bot; 1-64 characters
//@username Username of the bot. The username must end with "bot" or a string from updateAllowedBotUsernamePremiumSuffixes, case-insensitive.
//-Use checkBotUsername to find whether the name is suitable. If the username doesn't end with "bot", then the current user must have a Telegram Premium subscription,
//-the chosen username will be assigned as secondary and an additional regular username ending with "bot" will be automatically assigned to the created bot
//@via_link Pass true if the bot is created from an internalLinkTypeRequestManagedBot link
createBot manager_bot_user_id:int53 name:string username:string via_link:Bool = User;

//@description Returns the token of a managed bot; for bots only
//@bot_user_id Identifier of the managed bot
//@revoke Pass true to revoke the current token and create a new one
getManagedBotToken bot_user_id:int53 revoke:Bool = Text;

//@description Returns the access settings of a managed bot; for bots only @bot_user_id Identifier of the managed bot
getManagedBotAccessSettings bot_user_id:int53 = BotAccessSettings;

//@description Sets the access settings of a managed bot; for bots only @bot_user_id Identifier of the managed bot @settings New access settings
setManagedBotAccessSettings bot_user_id:int53 settings:botAccessSettings = Ok;

//@description Invites users to private chats with a bot owned by the current user. Can be called only if userTypeBot.can_be_edited == true.
//-Each invited user will receive a message of the type messageBotInvite, and the bot will be able to send messages to that user. The request succeeds if at least one user was invited
//@bot_user_id Identifier of the bot
//@user_ids Identifiers of the users to invite; 1-10 different users
inviteUsersToBot bot_user_id:int53 user_ids:vector<int53> = Ok;

//@description Changes settings of a bot. Can be called only if userTypeBot.can_be_edited == true
//@bot_user_id Identifier of the target bot
//@settings The new settings of the bot; settings that aren't specified remain unchanged
setBotSettings bot_user_id:int53 settings:vector<BotSetting> = Ok;

//@description Sets the name of a bot. Can be called only if userTypeBot.can_be_edited == true
//@bot_user_id Identifier of the target bot
//@language_code A two-letter ISO 639-1 language code. If empty, the name will be shown to all users for whose languages there is no dedicated name
//@name New bot's name in the specified language; 0-64 characters; must be non-empty if the language code is empty
setBotName bot_user_id:int53 language_code:string name:string = Ok;

//@description Returns the name of a bot in the given language. Can be called only if userTypeBot.can_be_edited == true
//@bot_user_id Identifier of the target bot
//@language_code A two-letter ISO 639-1 language code or an empty string
getBotName bot_user_id:int53 language_code:string = Text;

//@description Changes a profile photo for a bot @bot_user_id Identifier of the target bot @photo Profile photo to set; pass null to delete the chat photo
setBotProfilePhoto bot_user_id:int53 photo:InputChatPhoto = Ok;

//@description Adds a secondary username to a bot. Can be called only if userTypeBot.can_be_edited, the bot has no secondary username, and the current user has a Telegram Premium subscription.
//-May return an error with a message "OWNER_USERNAMES_LIMIT_EXCEEDED" if the current user already owns at least getOption("secondary_bot_username_count_max") bots with a secondary username
//@bot_user_id Identifier of the target bot
//@username The new secondary username; must be non-empty. Use checkBotUsername to check username validity
addBotSecondaryUsername bot_user_id:int53 username:string = Ok;

//@description Removes a secondary username from a bot. Can be called only if userTypeBot.can_be_edited == true and the bot has a secondary username
//@bot_user_id Identifier of the target bot
deleteBotSecondaryUsername bot_user_id:int53 = Ok;

//@description Changes the active state for a username of a bot. The editable username can be disabled only if there are other active usernames.
//-May return an error with a message "USERNAMES_ACTIVE_TOO_MUCH" if the maximum number of active usernames has been reached. Can be called only if userTypeBot.can_be_edited == true
//@bot_user_id Identifier of the target bot
//@username The username to change
//@is_active Pass true to activate the username; pass false to disable it
toggleBotUsernameIsActive bot_user_id:int53 username:string is_active:Bool = Ok;

//@description Changes the order of active usernames of a bot. Can be called only if userTypeBot.can_be_edited == true
//@bot_user_id Identifier of the target bot
//@usernames The new order of active usernames. All currently active usernames must be specified
reorderBotActiveUsernames bot_user_id:int53 usernames:vector<string> = Ok;

//@description Sets the text shown in the chat with a bot if the chat is empty. Can be called only if userTypeBot.can_be_edited == true
//@bot_user_id Identifier of the target bot
//@language_code A two-letter ISO 639-1 language code. If empty, the description will be shown to all users for whose languages there is no dedicated description
//@param_description New bot's description in the specified language
setBotInfoDescription bot_user_id:int53 language_code:string description:string = Ok;

//@description Returns the text shown in the chat with a bot if the chat is empty in the given language. Can be called only if userTypeBot.can_be_edited == true
//@bot_user_id Identifier of the target bot
//@language_code A two-letter ISO 639-1 language code or an empty string
getBotInfoDescription bot_user_id:int53 language_code:string = Text;

//@description Sets the text shown on a bot's profile page and sent together with the link when users share the bot. Can be called only if userTypeBot.can_be_edited == true
//@bot_user_id Identifier of the target bot
//@language_code A two-letter ISO 639-1 language code. If empty, the short description will be shown to all users for whose languages there is no dedicated description
//@short_description New bot's short description in the specified language
setBotInfoShortDescription bot_user_id:int53 language_code:string short_description:string = Ok;

//@description Returns the text shown on a bot's profile page and sent together with the link when users share the bot in the given language. Can be called only if userTypeBot.can_be_edited == true
//@bot_user_id Identifier of the target bot
//@language_code A two-letter ISO 639-1 language code or an empty string
getBotInfoShortDescription bot_user_id:int53 language_code:string = Text;


//@description Changes the verification status of a user or a chat by an owned bot
//@bot_user_id Identifier of the owned bot that will verify the user or the chat
//@verified_id Identifier of the user or the supergroup or channel chat that will be verified by the bot
//@custom_description Custom description of the verification reason; 0-getOption("bot_verification_custom_description_length_max") characters. Only TextUrl entities are supported.
//-If empty, then "was verified by organization "organization_name"" will be used as the description. Can be specified only if the bot is allowed to provide a custom description
setMessageSenderBotVerification bot_user_id:int53 verified_id:MessageSender custom_description:formattedText = Ok;

//@description Removes the verification status of a user or a chat by an owned bot
//@bot_user_id Identifier of the owned bot that verified the user or the chat
//@verified_id Identifier of the user or the supergroup or channel chat whose verification is removed
removeMessageSenderBotVerification bot_user_id:int53 verified_id:MessageSender = Ok;


//@description Returns all active sessions of the current user. Additionally, getBusinessConnectedBot must be used to show the bot on top of active sessions
getActiveSessions = Sessions;

//@description Terminates a session of the current user @session_id Session identifier
terminateSession session_id:int64 = Ok;

//@description Terminates all other sessions of the current user. Additionally, the application must suggest deleting the connected business bot using deleteBusinessConnectedBot if there is any
terminateAllOtherSessions = Ok;

//@description Confirms an unconfirmed session of the current user from another device @session_id Session identifier
confirmSession session_id:int64 = Ok;

//@description Toggles whether a session can accept incoming calls
//@session_id Session identifier
//@can_accept_calls Pass true to allow accepting incoming calls by the session; pass false otherwise
toggleSessionCanAcceptCalls session_id:int64 can_accept_calls:Bool = Ok;

//@description Toggles whether a session can accept incoming secret chats
//@session_id Session identifier
//@can_accept_secret_chats Pass true to allow accepting secret chats by the session; pass false otherwise
toggleSessionCanAcceptSecretChats session_id:int64 can_accept_secret_chats:Bool = Ok;

//@description Changes the period of inactivity after which sessions will automatically be terminated
//@inactive_session_ttl_days New number of days of inactivity before sessions will be automatically terminated; 1-366 days
setInactiveSessionTtl inactive_session_ttl_days:int32 = Ok;


//@description Returns all websites where the current user used Telegram to log in
getConnectedWebsites = ConnectedWebsites;

//@description Disconnects a website from the current user's Telegram account @website_id Website identifier
disconnectWebsite website_id:int64 = Ok;

//@description Disconnects all websites from the current user's Telegram account
disconnectAllWebsites = Ok;


//@description Changes the editable username of a supergroup or channel; requires owner privileges in the supergroup or channel
//@supergroup_id Identifier of the supergroup or channel
//@username New value of the username. Use an empty string to remove the username. The username can't be completely removed if there is another active or disabled username
setSupergroupUsername supergroup_id:int53 username:string = Ok;

//@description Changes the active state for a username of a supergroup or channel; requires owner privileges in the supergroup or channel. The editable username can't be disabled.
//-May return an error with a message "USERNAMES_ACTIVE_TOO_MUCH" if the maximum number of active usernames has been reached
//@supergroup_id Identifier of the supergroup or channel
//@username The username to change
//@is_active Pass true to activate the username; pass false to disable it
toggleSupergroupUsernameIsActive supergroup_id:int53 username:string is_active:Bool = Ok;

//@description Disables all active non-editable usernames of a supergroup or channel; requires owner privileges in the supergroup or channel
//@supergroup_id Identifier of the supergroup or channel
disableAllSupergroupUsernames supergroup_id:int53 = Ok;

//@description Changes the order of active usernames of a supergroup or channel; requires owner privileges in the supergroup or channel
//@supergroup_id Identifier of the supergroup or channel
//@usernames The new order of active usernames. All currently active usernames must be specified
reorderSupergroupActiveUsernames supergroup_id:int53 usernames:vector<string> = Ok;

//@description Changes the sticker set of a supergroup; requires can_change_info administrator right
//@supergroup_id Identifier of the supergroup
//@sticker_set_id New value of the supergroup sticker set identifier. Use 0 to remove the supergroup sticker set
setSupergroupStickerSet supergroup_id:int53 sticker_set_id:int64 = Ok;

//@description Changes the custom emoji sticker set of a supergroup; requires can_change_info administrator right.
//-The chat must have at least chatBoostFeatures.min_custom_emoji_sticker_set_boost_level boost level to set a custom emoji sticker set
//@supergroup_id Identifier of the supergroup
//@custom_emoji_sticker_set_id New value of the custom emoji sticker set identifier for the supergroup. Use 0 to remove the custom emoji sticker set in the supergroup
setSupergroupCustomEmojiStickerSet supergroup_id:int53 custom_emoji_sticker_set_id:int64 = Ok;

//@description Changes the number of times the supergroup must be boosted by a user to ignore slow mode and chat permission restrictions; requires can_restrict_members administrator right
//@supergroup_id Identifier of the supergroup
//@unrestrict_boost_count New value of the unrestrict_boost_count supergroup setting; 0-8. Use 0 to remove the setting
setSupergroupUnrestrictBoostCount supergroup_id:int53 unrestrict_boost_count:int32 = Ok;

//@description Changes the main profile tab of the channel; requires can_change_info administrator right
//@supergroup_id Identifier of the channel
//@main_profile_tab The new value of the main profile tab
setSupergroupMainProfileTab supergroup_id:int53 main_profile_tab:ProfileTab = Ok;

//@description Toggles whether the sender signature or a link to the account is added to sent messages in a channel; requires can_change_info member right
//@supergroup_id Identifier of the channel
//@sign_messages New value of sign_messages
//@show_message_sender New value of show_message_sender
toggleSupergroupSignMessages supergroup_id:int53 sign_messages:Bool show_message_sender:Bool = Ok;

//@description Toggles whether joining is mandatory to send messages to a discussion supergroup; requires can_restrict_members administrator right
//@supergroup_id Identifier of the supergroup that isn't a broadcast group
//@join_to_send_messages New value of join_to_send_messages
toggleSupergroupJoinToSendMessages supergroup_id:int53 join_to_send_messages:Bool = Ok;

//@description Toggles whether all users directly joining the supergroup need to be approved by supergroup administrators; requires can_restrict_members administrator right
//@supergroup_id Identifier of the supergroup that isn't a broadcast group and isn't a channel direct messages group
//@join_by_request New value of join_by_request
//@guard_bot_user_id Identifier of the bot that will be the guard bot in the group; pass 0 if none; ignored if join_by_request == false.
//-The bot must have administrator privileges and can_invite_users right in the supergroup chat, and must have userTypeBot.is_guard == true
//@apply_to_invite_links Pass true to apply the change to the existing invite links, including primary links
toggleSupergroupJoinByRequest supergroup_id:int53 join_by_request:Bool guard_bot_user_id:int53 apply_to_invite_links:Bool = Ok;

//@description Toggles whether the message history of a supergroup is available to new members; requires can_change_info member right
//@supergroup_id The identifier of the supergroup
//@is_all_history_available The new value of is_all_history_available
toggleSupergroupIsAllHistoryAvailable supergroup_id:int53 is_all_history_available:Bool = Ok;

//@description Toggles whether sponsored messages are shown in the channel chat; requires owner privileges in the channel.
//-The chat must have at least chatBoostFeatures.min_sponsored_message_disable_boost_level boost level to disable sponsored messages
//@supergroup_id The identifier of the channel
//@can_have_sponsored_messages The new value of can_have_sponsored_messages
toggleSupergroupCanHaveSponsoredMessages supergroup_id:int53 can_have_sponsored_messages:Bool = Ok;

//@description Toggles whether messages are automatically translated in the channel chat; requires can_change_info administrator right in the channel.
//-The chat must have at least chatBoostFeatures.min_automatic_translation_boost_level boost level to enable automatic translation
//@supergroup_id The identifier of the channel
//@has_automatic_translation The new value of has_automatic_translation
toggleSupergroupHasAutomaticTranslation supergroup_id:int53 has_automatic_translation:Bool = Ok;

//@description Toggles whether non-administrators can receive only administrators and bots using getSupergroupMembers or searchChatMembers.
//-Can be called only if supergroupFullInfo.can_hide_members == true
//@supergroup_id Identifier of the supergroup
//@has_hidden_members New value of has_hidden_members
toggleSupergroupHasHiddenMembers supergroup_id:int53 has_hidden_members:Bool = Ok;

//@description Toggles whether aggressive anti-spam checks are enabled in the supergroup. Can be called only if supergroupFullInfo.can_toggle_aggressive_anti_spam == true
//@supergroup_id The identifier of the supergroup, which isn't a broadcast group
//@has_aggressive_anti_spam_enabled The new value of has_aggressive_anti_spam_enabled
toggleSupergroupHasAggressiveAntiSpamEnabled supergroup_id:int53 has_aggressive_anti_spam_enabled:Bool = Ok;

//@description Toggles whether the supergroup is a forum; requires owner privileges in the supergroup. Discussion supergroups can't be converted to forums
//@supergroup_id Identifier of the supergroup
//@is_forum New value of is_forum
//@has_forum_tabs New value of has_forum_tabs; ignored if is_forum is false
//@has_forum_sidebar New value of has_forum_sidebar; ignored if is_forum is false. Must be false if has_forum_tabs is true
toggleSupergroupIsForum supergroup_id:int53 is_forum:Bool has_forum_tabs:Bool has_forum_sidebar:Bool = Ok;

//@description Upgrades a supergroup to a broadcast group; requires owner privileges in the supergroup @supergroup_id Identifier of the supergroup
toggleSupergroupIsBroadcastGroup supergroup_id:int53 = Ok;

//@description Reports messages in a supergroup as spam; requires administrator rights in the supergroup
//@supergroup_id Supergroup identifier
//@message_ids Identifiers of messages to report. Use messageProperties.can_report_supergroup_spam to check whether the message can be reported
reportSupergroupSpam supergroup_id:int53 message_ids:vector<int53> = Ok;

//@description Reports a false deletion of a message by aggressive anti-spam checks; requires administrator rights in the supergroup.
//-Can be called only for messages from chatEventMessageDeleted with can_report_anti_spam_false_positive == true
//@supergroup_id Supergroup identifier
//@message_id Identifier of the erroneously deleted message from chatEventMessageDeleted
reportSupergroupAntiSpamFalsePositive supergroup_id:int53 message_id:int53 = Ok;

//@description Returns information about members or banned users in a supergroup or channel.
//-Can be used only if supergroupFullInfo.can_get_members == true; additionally, administrator privileges may be required for some filters
//@supergroup_id Identifier of the supergroup or channel
//@filter The type of users to return; pass null to use supergroupMembersFilterRecent
//@offset Number of users to skip
//@limit The maximum number of users to be returned; up to 200
getSupergroupMembers supergroup_id:int53 filter:SupergroupMembersFilter offset:int32 limit:int32 = ChatMembers;


//@description Closes a secret chat, effectively transferring its state to secretChatStateClosed @secret_chat_id Secret chat identifier
closeSecretChat secret_chat_id:int32 = Ok;


//@description Returns a list of service actions taken by chat members and administrators in the last 48 hours. Available only in supergroups and channels.
//-Requires administrator rights. Returns results in reverse chronological order (i.e., in order of decreasing chatEvent.id)
//@chat_id Chat identifier
//@query Search query by which to filter events
//@from_event_id Identifier of an event from which to return results. Use 0 to get results from the latest events
//@limit The maximum number of events to return; up to 100
//@filters The types of events to return; pass null to get chat events of all types
//@user_ids User identifiers by which to filter events. By default, events relating to all users will be returned
getChatEventLog chat_id:int53 query:string from_event_id:int64 limit:int32 filters:chatEventLogFilters user_ids:vector<int53> = ChatEvents;


//@description Returns the list of supported time zones
getTimeZones = TimeZones;


//@description Returns an invoice payment form.
//-This method must be called when the user presses an inline button of the type inlineKeyboardButtonTypeBuy, or wants to buy access to media in a messagePaidMedia message
//@input_invoice The invoice
//@theme Preferred payment form theme; pass null to use the default theme
getPaymentForm input_invoice:InputInvoice theme:themeParameters = PaymentForm;

//@description Validates the order information provided by a user and returns the available shipping options for a flexible invoice
//@input_invoice The invoice
//@order_info The order information provided by the user; pass null if empty
//@allow_save Pass true to save the order information
validateOrderInfo input_invoice:InputInvoice order_info:orderInfo allow_save:Bool = ValidatedOrderInfo;

//@description Sends a filled-out payment form to the bot for final verification
//@input_invoice The invoice
//@payment_form_id Payment form identifier returned by getPaymentForm
//@order_info_id Identifier returned by validateOrderInfo, or an empty string
//@shipping_option_id Identifier of a chosen shipping option, if applicable
//@credentials The credentials chosen by the user for payment; pass null for a payment in Telegram Stars
//@tip_amount Amount of the tip chosen by the user, in the smallest units of the currency
sendPaymentForm input_invoice:InputInvoice payment_form_id:int64 order_info_id:string shipping_option_id:string credentials:InputCredentials tip_amount:int53 = PaymentResult;

//@description Returns information about a successful payment @chat_id Chat identifier of the messagePaymentSuccessful message @message_id Message identifier
getPaymentReceipt chat_id:int53 message_id:int53 = PaymentReceipt;

//@description Returns saved order information. Returns a 404 error if there is no saved order information
getSavedOrderInfo = OrderInfo;

//@description Deletes saved order information
deleteSavedOrderInfo = Ok;

//@description Deletes saved credentials for all payment provider bots
deleteSavedCredentials = Ok;


//@description Changes settings for gift receiving for the current user @settings The new settings
setGiftSettings settings:giftSettings = Ok;

//@description Returns gifts that can be sent to other users and channel chats
getAvailableGifts = AvailableGifts;

//@description Checks whether a gift with next_send_date in the future can be sent already
//@gift_id Identifier of the gift to send
canSendGift gift_id:int64 = CanSendGiftResult;

//@description Sends a gift to another user or channel chat. May return an error with a message "STARGIFT_USAGE_LIMITED" if the gift was sold out
//@gift_id Identifier of the gift to send
//@owner_id Identifier of the user or the channel chat that will receive the gift; limited gifts can't be sent to channel chats
//@text Text to show along with the gift; 0-getOption("gift_text_length_max") characters. Only Bold, Italic, Underline, Strikethrough, Spoiler, CustomEmoji, and DateTime entities are allowed.
//-Must be empty if the receiver enabled paid messages
//@is_private Pass true to show the gift text and sender only to the gift receiver; otherwise, everyone will be able to see them
//@pay_for_upgrade Pass true to additionally pay for the gift upgrade and allow the receiver to upgrade it for free
sendGift gift_id:int64 owner_id:MessageSender text:formattedText is_private:Bool pay_for_upgrade:Bool = Ok;

//@description Returns the auction state for a gift @auction_id Unique identifier of the auction
getGiftAuctionState auction_id:string = GiftAuctionState;

//@description Returns the gifts that were acquired by the current user at a gift auction @gift_id Identifier of the auctioned gift
getGiftAuctionAcquiredGifts gift_id:int64 = GiftAuctionAcquiredGifts;

//@description Informs TDLib that a gift auction was opened by the user @gift_id Identifier of the gift whose auction was opened
openGiftAuction gift_id:int64 = Ok;

//@description Informs TDLib that a gift auction was closed by the user @gift_id Identifier of the gift whose auction was closed
closeGiftAuction gift_id:int64 = Ok;

//@description Places a bid on an auction gift
//@gift_id Identifier of the gift to place the bid on
//@star_count The number of Telegram Stars to place in the bid
//@user_id Identifier of the user who will receive the gift
//@text Text to show along with the gift; 0-getOption("gift_text_length_max") characters. Only Bold, Italic, Underline, Strikethrough, Spoiler, CustomEmoji, and DateTime entities are allowed.
//-Must be empty if the receiver enabled paid messages
//@is_private Pass true to show the gift text and sender only to the gift receiver; otherwise, everyone will be able to see them
placeGiftAuctionBid gift_id:int64 star_count:int53 user_id:int53 text:formattedText is_private:Bool = Ok;

//@description Increases a bid for an auction gift without changing the gift text and receiver
//@gift_id Identifier of the gift to put the bid on
//@star_count The number of Telegram Stars to put in the bid
increaseGiftAuctionBid gift_id:int64 star_count:int53 = Ok;

//@description Sells a gift for Telegram Stars. Use receivedGift.sell_star_count or messageGift.sell_star_count to check whether the gift is sellable.
//-A gift can be sold if it is sellable and not more than getOption("gift_sell_period") seconds have passed since the gift was sent
//@business_connection_id Unique identifier of the business connection on behalf of which to send the request; for bots only
//@received_gift_id Identifier of the gift
sellGift business_connection_id:string received_gift_id:string = Ok;

//@description Deletes a gift without receiving Telegram Stars for it. Use receivedGift.can_be_deleted or messageGift.can_be_deleted to check whether the gift can be deleted.
//-The gift may be deleted even if it can still be sold using sellGift
//@business_connection_id Unique identifier of the business connection on behalf of which to send the request; for bots only
//@received_gift_id Identifier of the gift
deleteGift business_connection_id:string received_gift_id:string = Ok;

//@description Toggles whether a gift is shown on the current user's or the channel's profile page; requires can_post_messages administrator right in the channel chat
//@received_gift_id Identifier of the gift
//@is_saved Pass true to display the gift on the user's or the channel's profile page; pass false to remove it from the profile page
toggleGiftIsSaved received_gift_id:string is_saved:Bool = Ok;

//@description Changes the list of pinned gifts on the current user's or the channel's profile page; requires can_post_messages administrator right in the channel chat
//@owner_id Identifier of the user or the channel chat that received the gifts
//@received_gift_ids New list of pinned gifts. All gifts must be upgraded and saved on the profile page first. There can be up to getOption("pinned_gift_count_max") pinned gifts
setPinnedGifts owner_id:MessageSender received_gift_ids:vector<string> = Ok;

//@description Toggles whether notifications for new gifts received by a channel chat are sent to the current user; requires can_post_messages administrator right in the chat
//@chat_id Identifier of the channel chat
//@are_enabled Pass true to enable notifications about new gifts owned by the channel chat; pass false to disable the notifications
toggleChatGiftNotifications chat_id:int53 are_enabled:Bool = Ok;

//@description Returns examples of possible upgraded gifts for a regular gift @regular_gift_id Identifier of the regular gift
getGiftUpgradePreview regular_gift_id:int64 = GiftUpgradePreview;

//@description Returns all possible variants of upgraded gifts for a regular gift
//@regular_gift_id Identifier of the regular gift
//@return_upgrade_models Pass true to get models that can be obtained by upgrading a regular gift
//@return_craft_models Pass true to get models that can be obtained by crafting a gift from upgraded gifts
getUpgradedGiftVariants regular_gift_id:int64 return_upgrade_models:Bool return_craft_models:Bool = GiftUpgradeVariants;

//@description Upgrades a regular gift
//@business_connection_id Unique identifier of the business connection on behalf of which to send the request; for bots only
//@received_gift_id Identifier of the gift
//@keep_original_details Pass true to keep the original gift text, sender, and receiver in the upgraded gift
//@star_count The Telegram Star amount that must be paid for the upgrade. If the gift has prepaid_upgrade_star_count > 0, then pass 0; otherwise, pass gift.upgrade_star_count
upgradeGift business_connection_id:string received_gift_id:string keep_original_details:Bool star_count:int53 = UpgradeGiftResult;

//@description Pays for the upgrade of a regular gift that is owned by another user or channel chat
//@owner_id Identifier of the user or the channel chat that owns the gift
//@prepaid_upgrade_hash Prepaid upgrade hash as received along with the gift
//@star_count The Telegram Star amount the user agreed to pay for the upgrade; must be equal to gift.upgrade_star_count
buyGiftUpgrade owner_id:MessageSender prepaid_upgrade_hash:string star_count:int53 = Ok;

//@description Crafts a new gift from other gifts that will be permanently lost
//@received_gift_ids Identifiers of the gifts to use for crafting. In the case of a successful craft, the resulting gift will have the number of the first gift.
//-Consequently, unless getOption("can_craft_with_minted_first_gift") is true, the first gift must not be minted, which means it must have an empty gift_address
craftGift received_gift_ids:vector<string> = CraftGiftResult;

//@description Sends an upgraded gift to another user or channel chat
//@business_connection_id Unique identifier of the business connection on behalf of which to send the request; for bots only
//@received_gift_id Identifier of the gift
//@new_owner_id Identifier of the user or the channel chat that will receive the gift
//@star_count The Telegram Star amount that must be paid for the transfer
transferGift business_connection_id:string received_gift_id:string new_owner_id:MessageSender star_count:int53 = Ok;

//@description Drops the original details for an upgraded gift
//@received_gift_id Identifier of the gift
//@star_count The Telegram Star amount that must be paid for the operation
dropGiftOriginalDetails received_gift_id:string star_count:int53 = Ok;

//@description Sends an upgraded gift that is available for resale to another user or channel chat; gifts already owned by the current user
//-must be transferred using transferGift and can't be passed to the method. Gifts for which upgradedGift.uses_on_chain_resale is true must be bought using getGiftOnChainPurchaseTransaction
//@gift_name Name of the upgraded gift to send
//@owner_id Identifier of the user or the channel chat that will receive the gift
//@price The price that the user agreed to pay for the gift
//@text Text to show along with the gift; 0-getOption("gift_text_length_max") characters. Only Bold, Italic, Underline, Strikethrough, Spoiler, CustomEmoji, and DateTime entities are allowed.
//-Must be empty if the receiver enabled paid messages and the price of the gift is less than the price of a paid message to the user
//@is_private Pass true to show the gift text and sender only to the gift receiver; otherwise, everyone will be able to see them
sendResoldGift gift_name:string owner_id:MessageSender price:GiftResalePrice text:formattedText is_private:Bool = GiftResaleResult;

//@description Sends an offer to purchase an upgraded gift
//@owner_id Identifier of the user or the channel chat that currently owns the gift and will receive the offer
//@gift_name Name of the upgraded gift
//@price The price that the user agreed to pay for the gift
//@duration Duration of the offer, in seconds; must be one of 21600, 43200, 86400, 129600, 172800, or 259200. Can also be 120 if the Telegram test environment is used
//@paid_message_star_count The number of Telegram Stars the user agreed to pay additionally for sending the offer message to the current gift owner;
//-pass userFullInfo.outgoing_paid_message_star_count for users and 0 otherwise
sendGiftPurchaseOffer owner_id:MessageSender gift_name:string price:GiftResalePrice duration:int32 paid_message_star_count:int53 = Ok;

//@description Handles a pending gift purchase offer
//@message_id Identifier of the message with the gift purchase offer
//@accept Pass true to accept the request; pass false to reject it
processGiftPurchaseOffer message_id:int53 accept:Bool = Ok;

//@description Sends an on-chain offer to purchase an upgraded gift for TON Grams;
//-can be used only if getOption("can_use_ton_wallet") and getOption("can_send_on_chain_gift_purchase_offers").
//-Returns the transaction that must be sent from the TON wallet of the current user to create the offer. The offer is created only after the transaction is executed on the TON blockchain
//@gift_name Name of the upgraded gift
//@gram_amount The price offered for the gift, in the smallest units of TON Grams; must be at least upgradedGift.min_on_chain_purchase_offer_gram_amount
//@duration Duration of the offer, in seconds; must be one of 21600, 43200, 86400, 129600, 172800, or 259200
sendGiftOnChainPurchaseOffer gift_name:string gram_amount:int64 duration:int32 = GiftOnChainPurchaseOfferTransaction;

//@description Cancels an on-chain gift purchase offer sent by the current user; can be used only if getOption("can_use_ton_wallet").
//-A fine may be charged if the offer is canceled before it expires.
//-Returns the transaction that must be sent from the TON wallet of the current user to cancel the offer. The offer is canceled only after the transaction is executed on the TON blockchain
//@message_id Identifier of the message messageUpgradedGiftOnChainPurchaseOffer with the offer in the chat 777000
cancelGiftOnChainPurchaseOffer message_id:int53 = GiftOnChainPurchaseOfferTransaction;

//@description Accepts an on-chain gift purchase offer received by the current user; can be used only if getOption("can_use_ton_wallet"). The gift must not be listed for sale.
//-Other offers for the gift will be canceled after the gift is sold.
//-Returns the transaction that must be sent from the TON wallet of the current user to accept the offer. The offer is accepted only after the transaction is executed on the TON blockchain
//-and the gift is transferred to the buyer
//@message_id Identifier of the message messageUpgradedGiftOnChainPurchaseOffer with the offer in the chat 777000
acceptGiftOnChainPurchaseOffer message_id:int53 = GiftOnChainPurchaseOfferTransaction;

//@description Declines an on-chain gift purchase offer received by the current user. The offer is declined and the buyer is refunded only after the offer is canceled on the TON blockchain
//@message_id Identifier of the message messageUpgradedGiftOnChainPurchaseOffer with the offer in the chat 777000
declineGiftOnChainPurchaseOffer message_id:int53 = Ok;

//@description Returns a transaction that must be sent from the TON wallet of the current user to buy an upgraded gift for which upgradedGift.uses_on_chain_resale is true;
//-can be used only if getOption("can_use_ton_wallet"). Gifts for which giftResaleParameters.is_fixed_on_chain is true can be bought only if getOption("can_buy_on_chain_fixed_price_gifts") is true,
//-and other gifts can be bought only if getOption("can_buy_on_chain_gifts") is true. The type of the returned transaction depends on the type of the sale. The gift will be received by the new owner
//-after the transaction is executed on the TON blockchain. If the gift is bought for the current user, then it will be received by the TON wallet of the current user,
//-and will be shown on the user's profile page if it is still in the wallet
//@gift_name Name of the upgraded gift
//@owner_id Identifier of the user or the channel chat that will receive the gift; must be the current user if giftResaleParameters.is_fixed_on_chain is false
//@gram_amount The price of the gift, in the smallest units of TON Grams; must be equal to giftResaleParameters.gram_amount. The request fails with the error
//-"STARGIFT_ONCHAIN_PRICE_CHANGED" if the price has changed. The amount that will be paid can be greater than the price because of blockchain fees
//@text Text to show along with the gift; 0-getOption("gift_text_length_max") characters. Only Bold, Italic, Underline, Strikethrough, Spoiler, CustomEmoji, and DateTime entities are allowed.
//-Must be empty if the receiver enabled paid messages and the price of the gift is less than the price of a paid message to the user
//@is_private Pass true to show the gift text and sender only to the gift receiver; otherwise, everyone will be able to see them
getGiftOnChainPurchaseTransaction gift_name:string owner_id:MessageSender gram_amount:int64 text:formattedText is_private:Bool = GiftOnChainSaleTransaction;

//@description Returns a transaction that must be sent from the TON wallet of the current user to put an upgraded gift for which upgradedGift.uses_on_chain_resale is true up for sale,
//-or to change the price of a gift for which giftResaleParameters.is_fixed_on_chain and giftResaleParameters.can_be_managed are true; can be used only if getOption("can_use_ton_wallet").
//-The type of the sale is chosen by the server. The gift is put up for sale only after the transaction is executed on the TON blockchain and the sale smart contract
//-confirms that it has received the gift. The price of the gift minus the fee specified in upgradedGift.fee_basis_points will be received by the TON wallet
//-of the current user when the gift is sold. If giftResaleParameters.is_fixed_on_chain is false, then the current sale must be canceled first
//-using getGiftOnChainDelistingTransaction to change the price of the gift
//@gift_name Name of the upgraded gift
//@gram_amount The price of the gift that the buyer will pay, in the smallest units of TON Grams. The price in 1/100 of a Gram must be in the range
//-getOption("gift_resale_gram_cent_count_min")-getOption("gift_resale_gram_cent_count_max")
getGiftOnChainListingTransaction gift_name:string gram_amount:int64 = GiftOnChainSaleTransaction;

//@description Returns a transaction that must be sent from the TON wallet of the current user to cancel the on-chain sale of an upgraded gift for which giftResaleParameters.can_be_managed is true;
//-can be used only if getOption("can_use_ton_wallet"). The sale is canceled only after the transaction is executed on the TON blockchain.
//-Then, the gift will be in the TON wallet of the current user
//@gift_name Name of the upgraded gift
getGiftOnChainDelistingTransaction gift_name:string = GiftOnChainSaleTransaction;

//@description Returns gifts received by the given user or chat
//@business_connection_id Unique identifier of the business connection on behalf of which to send the request; for bots only
//@owner_id Identifier of the gift receiver
//@collection_id Pass a collection identifier to get gifts only from the specified collection; pass 0 to get gifts regardless of collections
//@exclude_unsaved Pass true to exclude gifts that aren't saved to the chat's profile page.
//-Always true for gifts received by other users and channel chats without can_post_messages administrator right
//@exclude_saved Pass true to exclude gifts that are saved to the chat's profile page. Always false for gifts received by other users and channel chats without can_post_messages administrator right
//@exclude_unlimited Pass true to exclude gifts that can be purchased an unlimited number of times
//@exclude_upgradable Pass true to exclude gifts that can be purchased a limited number of times and can be upgraded
//@exclude_non_upgradable Pass true to exclude gifts that can be purchased a limited number of times and can't be upgraded
//@exclude_upgraded Pass true to exclude upgraded gifts
//@exclude_without_colors Pass true to exclude gifts that can't be used in setUpgradedGiftColors
//@exclude_hosted Pass true to exclude gifts that are just hosted and are not owned by the owner
//@sort_by_price Pass true to sort results by gift price instead of send date
//@offset Offset of the first entry to return as received from the previous request; use an empty string to get the first chunk of results
//@limit The maximum number of gifts to be returned; must be positive and can't be greater than 100.
//-For optimal performance, the number of returned objects is chosen by TDLib and can be smaller than the specified limit
getReceivedGifts business_connection_id:string owner_id:MessageSender collection_id:int32 exclude_unsaved:Bool exclude_saved:Bool exclude_unlimited:Bool exclude_upgradable:Bool exclude_non_upgradable:Bool exclude_upgraded:Bool exclude_without_colors:Bool exclude_hosted:Bool sort_by_price:Bool offset:string limit:int32 = ReceivedGifts;

//@description Returns information about a received gift @received_gift_id Identifier of the gift
getReceivedGift received_gift_id:string = ReceivedGift;

//@description Returns upgraded gifts of the current user that can be used to craft other gifts
//@regular_gift_id Identifier of the regular gift that will be used for crafting
//@offset Offset of the first entry to return as received from the previous request; use an empty string to get the first chunk of results
//@limit The maximum number of gifts to be returned; must be positive and can't be greater than 100.
//-For optimal performance, the number of returned objects is chosen by TDLib and can be smaller than the specified limit
getGiftsForCrafting regular_gift_id:int64 offset:string limit:int32 = GiftsForCrafting;

//@description Returns information about an upgraded gift by its name @name Unique name of the upgraded gift
getUpgradedGift name:string = UpgradedGift;

//@description Returns information about the value of an upgraded gift by its name @name Unique name of the upgraded gift
getUpgradedGiftValueInfo name:string = UpgradedGiftValueInfo;

//@description Returns a URL for minting an upgraded gift as an NFT on the TON blockchain; requires owner privileges for gifts owned by a chat.
//-The user must have a valid temporary password; see createTemporaryPassword
//@received_gift_id Identifier of the gift
getGiftMintingUrl received_gift_id:string = HttpUrl;

//@description Mints an upgraded gift as an NFT on the TON blockchain and sends the NFT directly to the TON wallet of the current user, which is created automatically
//-if the user has no wallet yet; requires owner privileges for gifts owned by a chat. The user must have a valid temporary password; see createTemporaryPassword.
//-Minting is irreversible. The NFT will be received by the wallet in a few seconds after the request succeeds
//@received_gift_id Identifier of the gift
//@keep_on_profile Pass true to keep the gift displayed on the user's or the chat's profile page after minting
mintGift received_gift_id:string keep_on_profile:Bool = Ok;

//@description Returns information needed to deposit an upgraded gift from the TON wallet of the current user to a Telegram account. Use sendTonWalletTransaction to complete the transfer of the gift.
//-The gift will be received by the new owner with a message about the gift after the transfer is confirmed on the blockchain
//@owner_id Identifier of the user or the channel chat that will receive the gift
//@name Unique name of the upgraded gift
//@hide_sender Pass true to hide the sender of the gift in the message received by the new owner
getUpgradedGiftDepositInfo owner_id:MessageSender name:string hide_sender:Bool = UpgradedGiftDepositInfo;

//@description Shows an upgraded gift from the TON wallet of the current user on a profile page or hides it from all profile pages; the gift remains in the wallet
//@owner_id Identifier of the current user or a channel chat owned by the current user on whose profile page the gift will be shown; pass null to hide the gift from all profile pages
//@name Unique name of the upgraded gift
displayUpgradedGift owner_id:MessageSender name:string = Ok;

//@description Returns the promotional animation for upgraded gifts
getUpgradedGiftsPromotionalAnimation = Animation;

//@description Changes the resale price of a unique gift owned by the current user; can be used only for gifts for which upgradedGift.uses_on_chain_resale is false
//@received_gift_id Identifier of the unique gift
//@price The new price for the unique gift; pass null to disallow gift resale. The current user will receive
//-getOption("gift_resale_star_earnings_per_mille") Telegram Stars for each 1000 Telegram Stars paid for the gift if the gift price is in Telegram Stars or
//-getOption("gift_resale_gram_earnings_per_mille") TON Grams for each 1000 Grams paid for the gift if the gift price is in Grams
setGiftResalePrice received_gift_id:string price:GiftResalePrice = Ok;

//@description Returns upgraded gifts that can be bought from other owners using sendResoldGift or getGiftOnChainPurchaseTransaction.
//-If more than one gift identifier is specified, then the rarity of the attributes in giftsForResale.models, giftsForResale.symbols, and giftsForResale.backdrops
//-is upgradedGiftAttributeRarityPerMille with per_mille == 0 and must not be shown
//@gift_ids Identifiers of the regular gifts that were upgraded to unique gifts; 1-getOption("gift_resale_search_gift_count_max") identifiers
//@query Query to search for in names of models, symbols, and backdrops of the gifts; may be empty to return all gifts
//@order Order in which the results will be sorted
//@reverse_order Pass true to sort the results in the reverse order
//@for_crafting Pass true to get only gifts suitable for crafting; must be false if more than one gift identifier is specified, query is non-empty, or reverse_order is true
//@for_stars Pass true to get gifts that can be bought using Telegram Stars.
//-If none of for_stars, for_grams, and for_fragment is true, then gifts that can be bought using Telegram Stars or TON Grams are returned, except gifts sold on-chain.
//-The filter must be shown only if getOption("show_gift_resale_star_filter") is true and must be selected by default if getOption("select_gift_resale_star_filter_by_default") is true
//@for_grams Pass true to get gifts that can be bought using TON Grams, including gifts sold on-chain using a fixed-price sale contract if getOption("can_buy_on_chain_fixed_price_gifts") is true.
//-The filter must be shown only if getOption("show_gift_resale_gram_filter") is true and must be selected by default if getOption("select_gift_resale_gram_filter_by_default") is true
//@for_fragment Pass true to get gifts sold on-chain on Fragment; may be true only if getOption("can_buy_on_chain_gifts") is true.
//-Must be false if for_crafting is true or if the gift will be bought for another user or a channel chat.
//-Must be false if more than one gift identifier is specified, query is non-empty, or reverse_order is true
//@attributes Attributes used to filter gifts. If multiple attributes of the same type are specified, then all of them are allowed.
//-If no attributes of a specific type are specified, then all values for this attribute type are allowed.
//-Model attributes must not be specified if more than one gift identifier is specified
//@offset Offset of the first entry to return as received from the previous request with the same order and attributes; use an empty string to get the first chunk of results
//@limit The maximum number of gifts to return
searchGiftsForResale gift_ids:vector<int64> query:string order:GiftForResaleOrder reverse_order:Bool for_crafting:Bool for_stars:Bool for_grams:Bool for_fragment:Bool attributes:vector<UpgradedGiftAttributeId> offset:string limit:int32 = GiftsForResale;


//@description Returns collections of gifts owned by the given user or chat
//@owner_id Identifier of the user or the channel chat that received the gifts
getGiftCollections owner_id:MessageSender = GiftCollections;

//@description Creates a collection from gifts on the current user's or a channel's profile page; requires can_post_messages administrator right in the channel chat.
//-An owner can have up to getOption("gift_collection_count_max") gift collections. The new collection will be added to the end of the gift collection list of the owner.
//-Returns the created collection
//@owner_id Identifier of the user or the channel chat that received the gifts
//@name Name of the collection; 1-12 characters
//@received_gift_ids Identifiers of the gifts to add to the collection; 0-getOption("gift_collection_size_max") identifiers
createGiftCollection owner_id:MessageSender name:string received_gift_ids:vector<string> = GiftCollection;

//@description Changes the order of gift collections. If the collections are owned by a channel chat, then requires can_post_messages administrator right in the channel chat
//@owner_id Identifier of the user or the channel chat that owns the collection
//@collection_ids New order of gift collections
reorderGiftCollections owner_id:MessageSender collection_ids:vector<int32> = Ok;

//@description Deletes a gift collection. If the collection is owned by a channel chat, then requires can_post_messages administrator right in the channel chat
//@owner_id Identifier of the user or the channel chat that owns the collection
//@collection_id Identifier of the gift collection
deleteGiftCollection owner_id:MessageSender collection_id:int32 = Ok;

//@description Changes the name of a gift collection. If the collection is owned by a channel chat, then requires can_post_messages administrator right in the channel chat.
//-Returns the changed collection
//@owner_id Identifier of the user or the channel chat that owns the collection
//@collection_id Identifier of the gift collection
//@name New name of the collection; 1-12 characters
setGiftCollectionName owner_id:MessageSender collection_id:int32 name:string = GiftCollection;

//@description Adds gifts to the beginning of a previously created collection.
//-If the collection is owned by a channel chat, then requires can_post_messages administrator right in the channel chat. Returns the changed collection
//@owner_id Identifier of the user or the channel chat that owns the collection
//@collection_id Identifier of the gift collection
//@received_gift_ids Identifiers of the gifts to add to the collection; 1-getOption("gift_collection_size_max") identifiers.
//-If after addition the collection has more than getOption("gift_collection_size_max") gifts, then the last ones are removed from the collection
addGiftCollectionGifts owner_id:MessageSender collection_id:int32 received_gift_ids:vector<string> = GiftCollection;

//@description Removes gifts from a collection. If the collection is owned by a channel chat, then requires can_post_messages administrator right in the channel chat. Returns the changed collection
//@owner_id Identifier of the user or the channel chat that owns the collection
//@collection_id Identifier of the gift collection
//@received_gift_ids Identifiers of the gifts to remove from the collection
removeGiftCollectionGifts owner_id:MessageSender collection_id:int32 received_gift_ids:vector<string> = GiftCollection;

//@description Changes the order of gifts in a collection. If the collection is owned by a channel chat, then requires can_post_messages administrator right in the channel chat.
//-Returns the changed collection
//@owner_id Identifier of the user or the channel chat that owns the collection
//@collection_id Identifier of the gift collection
//@received_gift_ids Identifiers of the gifts to move to the beginning of the collection. All other gifts are placed in the current order after the specified gifts
reorderGiftCollectionGifts owner_id:MessageSender collection_id:int32 received_gift_ids:vector<string> = GiftCollection;


//@description Creates a link for the given invoice; for bots only
//@business_connection_id Unique identifier of the business connection on behalf of which to send the request
//@invoice Information about the invoice of the type inputMessageInvoice
createInvoiceLink business_connection_id:string invoice:InputMessageContent = HttpUrl;

//@description Refunds a previously made payment in Telegram Stars; for bots only
//@user_id Identifier of the user who made the payment
//@telegram_payment_charge_id Telegram payment identifier
refundStarPayment user_id:int53 telegram_payment_charge_id:string = Ok;


//@description Returns a user who can be contacted to get support
getSupportUser = User;


//@description Constructs a persistent HTTP URL for a background @name Background name @type Background type; backgroundTypeChatTheme isn't supported
getBackgroundUrl name:string type:BackgroundType = HttpUrl;

//@description Searches for a background by its name @name The name of the background
searchBackground name:string = Background;

//@description Sets the default background for chats; adds the background to the list of installed backgrounds
//@background The input background to use; pass null to create a new filled background
//@type Background type; pass null to use the default type of the remote background; backgroundTypeChatTheme isn't supported
//@for_dark_theme Pass true if the background is set for a dark theme
setDefaultBackground background:InputBackground type:BackgroundType for_dark_theme:Bool = Background;

//@description Deletes the default background for chats @for_dark_theme Pass true if the background is deleted for a dark theme
deleteDefaultBackground for_dark_theme:Bool = Ok;

//@description Returns backgrounds installed by the user @for_dark_theme Pass true to order returned backgrounds for a dark theme
getInstalledBackgrounds for_dark_theme:Bool = Backgrounds;

//@description Removes a background from the list of installed backgrounds @background_id The background identifier
removeInstalledBackground background_id:int64 = Ok;

//@description Resets the list of installed backgrounds to its default value
resetInstalledBackgrounds = Ok;


//@description Returns the list of backdrops that can be used as a background of a theme of the screen for sharing a link to a user or a chat
getProfileShareThemeBackdrops = ProfileShareThemeBackdrops;

//@description Changes the theme of the screen for sharing a link to the current user or a chat. The chat must have a username.
//-Requires can_change_info administrator right in supergroups and channels
//@chat_id Identifier of the chat with the current user, or an identifier of a supergroup or a channel chat
//@theme The new theme; pass null to use the default theme
setProfileShareTheme chat_id:int53 theme:InputProfileShareTheme = Ok;


//@description Returns information about the current localization target. This is an offline method if only_local is true. Can be called before authorization
//@only_local Pass true to get only locally available information without sending network requests
getLocalizationTargetInfo only_local:Bool = LocalizationTargetInfo;

//@description Returns information about a language pack. The returned language pack identifier may be different from the provided one. Can be called before authorization
//@language_pack_id Language pack identifier
getLanguagePackInfo language_pack_id:string = LanguagePackInfo;

//@description Returns strings from a language pack in the current localization target by their keys. Can be called before authorization
//@language_pack_id Language pack identifier of the strings to be returned
//@keys Language pack keys of the strings to be returned; leave empty to request all available strings
getLanguagePackStrings language_pack_id:string keys:vector<string> = LanguagePackStrings;

//@description Fetches the latest versions of all strings from a language pack in the current localization target from the server.
//-This method doesn't need to be called explicitly for the currently used/base language packs. Can be called before authorization
//@language_pack_id Language pack identifier
synchronizeLanguagePack language_pack_id:string = Ok;

//@description Adds a custom server language pack to the list of installed language packs in the current localization target. Can be called before authorization
//@language_pack_id Identifier of a language pack to be added
addCustomServerLanguagePack language_pack_id:string = Ok;

//@description Adds or changes a custom local language pack to the current localization target
//@info Information about the language pack.
//-The language pack identifier must start with 'X', consist only of English letters, digits, and hyphens, and must not exceed 64 characters. Can be called before authorization
//@strings Strings of the new language pack
setCustomLanguagePack info:languagePackInfo strings:vector<languagePackString> = Ok;

//@description Edits information about a custom local language pack in the current localization target. Can be called before authorization
//@info New information about the custom local language pack
editCustomLanguagePackInfo info:languagePackInfo = Ok;

//@description Adds, edits, or deletes a string in a custom local language pack. Can be called before authorization
//@language_pack_id Identifier of a previously added custom local language pack in the current localization target
//@new_string New language pack string
setCustomLanguagePackString language_pack_id:string new_string:languagePackString = Ok;

//@description Deletes all information about a language pack in the current localization target.
//-The language pack that is currently in use (including the base language pack) or is being synchronized can't be deleted.
//-Can be called before authorization
//@language_pack_id Identifier of the language pack to delete
deleteLanguagePack language_pack_id:string = Ok;


//@description Registers the currently used device for receiving push notifications. Returns a globally unique identifier of the push notification subscription
//@device_token Device token
//@other_user_ids List of user identifiers of other users currently using the application
registerDevice device_token:DeviceToken other_user_ids:vector<int53> = PushReceiverId;

//@description Handles a push notification. Returns an error with code 406 if the push notification is not supported and a connection to the server is required to fetch new data.
//-Can be called before authorization
//@payload JSON-encoded push notification payload with all fields sent by the server, and "google.sent_time" and "google.notification.sound" fields added
processPushNotification payload:string = Ok;

//@description Returns a globally unique push notification subscription identifier for identification of an account that has received a push notification. Can be called synchronously
//@payload JSON-encoded push notification payload
getPushReceiverId payload:string = PushReceiverId;


//@description Returns t.me URLs recently visited by a newly registered user @referrer Google Play referrer to identify the user
getRecentlyVisitedTMeUrls referrer:string = TMeUrls;


//@description Changes user privacy settings @setting The privacy setting @rules The new privacy rules
setUserPrivacySettingRules setting:UserPrivacySetting rules:userPrivacySettingRules = Ok;

//@description Returns the current privacy settings @setting The privacy setting
getUserPrivacySettingRules setting:UserPrivacySetting = UserPrivacySettingRules;

//@description Changes privacy settings for message read date @settings New settings
setReadDatePrivacySettings settings:readDatePrivacySettings = Ok;

//@description Returns privacy settings for message read date
getReadDatePrivacySettings = ReadDatePrivacySettings;

//@description Changes privacy settings for new chat creation; can be used only if getOption("can_set_new_chat_privacy_settings") @settings New settings
setNewChatPrivacySettings settings:newChatPrivacySettings = Ok;

//@description Returns privacy settings for new chat creation
getNewChatPrivacySettings = NewChatPrivacySettings;

//@description Returns the total number of Telegram Stars received by the current user for paid messages from the given user @user_id Identifier of the user
getPaidMessageRevenue user_id:int53 = StarCount;

//@description Allows the specified user to send unpaid private messages to the current user by adding a rule to userPrivacySettingAllowUnpaidMessages
//@user_id Identifier of the user
//@refund_payments Pass true to refund the user previously paid messages
allowUnpaidMessagesFromUser user_id:int53 refund_payments:Bool = Ok;

//@description Changes the Telegram Star amount that must be paid to send a message to a supergroup chat;
//-requires can_restrict_members administrator right and supergroupFullInfo.can_enable_paid_messages
//@chat_id Identifier of the supergroup chat
//@paid_message_star_count The new number of Telegram Stars that must be paid for each message that is sent to the supergroup chat
//-unless the sender is an administrator of the chat; 0-getOption("paid_message_star_count_max").
//-The supergroup will receive getOption("paid_message_earnings_per_mille") Telegram Stars for each 1000 Telegram Stars paid for message sending
setChatPaidMessageStarCount chat_id:int53 paid_message_star_count:int53 = Ok;


//@description Checks whether the current user can message another user or try to create a chat with them
//@user_id Identifier of the other user
//@only_local Pass true to get only locally available information without sending network requests
canSendMessageToUser user_id:int53 only_local:Bool = CanSendMessageToUserResult;


//@description Returns the value of an option by its name. (Check the list of available options on https://core.telegram.org/tdlib/options.) Can be called before authorization.
//-Can be called synchronously for options "version" and "commit_hash"
//@name The name of the option
getOption name:string = OptionValue;

//@description Sets the value of an option. (Check the list of available options on https://core.telegram.org/tdlib/options.) Only writable options can be set. Can be called before authorization
//@name The name of the option
//@value The new value of the option; pass null to reset the option value to the default value
setOption name:string value:OptionValue = Ok;


//@description Changes the period of inactivity after which the account of the current user will automatically be deleted @ttl New account TTL
setAccountTtl ttl:accountTtl = Ok;

//@description Returns the period of inactivity after which the account of the current user will automatically be deleted
getAccountTtl = AccountTtl;

//@description Deletes the account of the current user, deleting all information associated with the user from the server. The phone number of the account can be used to create a new account.
//-Can be called before authorization when the current authorization state is authorizationStateWaitPassword
//@reason The reason why the account was deleted; optional
//@password The 2-step verification password of the current user. If the current user isn't authorized, then an empty string can be passed and account deletion can be canceled within one week
deleteAccount reason:string password:string = Ok;


//@description Changes the default message auto-delete time for new chats
//@message_auto_delete_time New default message auto-delete time; must be from 0 up to 365 * 86400 and be divisible by 86400. If 0, then messages aren't deleted automatically
setDefaultMessageAutoDeleteTime message_auto_delete_time:messageAutoDeleteTime = Ok;

//@description Returns the default message auto-delete time setting for new chats
getDefaultMessageAutoDeleteTime = MessageAutoDeleteTime;


//@description Removes a chat action bar without any other action @chat_id Chat identifier
removeChatActionBar chat_id:int53 = Ok;

//@description Removes the spam mark from a chat that was automatically marked as spam. The chat is moved to the main chat list and its notification settings are reset to the default
//@chat_id Chat identifier
markChatAsNotSpam chat_id:int53 = Ok;

//@description Reports a chat to the Telegram moderators. A chat can be reported only from the chat action bar, if chat.can_be_reported, or if messageProperties.can_report_chat
//@chat_id Chat identifier
//@option_id Option identifier chosen by the user; leave empty for the initial request
//@message_ids Identifiers of reported messages. Use messageProperties.can_report_chat to check whether the message can be reported. Ephemeral messages must be reported separately
//@text Additional report details if asked by the server; 0-1024 characters; leave empty for the initial request
reportChat chat_id:int53 option_id:bytes message_ids:vector<int53> text:string = ReportChatResult;

//@description Reports a chat photo to the Telegram moderators. A chat photo can be reported only if chat.can_be_reported
//@chat_id Chat identifier
//@file_id Identifier of the photo to report. Only full photos from chatPhoto can be reported
//@reason The reason for reporting the chat photo
//@text Additional report details; 0-1024 characters
reportChatPhoto chat_id:int53 file_id:int32 reason:ReportReason text:string = Ok;

//@description Reports reactions set on a message to the Telegram moderators. Reactions on a message can be reported only if messageProperties.can_report_reactions
//@chat_id Chat identifier
//@message_id Message identifier
//@sender_id Identifier of the sender who added the reaction
reportMessageReactions chat_id:int53 message_id:int53 sender_id:MessageSender = Ok;


//@description Returns detailed revenue statistics about a chat. Currently, this method can be used only
//-for channels if supergroupFullInfo.can_get_revenue_statistics == true or bots if userFullInfo.bot_info.can_get_revenue_statistics == true
//@chat_id Chat identifier
//@is_dark Pass true if a dark theme is used by the application
getChatRevenueStatistics chat_id:int53 is_dark:Bool = ChatRevenueStatistics;

//@description Returns a URL for chat revenue withdrawal; requires owner privileges in the channel chat or the bot. Currently, this method can be used only
//-if getOption("can_withdraw_chat_revenue") for channels with supergroupFullInfo.can_get_revenue_statistics == true or bots with userFullInfo.bot_info.can_get_revenue_statistics == true
//@chat_id Chat identifier
//@password The 2-step verification password of the current user
getChatRevenueWithdrawalUrl chat_id:int53 password:string = HttpUrl;

//@description Returns the list of revenue transactions for a chat. Currently, this method can be used only
//-for channels if supergroupFullInfo.can_get_revenue_statistics == true or bots if userFullInfo.bot_info.can_get_revenue_statistics == true
//@chat_id Chat identifier
//@offset Offset of the first transaction to return as received from the previous request; use an empty string to get the first chunk of results
//@limit The maximum number of transactions to be returned; up to 100
getChatRevenueTransactions chat_id:int53 offset:string limit:int32 = ChatRevenueTransactions;

//@description Returns the list of TON Gram transactions of the current user
//@direction Direction of the transactions to receive; pass null to get all transactions
//@offset Offset of the first transaction to return as received from the previous request; use an empty string to get the first chunk of results
//@limit The maximum number of transactions to return
getTonTransactions direction:TransactionDirection offset:string limit:int32 = TonTransactions;

//@description Returns the list of TON wallet transactions of the current user; can be used only if getOption("can_use_ton_wallet")
//@direction Direction of the transactions to receive; pass null to get all transactions
//@offset Offset of the first transaction to return as received from the previous request; use an empty string to get the first chunk of results
//@limit The maximum number of transactions to return
getTonWalletTransactions direction:TransactionDirection offset:string limit:int32 = TonWalletTransactions;

//@description Returns a TON wallet transaction by its identifier @transaction_id Identifier of the transaction
getTonWalletTransaction transaction_id:string = TonWalletTransaction;

//@description Returns a TON wallet transaction by its msg_hash; returns an error if the transaction isn't finalized yet @msg_hash Value of msg_hash of the transaction
getTonWalletTransactionByMsgHash msg_hash:string = TonWalletTransaction;


//@description Loads the state of the TON wallet of the current user; can be used only if getOption("can_use_ton_wallet")
loadTonWalletState = Ok;

//@description Loads or reloads the current state of gasless transfers for the current user; can be used only if getOption("can_use_ton_wallet")
loadTonWalletGaslessTransfersInfo = Ok;

//@description Returns information about the balance of the current user in the bot https://t.me/walt; can be used only if getOption("can_use_ton_wallet")
checkWalletBotBalance = WalletBotBalance;

//@description Returns TON wallet addresses of the specified users; can be used only if getOption("can_use_ton_wallet")
//@user_ids Identifiers of the users whose wallet addresses have to be returned. If a user has no TON wallet, it will be skipped in the result
getUserTonWalletAddresses user_ids:vector<int53> = UserTonWalletAddresses;

//@description Creates a TON wallet for the specified regular user; can be used only if getOption("can_use_ton_wallet"). The current user must have a positive TON wallet balance
//@user_id Identifier of the user
createUserTonWallet user_id:int53 = UserTonWalletAddress;

//@description Returns information about a TON wallet with the given address; can be used only if getOption("can_use_ton_wallet") @address Address on the TON blockchain
getAddressTonWallet address:string = UserTonWalletAddress;

//@description Returns the secret phrase of the user's TON wallet. Works only if tonWalletState.can_export_phrase is true
//@password Password of the current user; pass an empty string unless an error with a message "PASSWORD_MISSING" was received for a passwordless request
getTonWalletSecretPhrase password:string = TonWalletSecretPhrase;

//@description Returns a challenge that may be used to prove ownership of a TON wallet; can be used only if getOption("can_use_ton_wallet")
getTonWalletOwnershipProofChallenge = TonWalletOwnershipProofChallenge;

//@description Enables backup of the TON wallet of the user. Works only if tonWalletState.can_enable_backup is true
//@secret_phrase The secret phrase of the user's TON wallet as a space-separated list of words
//@proof Proof of the TON wallet ownership; use getTonWalletOwnershipProofChallenge to get a challenge for the proof
enableTonWalletBackup secret_phrase:string proof:tonWalletOwnershipProof = Ok;

//@description Disables backup of the TON wallet of the user. Works only if tonWalletState.is_backup_enabled is true
//@password Password of the current user; pass an empty string unless an error with a message "PASSWORD_MISSING" was received for a passwordless request
disableTonWalletBackup password:string = Ok;

//@description Disables backup of the TON wallet of the user using proof of wallet ownership instead of the password. Works only if tonWalletState.is_backup_enabled is true
//@proof Proof of the TON wallet ownership; use getTonWalletOwnershipProofChallenge to get a challenge for the proof
disableTonWalletBackupWithProof proof:tonWalletOwnershipProof = Ok;

//@description Sends TON Grams from the user's TON wallet; can be used only if getOption("can_use_ton_wallet")
//@user_id Identifier of the user who will receive the transfer; pass 0 if unknown
//@address Address on the TON blockchain of the transaction peer
//@amount The sent amount, in the smallest units of TON Grams
//@comment Comment added to the transaction
//@is_comment_encrypted Pass true if the comment is encrypted and must be decrypted using the receiver's or sender's private key
//@sending_id Non-persistent identifier, which will be returned in the messageSendingStatePending object and can be used to match sent messages and corresponding updateNewMessage updates
//@regular_transfer_data Serialized data for a regular transfer request. The minimum allowed transfer amount is getOption("ton_wallet_transfer_amount_min")
//@gasless_transfer_data Serialized data for a gasless transfer request; pass an empty string to force a regular request.
//-The minimum allowed transfer amount for a gasless transfer is getOption("ton_wallet_gasless_transfer_amount_min")
sendTonWalletTransfer user_id:int53 address:string amount:int64 comment:string is_comment_encrypted:Bool sending_id:int32 regular_transfer_data:bytes gasless_transfer_data:bytes = TonWalletTransferResult;

//@description Sends a transaction signed by the application from the TON wallet of the current user without adding a message about it to any chat;
//-can be used only if getOption("can_use_ton_wallet"). Use the method to send transactions described by GiftOnChainSaleTransaction, giftOnChainPurchaseOfferTransaction,
//-tonWalletStakingTransaction, and upgradedGiftDepositInfo objects
//@regular_transaction_data Serialized signed data for a regular transaction
//@gasless_transaction_data Serialized signed data for a gasless transaction; pass an empty string to force a regular transaction
sendTonWalletTransaction regular_transaction_data:bytes gasless_transaction_data:bytes = TonWalletTransferResult;

//@description Deletes the current TON wallet of the user and creates a new one; can be used only if getOption("can_use_ton_wallet")
//@password Password of the current user; pass an empty string unless an error with a message "PASSWORD_MISSING" was received for a passwordless request
deleteTonWallet password:string = Ok;

//@description Replaces the current TON wallet with another existing v6r2 wallet or changes the private key of the current TON wallet; can be used only if getOption("can_use_ton_wallet")
//@password Password of the current user; pass an empty string unless an error with a message "PASSWORD_MISSING" was received for a passwordless request
//@anchor_public_key Original public key of the new TON wallet
//@proof Proof of ownership of the new private key of the TON wallet; use getTonWalletOwnershipProofChallenge to get a challenge for the proof
replaceTonWallet password:string anchor_public_key:bytes proof:tonWalletOwnershipProof = Ok;

//@description Returns exchange rates of currencies to USD
getCurrencyExchangeRates = CurrencyExchangeRates;

//@description Returns NFTs stored on the TON wallet of the user; can be used only if getOption("can_use_ton_wallet"). The result also includes NFTs of the user
//-that are put up for sale using a fixed-price sale contract
//@offset Offset of the first entry to return as received from the previous request; use an empty string to get the first chunk of results
//@limit The maximum number of NFTs to be returned; must be positive and can't be greater than 20
getTonWalletNfts offset:string limit:int32 = TonNfts;

//@description Returns names of upgraded gift collections whose NFTs can be used as background_nft_address in setTonWalletCardStickers; can be used only if getOption("can_use_ton_wallet")
getTonWalletCardBackgroundGiftCollectionNames = UpgradedGiftCollectionNames;

//@description Changes the list of stickers on the TON wallet card of the current user; can be used only if getOption("can_use_ton_wallet").
//-The whole list of stickers is replaced. The request can take up to 20 seconds to complete, so it must be called only on an explicit user action.
//-Stickers are removed automatically if the corresponding NFT leaves the wallet or the wallet is replaced. Returns the updated card
//@stickers The new list of stickers; pass an empty list to remove all stickers. Up to 10 stickers can be added. Each NFT can be used only once
//@background_nft_address Address of the NFT from the new list of stickers, whose colors will be used for the card background; pass an empty string to use the default background.
//-The NFT must correspond to an upgraded gift with can_be_ton_wallet_card_background == true
setTonWalletCardStickers stickers:vector<inputTonWalletCardSticker> background_nft_address:string = TonWalletCard;

//@description Returns information about staking of TON Grams from the TON wallet of the current user; can be used only if getOption("can_use_ton_wallet_staking").
//-The information may be up to 2 minutes old. The method must be called again 3-5 seconds after a staking transaction is sent
getTonWalletStakingInfo = TonWalletStakingInfo;

//@description Returns a transaction for staking of TON Grams from the TON wallet of the current user; can be used only if getOption("can_use_ton_wallet_staking").
//-The staked amount is 1000000000 less than the amount attached to the transaction; the rest will be returned to the wallet
//@amount The amount to be attached to the transaction, in the smallest units of TON Grams; must be greater than 1000000000. Ignored if stake_all is true
//@stake_all Pass true to stake the whole balance of the wallet except the amount reserved for a future withdrawal
getTonWalletStakeTransaction amount:int64 stake_all:Bool = TonWalletStakingTransaction;

//@description Returns a transaction for withdrawal of staked TON Grams to the TON wallet of the current user; can be used only if getOption("can_use_ton_wallet_staking").
//-The withdrawn TON Grams are either received immediately or added to tonWalletStakingInfo.pending_amount and received automatically after the end of the current staking round
//@amount The amount to withdraw, in the smallest units of TON Grams. Ignored if withdraw_all is true
//@withdraw_all Pass true to withdraw all staked TON Grams
getTonWalletUnstakeTransaction amount:int64 withdraw_all:Bool = TonWalletStakingTransaction;


//@description Returns active TON Connect sessions; can be used only if getOption("can_use_ton_wallet")
getTonConnectSessions = TonConnectSessions;

//@description Creates a TON Connect session; can be used only if getOption("can_use_ton_wallet")
//@dapp_client_id Hex-encoded public X25519 key of the dApp
//@manifest_url URL of the manifest of the dApp
createTonConnectSession dapp_client_id:string manifest_url:string = TonConnectSession;

//@description Sets wallet_client_id for a pending TON Connect session. Then, sendTonConnectSessionConnectResult must be used to accept or reject the session.
//-If the session was created for an OAuth request, then acceptOauthRequest must be used instead
//@session_id Unique identifier of the session
//@wallet_client_id Hex-encoded public X25519 key of the current user's application calculated from the TON wallet private key and session parameters
setTonConnectSessionWalletClientId session_id:int64 wallet_client_id:string = TonConnectChallenge;

//@description Accepts or rejects a TON Connect session
//@session_id Unique identifier of the session
//@challenge_answer Answer to the challenge received from setTonConnectSessionWalletClientId
//@is_error Pass true to reject the request; pass false to accept it
//@body Body of the result
//@trace_id Identifier to trace the connection request
sendTonConnectSessionConnectResult session_id:int64 challenge_answer:bytes is_error:Bool body:bytes trace_id:string = Ok;

//@description Returns pending requests in a TON Connect session @session_id Unique identifier of the session
getTonConnectSessionPendingRequests session_id:int64 = TonConnectRequests;

//@description Returns pending requests with a dApp through TON Connect @dapp_client_id Hex-encoded public X25519 key of the dApp
getTonConnectDAppPendingRequests dapp_client_id:string = TonConnectRequests;

//@description Claims a request received through TON Connect for processing on this device
//@session_id Unique identifier of the TON Connect session
//@message_id Identifier of the message with the request
//@dapp_request_id Identifier of the request assigned by the dApp
//@is_rejected Pass true to reject the request
claimTonConnectRequest session_id:int64 message_id:int53 dapp_request_id:string is_rejected:Bool = Ok;

//@description Sends an answer for a request received through TON Connect
//@session_id Unique identifier of the TON Connect session
//@message_id Identifier of the message with the request
//@trace_id Identifier to trace the request
//@body Body of the response
answerTonConnectRequest session_id:int64 message_id:int53 trace_id:string body:bytes = Ok;

//@description Returns the next event identifier for the given TON Connect session @session_id Unique identifier of the TON Connect session
getTonConnectSessionNextEventId session_id:int64 = TonConnectSessionEventId;

//@description Closes a TON Connect session
//@session_id Unique identifier of the TON Connect session to close
//@body Encrypted body of the disconnect event; may be empty if the session has already been closed. Use getTonConnectSessionNextEventId to get the event identifier for the event
disconnectTonConnectSession session_id:int64 body:bytes = Ok;


//@description Returns available on-ramp providers @cryptocurrency Pass a cryptocurrency to receive only providers that support it; pass an empty string to receive all providers
getOnRampProviders cryptocurrency:string = OnRampProviders;

//@description Returns the list of fiat currencies supported by an on-ramp provider for the given cryptocurrency
//@provider_id Unique identifier of the on-ramp provider; only for providers that support base currencies
//@cryptocurrency The cryptocurrency that will be bought
getOnRampProviderBaseCurrencies provider_id:string cryptocurrency:string = Currencies;

//@description Returns the available on-ramp payment methods based on the current user location
//@provider_id Unique identifier of the on-ramp provider
//@cryptocurrency The cryptocurrency that will be bought
//@base_currency ISO 4217 currency code of the currency that will be used for the purchase; pass an empty string if unknown
getOnRampPaymentAvailability provider_id:string cryptocurrency:string base_currency:string = OnRampPaymentAvailability;

//@description Returns the limits for an on-ramp payment; only for providers that support limits retrieval
//@provider_id Unique identifier of the on-ramp provider
//@cryptocurrency The cryptocurrency that will be bought
//@base_currency ISO 4217 currency code of the currency that will be used for the purchase
//@payment_method_name Name of the chosen payment method; pass an empty string if none
getOnRampPaymentLimits provider_id:string cryptocurrency:string base_currency:string payment_method_name:string = OnRampPaymentLimits;

//@description Returns a quote for an on-ramp payment; only for providers that support quote retrieval
//@provider_id Unique identifier of the on-ramp provider
//@cryptocurrency The cryptocurrency that will be bought
//@base_currency ISO 4217 currency code of the currency that will be used for the purchase
//@cryptocurrency_amount The amount of the cryptocurrency to buy; pass an empty string if the user selected base_currency_amount
//@base_currency_amount The amount of the base currency to spend; pass an empty string if the user selected cryptocurrency_amount
//@payment_method_name Name of the chosen payment method; pass an empty string if none
getOnRampPaymentQuote provider_id:string cryptocurrency:string base_currency:string cryptocurrency_amount:string base_currency_amount:string payment_method_name:string = OnRampPaymentQuote;

//@description Creates a session for an on-ramp payment
//@provider_id Unique identifier of the on-ramp provider
//@cryptocurrency The cryptocurrency that will be bought
//@address Address to which the cryptocurrency will be sent
//@payment_method_name Name of the chosen payment method; pass an empty string if none
//@base_currency ISO 4217 currency code of the currency that will be used for the purchase; pass an empty string if unknown
//@cryptocurrency_amount The amount of the cryptocurrency to buy; pass an empty string if the user selected base_currency_amount
//@base_currency_amount The amount of the base currency to spend; pass an empty string if the user selected cryptocurrency_amount
//@memo Memo for the query; pass an empty string if none
//@theme Preferred theme for the WebView; pass "light" for a light theme, "dark" for a dark theme, or leave empty for a default theme
//@success_return_url The URL opened on successful payment; pass an empty string if none
//@fail_return_url The URL opened on failed payment; pass an empty string if none
createOnRampPaymentSession provider_id:string cryptocurrency:string address:string payment_method_name:string base_currency:string cryptocurrency_amount:string base_currency_amount:string memo:string theme:string success_return_url:string fail_return_url:string = OnRampPaymentSession;

//@description Sends a request to the TON Center API and returns its response in JSON format
//@endpoint The path of the requested endpoint. See https://toncenter.com/api/v3/index.html for the list of supported endpoints
//@type Type of the request
sendTonCenterApiRequest endpoint:string type:TonCenterApiRequestType = Text;

//@description Returns a URL for the TON Center Streaming API
getTonCenterStreamingApiUrl = TonCenterStreamingApiUrl;


//@description Returns detailed Telegram Star revenue statistics
//@owner_id Identifier of the owner of the Telegram Stars;
//-can be an identifier of the current user, an owned bot, or a supergroup or a channel chat with supergroupFullInfo.can_get_star_revenue_statistics == true
//@is_dark Pass true if a dark theme is used by the application
getStarRevenueStatistics owner_id:MessageSender is_dark:Bool = StarRevenueStatistics;

//@description Returns a URL for Telegram Star withdrawal
//@owner_id Identifier of the owner of the Telegram Stars; can be an identifier of the current user, an owned bot, or an owned supergroup or channel chat
//@star_count The number of Telegram Stars to withdraw; must be between getOption("star_withdrawal_count_min") and getOption("star_withdrawal_count_max")
//@password The 2-step verification password of the current user
getStarWithdrawalUrl owner_id:MessageSender star_count:int53 password:string = HttpUrl;

//@description Returns a URL for a Telegram Ad platform account that can be used to set up advertisements for the chat paid in the owned Telegram Stars
//@owner_id Identifier of the owner of the Telegram Stars; can be an identifier of an owned bot, or an identifier of an owned channel chat
getStarAdAccountUrl owner_id:MessageSender = HttpUrl;

//@description Returns detailed TON Gram revenue statistics of the current user @is_dark Pass true if a dark theme is used by the application
getGramRevenueStatistics is_dark:Bool = GramRevenueStatistics;

//@description Returns a URL for TON Gram withdrawal from the current user's account. The user must have at least 10 Grams to withdraw
//-and can withdraw up to 100000 Grams in one transaction
//@password The 2-step verification password of the current user
getGramWithdrawalUrl password:string = HttpUrl;

//@description Withdraws all available TON Grams of the current user directly to the TON wallet of the current user, which is created automatically if the user has no wallet yet.
//-The user must have a valid temporary password; see createTemporaryPassword. If the wallet is being created, then the request fails with the error "WALLET_CREATING" and must be repeated later.
//-The withdrawal is completed only after the transaction is confirmed on the TON blockchain
withdrawGrams = Ok;


//@description Returns detailed statistics about a chat. Currently, this method can be used only for supergroups and channels. Can be used only if supergroupFullInfo.can_get_statistics == true
//@chat_id Chat identifier
//@is_dark Pass true if a dark theme is used by the application
getChatStatistics chat_id:int53 is_dark:Bool = ChatStatistics;

//@description Returns detailed statistics about a message. Can be used only if messageProperties.can_get_statistics == true
//@chat_id Chat identifier
//@message_id Message identifier
//@is_dark Pass true if a dark theme is used by the application
getMessageStatistics chat_id:int53 message_id:int53 is_dark:Bool = MessageStatistics;

//@description Returns forwarded copies of a channel message to different public channels and public reposts as a story. Can be used only
//-if messageProperties.can_get_statistics == true. For optimal performance, the number of returned messages and stories is chosen by TDLib
//@chat_id Chat identifier of the message
//@message_id Message identifier
//@offset Offset of the first entry to return as received from the previous request; use an empty string to get the first chunk of results
//@limit The maximum number of messages and stories to be returned; must be positive and can't be greater than 100.
//-For optimal performance, the number of returned objects is chosen by TDLib and can be smaller than the specified limit
getMessagePublicForwards chat_id:int53 message_id:int53 offset:string limit:int32 = PublicForwards;

//@description Returns detailed statistics about a story. Can be used only if story.can_get_statistics == true
//@chat_id Chat identifier
//@story_id Story identifier
//@is_dark Pass true if a dark theme is used by the application
getStoryStatistics chat_id:int53 story_id:int32 is_dark:Bool = StoryStatistics;

//@description Loads an asynchronous or a zoomed-in statistical graph @chat_id Chat identifier @token The token for graph loading @x X-value for a zoomed-in graph or 0 otherwise
getStatisticalGraph chat_id:int53 token:string x:int53 = StatisticalGraph;


//@description Returns storage usage statistics. Can be called before authorization
//@chat_limit The maximum number of chats with the largest storage usage for which separate statistics need to be returned. All other chats will be grouped in entries with chat_id == 0.
//-If the chat info database is not used, the chat_limit is ignored and is always set to 0
getStorageStatistics chat_limit:int32 = StorageStatistics;

//@description Quickly returns approximate storage usage statistics. Can be called before authorization
getStorageStatisticsFast = StorageStatisticsFast;

//@description Returns database statistics
getDatabaseStatistics = DatabaseStatistics;

//@description Optimizes storage usage, i.e., deletes some files and returns new storage usage statistics. Secret thumbnails can't be deleted
//@size Limit on the total size of files after deletion, in bytes. Pass -1 to use the default limit
//@ttl Limit on the time that has passed since the last time a file was accessed (or creation time for some filesystems). Pass -1 to use the default limit
//@count Limit on the total number of files after deletion. Pass -1 to use the default limit
//@immunity_delay The amount of time after the creation of a file during which it can't be deleted, in seconds. Pass -1 to use the default value
//@file_types If non-empty, only files with the given types are considered. By default, all types except thumbnails, profile photos, stickers, and wallpapers are deleted
//@chat_ids If non-empty, only files from the given chats are considered. Use 0 as chat identifier to delete files not belonging to any chat (e.g., profile photos)
//@exclude_chat_ids If non-empty, files from the given chats are excluded. Use 0 as chat identifier to exclude all files not belonging to any chat (e.g., profile photos)
//@return_deleted_file_statistics Pass true if statistics about the files that were deleted must be returned instead of the whole storage usage statistics. Affects only returned statistics
//@chat_limit Same as in getStorageStatistics. Affects only returned statistics
optimizeStorage size:int53 ttl:int32 count:int32 immunity_delay:int32 file_types:vector<FileType> chat_ids:vector<int53> exclude_chat_ids:vector<int53> return_deleted_file_statistics:Bool chat_limit:int32 = StorageStatistics;


//@description Sets the current network type. Can be called before authorization.
//-Calling this method forces all network connections to reopen, mitigating the delay in switching between different networks,
//-so it must be called whenever the network is changed, even if the network type remains the same.
//-The network type is used to check whether the library can use the network at all and also for collecting detailed network data usage statistics
//@type The new network type; pass null to set the network type to networkTypeOther
setNetworkType type:NetworkType = Ok;

//@description Returns network data usage statistics. Can be called before authorization @only_current Pass true to get statistics only for the current library launch
getNetworkStatistics only_current:Bool = NetworkStatistics;

//@description Adds the specified data to data usage statistics. Can be called before authorization @entry The network statistics entry with the data to be added to statistics
addNetworkStatistics entry:NetworkStatisticsEntry = Ok;

//@description Resets all network data usage statistics to zero. Can be called before authorization
resetNetworkStatistics = Ok;

//@description Returns auto-download settings presets for the current user
getAutoDownloadSettingsPresets = AutoDownloadSettingsPresets;

//@description Sets auto-download settings @settings New user auto-download settings @type Type of the network for which the new settings are relevant
setAutoDownloadSettings settings:autoDownloadSettings type:NetworkType = Ok;

//@description Returns autosave settings for the current user
getAutosaveSettings = AutosaveSettings;

//@description Sets autosave settings for the given scope. The method is guaranteed to work only after at least one call to getAutosaveSettings
//@scope Autosave settings scope
//@settings New autosave settings for the scope; pass null to set autosave settings to default
setAutosaveSettings scope:AutosaveSettingsScope settings:scopeAutosaveSettings = Ok;

//@description Clears the list of all autosave settings exceptions. The method is guaranteed to work only after at least one call to getAutosaveSettings
clearAutosaveSettingsExceptions = Ok;


//@description Changes web browser settings
//@open_external_browser Pass true if links must be opened in an external browser by default
//@display_close_button Pass true if a close button must be shown in the in-app browser; for the Android app only
changeWebBrowserSettings open_external_browser:Bool display_close_button:Bool = Ok;

//@description Adds special handling for the opening of the specified URL
//@open_external_browser Pass true if the specified website must be opened in an external browser; pass false to open it in the in-app browser.
//-There can be at most 100 exceptions in each list of the exceptions
//@url URL of the website
addWebBrowserSettingsException open_external_browser:Bool url:string = Ok;

//@description Removes special handling for the opening of the specified URL @url URL of the website
removeWebBrowserSettingsException url:string = Ok;

//@description Removes special handling for the opening of all links
removeAllWebBrowserSettingsExceptions = Ok;


//@description Returns information about a bank card @bank_card_number The bank card number
getBankCardInfo bank_card_number:string = BankCardInfo;


//@description Returns one of the available Telegram Passport elements @type Telegram Passport element type @password The 2-step verification password of the current user
getPassportElement type:PassportElementType password:string = PassportElement;

//@description Returns all available Telegram Passport elements @password The 2-step verification password of the current user
getAllPassportElements password:string = PassportElements;

//@description Adds an element to the user's Telegram Passport.
//-May return an error with a message "PHONE_VERIFICATION_NEEDED" or "EMAIL_VERIFICATION_NEEDED" if the chosen phone number or the chosen email address must be verified first
//@element Input Telegram Passport element
//@password The 2-step verification password of the current user
setPassportElement element:InputPassportElement password:string = PassportElement;

//@description Deletes a Telegram Passport element @type Element type
deletePassportElement type:PassportElementType = Ok;

//@description Informs the user that some of the elements in their Telegram Passport contain errors; for bots only. The user will not be able to resend the elements until the errors are fixed
//@user_id User identifier
//@errors The errors
setPassportElementErrors user_id:int53 errors:vector<inputPassportElementError> = Ok;


//@description Returns an IETF language tag of the language preferred in the country, which must be used to fill native fields in Telegram Passport personal details.
//-Returns a 404 error if unknown
//@country_code A two-letter ISO 3166-1 alpha-2 country code
getPreferredCountryLanguage country_code:string = Text;


//@description Sends a code to verify an email address to be added to a user's Telegram Passport @email_address Email address
sendEmailAddressVerificationCode email_address:string = EmailAddressAuthenticationCodeInfo;

//@description Resends the code to verify an email address to be added to a user's Telegram Passport
resendEmailAddressVerificationCode = EmailAddressAuthenticationCodeInfo;

//@description Checks the email address verification code for Telegram Passport @code Verification code to check
checkEmailAddressVerificationCode code:string = Ok;


//@description Returns a Telegram Passport authorization form for sharing data with a service
//@bot_user_id User identifier of the service's bot
//@scope Telegram Passport element types requested by the service
//@public_key Service's public key
//@nonce Unique request identifier provided by the service
getPassportAuthorizationForm bot_user_id:int53 scope:string public_key:string nonce:string = PassportAuthorizationForm;

//@description Returns already available Telegram Passport elements suitable for completing a Telegram Passport authorization form. The result can be received only once for each authorization form
//@authorization_form_id Authorization form identifier
//@password The 2-step verification password of the current user
getPassportAuthorizationFormAvailableElements authorization_form_id:int32 password:string = PassportElementsWithErrors;

//@description Sends a Telegram Passport authorization form, effectively sharing data with the service.
//-This method must be called after getPassportAuthorizationFormAvailableElements if some previously available elements are going to be reused
//@authorization_form_id Authorization form identifier
//@types Types of Telegram Passport elements chosen by the user to complete the authorization form
sendPassportAuthorizationForm authorization_form_id:int32 types:vector<PassportElementType> = Ok;


//@description Informs the server about the number of pending bot updates if they haven't been processed for a long time; for bots only
//@pending_update_count The number of pending updates
//@error_message The last error message
setBotUpdatesStatus pending_update_count:int32 error_message:string = Ok;


//@description Uploads a file with a sticker; returns the uploaded file
//@user_id Sticker file owner; ignored for regular users
//@sticker_format Sticker format
//@sticker File to upload; must fit in a 512x512 square. For WEBP stickers, the file must be in WEBP or PNG format, which will be converted to WEBP server-side.
//-See https://core.telegram.org/animated_stickers#technical-requirements for technical requirements
uploadStickerFile user_id:int53 sticker_format:StickerFormat sticker:InputFile = File;

//@description Returns a suggested name for a new sticker set with a given title @title Sticker set title; 1-64 characters
getSuggestedStickerSetName title:string = Text;

//@description Checks whether a name can be used for a new sticker set @name Name to be checked
checkStickerSetName name:string = CheckStickerSetNameResult;

//@description Creates a new sticker set. Returns the newly created sticker set
//@user_id Sticker set owner; ignored for regular users
//@title Sticker set title; 1-64 characters
//@name Sticker set name. Can contain only English letters, digits, and underscores. Must end with *"_by_<bot username>"* (*<bot_username>* is case-insensitive) for bots; 0-64 characters.
//-If empty, then the name returned by getSuggestedStickerSetName will be used automatically
//@sticker_type Type of the stickers in the set
//@needs_repainting Pass true if stickers in the sticker set must be repainted; for custom emoji sticker sets only
//@stickers List of stickers to be added to the set; 1-200 stickers for custom emoji sticker sets, and 1-120 stickers otherwise.
//-For TGS stickers, uploadStickerFile must be used before the sticker is shown
//@source Source of the sticker set; may be empty if unknown
createNewStickerSet user_id:int53 title:string name:string sticker_type:StickerType needs_repainting:Bool stickers:vector<newSticker> source:string = StickerSet;

//@description Adds a new sticker to a set
//@user_id Sticker set owner; ignored for regular users
//@name Sticker set name. The sticker set must be owned by the current user, and contain fewer than 200 stickers for custom emoji sticker sets and fewer than 120 otherwise
//@sticker Sticker to add to the set
addStickerToSet user_id:int53 name:string sticker:newSticker = Ok;

//@description Replaces an existing sticker in a set. The function is equivalent to removeStickerFromSet, then addStickerToSet, then setStickerPositionInSet
//@user_id Sticker set owner; ignored for regular users
//@name Sticker set name. The sticker set must be owned by the current user
//@old_sticker Sticker to remove from the set
//@new_sticker Sticker to add to the set
replaceStickerInSet user_id:int53 name:string old_sticker:InputFile new_sticker:newSticker = Ok;

//@description Sets a sticker set thumbnail
//@user_id Sticker set owner; ignored for regular users
//@name Sticker set name. The sticker set must be owned by the current user
//@thumbnail Thumbnail to set; pass null to remove the sticker set thumbnail
//@format Format of the thumbnail; pass null if the thumbnail is removed
setStickerSetThumbnail user_id:int53 name:string thumbnail:InputFile format:StickerFormat = Ok;

//@description Sets a custom emoji sticker set thumbnail
//@name Sticker set name. The sticker set must be owned by the current user
//@custom_emoji_id Identifier of the custom emoji from the sticker set that will be set as sticker set thumbnail; pass 0 to remove the sticker set thumbnail
setCustomEmojiStickerSetThumbnail name:string custom_emoji_id:int64 = Ok;

//@description Sets a sticker set title @name Sticker set name. The sticker set must be owned by the current user @title New sticker set title
setStickerSetTitle name:string title:string = Ok;

//@description Completely deletes a sticker set @name Sticker set name. The sticker set must be owned by the current user
deleteStickerSet name:string = Ok;

//@description Changes the position of a sticker in the set to which it belongs. The sticker set must be owned by the current user
//@sticker Sticker
//@position New position of the sticker in the set; 0-based
setStickerPositionInSet sticker:InputFile position:int32 = Ok;

//@description Removes a sticker from the set to which it belongs. The sticker set must be owned by the current user @sticker Sticker to remove from the set
removeStickerFromSet sticker:InputFile = Ok;

//@description Changes the list of emojis corresponding to a sticker. The sticker must belong to a regular or custom emoji sticker set that is owned by the current user
//@sticker Sticker
//@emojis New string with 1-20 emoji corresponding to the sticker
setStickerEmojis sticker:InputFile emojis:string = Ok;

//@description Changes the list of keywords of a sticker. The sticker must belong to a regular or custom emoji sticker set that is owned by the current user
//@sticker Sticker
//@keywords List of up to 20 keywords with a total length of up to 64 characters, which can be used to find the sticker
setStickerKeywords sticker:InputFile keywords:vector<string> = Ok;

//@description Changes the mask position of a mask sticker. The sticker must belong to a mask sticker set that is owned by the current user
//@sticker Sticker
//@mask_position Position where the mask is placed; pass null to remove the mask position
setStickerMaskPosition sticker:InputFile mask_position:maskPosition = Ok;

//@description Returns sticker sets owned by the current user
//@offset_sticker_set_id Identifier of the sticker set from which to return owned sticker sets; use 0 to get results from the beginning
//@limit The maximum number of sticker sets to be returned; must be positive and can't be greater than 100.
//-For optimal performance, the number of returned objects is chosen by TDLib and can be smaller than the specified limit
getOwnedStickerSets offset_sticker_set_id:int64 limit:int32 = StickerSets;


//@description Returns information about a file with a map thumbnail in PNG format. Only map thumbnail files with a size of less than 1 MB can be downloaded
//@location Location of the map center
//@zoom Map zoom level; 13-20
//@width Map width in pixels before applying scale; 16-1024
//@height Map height in pixels before applying scale; 16-1024
//@scale Map scale; 1-3
//@chat_id Identifier of a chat in which the thumbnail will be shown. Use 0 if unknown
getMapThumbnailFile location:location zoom:int32 width:int32 height:int32 scale:int32 chat_id:int53 = File;


//@description Returns information about a limit increased for Premium users. Returns a 404 error if the limit is unknown @limit_type Type of the limit
getPremiumLimit limit_type:PremiumLimitType = PremiumLimit;

//@description Returns information about features available to Premium users @source Source of the request; pass null if the method is called from some non-standard source
getPremiumFeatures source:PremiumSource = PremiumFeatures;

//@description Returns examples of premium stickers for demonstration purposes
getPremiumStickerExamples = Stickers;

//@description Returns the sticker to be used as representation of the Telegram Premium subscription @month_count Number of months the Telegram Premium subscription will be active
getPremiumInfoSticker month_count:int32 = Sticker;

//@description Informs TDLib that the user viewed detailed information about a Premium feature on the Premium features screen @feature The viewed premium feature
viewPremiumFeature feature:PremiumFeature = Ok;

//@description Informs TDLib that the user clicked the Premium subscription button on the Premium features screen
clickPremiumSubscriptionButton = Ok;

//@description Returns the state of the Telegram Premium subscription and promotion videos for Premium features
getPremiumState = PremiumState;

//@description Returns available options for gifting Telegram Premium to a user
getPremiumGiftPaymentOptions = PremiumGiftPaymentOptions;

//@description Returns available options for creating a Telegram Premium giveaway or manual distribution of Telegram Premium among chat members
//@boosted_chat_id Identifier of the supergroup or channel chat that will be automatically boosted by receivers of the gift codes and that is administered by the user
getPremiumGiveawayPaymentOptions boosted_chat_id:int53 = PremiumGiveawayPaymentOptions;

//@description Returns information about a Telegram Premium gift code @code The code to check
checkPremiumGiftCode code:string = PremiumGiftCodeInfo;

//@description Applies a Telegram Premium gift code @code The code to apply
applyPremiumGiftCode code:string = Ok;

//@description Allows buying a Telegram Premium subscription for another user with payment in Telegram Stars; for bots only
//@user_id Identifier of the user who will receive Telegram Premium
//@star_count The number of Telegram Stars to pay for a subscription
//@month_count Number of months the Telegram Premium subscription will be active for the user
//@text Text to show to the user receiving Telegram Premium; 0-getOption("gift_text_length_max") characters.
//-Only Bold, Italic, Underline, Strikethrough, Spoiler, CustomEmoji, and DateTime entities are allowed
giftPremiumWithStars user_id:int53 star_count:int53 month_count:int32 text:formattedText = Ok;

//@description Launches a prepaid giveaway
//@giveaway_id Unique identifier of the prepaid giveaway
//@parameters Giveaway parameters
//@winner_count The number of users to receive a giveaway prize
//@star_count The number of Telegram Stars to be distributed through the giveaway; pass 0 for Telegram Premium giveaways
launchPrepaidGiveaway giveaway_id:int64 parameters:giveawayParameters winner_count:int32 star_count:int53 = Ok;

//@description Returns information about a giveaway
//@chat_id Identifier of the channel chat that started the giveaway
//@message_id Identifier of the giveaway or a giveaway winners message in the chat
getGiveawayInfo chat_id:int53 message_id:int53 = GiveawayInfo;

//@description Returns available options for Telegram Stars purchase
getStarPaymentOptions = StarPaymentOptions;

//@description Returns available options for Telegram Stars gifting @user_id Identifier of the user who will receive Telegram Stars; pass 0 to get options for an unspecified user
getStarGiftPaymentOptions user_id:int53 = StarPaymentOptions;

//@description Returns available options for Telegram Star giveaway creation
getStarGiveawayPaymentOptions = StarGiveawayPaymentOptions;

//@description Returns the list of Telegram Star transactions for the specified owner
//@owner_id Identifier of the owner of the Telegram Stars; can be the identifier of the current user, an identifier of an owned bot,
//-or an identifier of a supergroup or a channel chat with supergroupFullInfo.can_get_star_revenue_statistics == true
//@subscription_id If non-empty, only transactions related to the Star Subscription will be returned
//@direction Direction of the transactions to receive; pass null to get all transactions
//@offset Offset of the first transaction to return as received from the previous request; use an empty string to get the first chunk of results
//@limit The maximum number of transactions to return
getStarTransactions owner_id:MessageSender subscription_id:string direction:TransactionDirection offset:string limit:int32 = StarTransactions;

//@description Returns the list of Telegram Star subscriptions for the current user
//@only_expiring Pass true to receive only expiring subscriptions for which there aren't enough Telegram Stars to extend
//@offset Offset of the first subscription to return as received from the previous request; use an empty string to get the first chunk of results
getStarSubscriptions only_expiring:Bool offset:string = StarSubscriptions;

//@description Checks whether an in-store purchase is possible. Must be called before any in-store purchase. For official applications only @purpose Transaction purpose
canPurchaseFromStore purpose:StorePaymentPurpose = Ok;

//@description Informs the server about an in-store purchase. For official applications only @transaction Information about the transaction @purpose Transaction purpose
assignStoreTransaction transaction:StoreTransaction purpose:StorePaymentPurpose = Ok;

//@description Cancels or re-enables a Telegram Star subscription
//@subscription_id Identifier of the subscription to change
//@is_canceled New value of is_canceled
editStarSubscription subscription_id:string is_canceled:Bool = Ok;

//@description Cancels or re-enables a Telegram Star subscription for a user; for bots only
//@user_id User identifier
//@telegram_payment_charge_id Telegram payment identifier of the subscription
//@is_canceled Pass true to cancel the subscription; pass false to allow the user to enable it
editUserStarSubscription user_id:int53 telegram_payment_charge_id:string is_canceled:Bool = Ok;

//@description Reuses an active Telegram Star subscription to a channel chat and joins the chat again @subscription_id Identifier of the subscription
reuseStarSubscription subscription_id:string = Ok;


//@description Changes the affiliate program for a bot
//@chat_id Identifier of the chat with an owned bot for which the affiliate program is changed
//@parameters Parameters of the affiliate program; pass null to close the currently active program. If there is an active program, then commission and program duration can only be increased.
//-If the active program is scheduled to be closed, then it can't be changed anymore
setChatAffiliateProgram chat_id:int53 parameters:affiliateProgramParameters = Ok;

//@description Searches for a chat with an affiliate program. Returns the chat if found and the program is active
//@username Username of the chat
//@referrer The referrer from an internalLinkTypeChatAffiliateProgram link
searchChatAffiliateProgram username:string referrer:string = Chat;

//@description Searches for affiliate programs that can be connected to the given affiliate
//@affiliate The affiliate for which affiliate programs are searched
//@sort_order Sort order for the results
//@offset Offset of the first affiliate program to return as received from the previous request; use an empty string to get the first chunk of results
//@limit The maximum number of affiliate programs to return
searchAffiliatePrograms affiliate:AffiliateType sort_order:AffiliateProgramSortOrder offset:string limit:int32 = FoundAffiliatePrograms;

//@description Connects an affiliate program to the given affiliate. Returns information about the connected affiliate program
//@affiliate The affiliate to which the affiliate program will be connected
//@bot_user_id Identifier of the bot whose affiliate program is connected
connectAffiliateProgram affiliate:AffiliateType bot_user_id:int53 = ConnectedAffiliateProgram;

//@description Disconnects an affiliate program from the given affiliate and immediately deactivates its referral link. Returns updated information about the disconnected affiliate program
//@affiliate The affiliate to which the affiliate program is connected
//@url The referral link of the affiliate program
disconnectAffiliateProgram affiliate:AffiliateType url:string = ConnectedAffiliateProgram;

//@description Returns an affiliate program that was connected to the given affiliate by the identifier of the bot that created the program
//@affiliate The affiliate to which the affiliate program is connected
//@bot_user_id Identifier of the bot that created the program
getConnectedAffiliateProgram affiliate:AffiliateType bot_user_id:int53 = ConnectedAffiliateProgram;

//@description Returns affiliate programs that were connected to the given affiliate
//@affiliate The affiliate to which the affiliate programs were connected
//@offset Offset of the first affiliate program to return as received from the previous request; use an empty string to get the first chunk of results
//@limit The maximum number of affiliate programs to return
getConnectedAffiliatePrograms affiliate:AffiliateType offset:string limit:int32 = ConnectedAffiliatePrograms;


//@description Returns information about features available to Business users
//@source Source of the request; pass null if the method is called from settings or some non-standard source
getBusinessFeatures source:BusinessFeature = BusinessFeatures;


//@description Accepts Telegram terms of service @terms_of_service_id Terms of service identifier
acceptTermsOfService terms_of_service_id:string = Ok;


//@description Searches for the specified query by word prefixes in the provided strings. Returns 0-based positions of strings that matched. Can be called synchronously
//@strings The strings to search in for the query
//@query Query to search for
//@limit The maximum number of objects to return
//@return_none_for_empty_query Pass true to receive no results for an empty query
searchStringsByPrefix strings:vector<string> query:string limit:int32 return_none_for_empty_query:Bool = FoundPositions;


//@description Sends a custom request; for bots only @method The method name @parameters JSON-serialized method parameters
sendCustomRequest method:string parameters:string = CustomRequestResult;

//@description Answers a custom query; for bots only @custom_query_id Identifier of a custom query @data JSON-serialized answer to the query
answerCustomQuery custom_query_id:int64 data:string = Ok;


//@description Succeeds after a specified amount of time has passed. Can be called before initialization @seconds Number of seconds before the function returns
setAlarm seconds:double = Ok;


//@description Returns information about existing countries. Can be called before authorization
getCountries = Countries;

//@description Returns information about an existing country. Can be called before authorization @country_code A two-letter ISO 3166-1 alpha-2 country code
getCountry country_code:string = CountryInfo;

//@description Uses the current IP address to find the current country. Returns a two-letter ISO 3166-1 alpha-2 country code. Can be called before authorization
getCountryCode = Text;

//@description Returns information about a phone number by its prefix. Can be called before authorization @phone_number_prefix The phone number prefix
getPhoneNumberInfo phone_number_prefix:string = PhoneNumberInfo;

//@description Returns information about a phone number by its prefix synchronously. getCountries must be called at least once after changing
//-localization to the specified language if properly localized country information is expected. Can be called synchronously
//@language_code A two-letter ISO 639-1 language code for country information localization
//@phone_number_prefix The phone number prefix
getPhoneNumberInfoSync language_code:string phone_number_prefix:string = PhoneNumberInfo;


//@description Returns information about a given collectible item that was purchased at https://fragment.com
//@type Type of the collectible item. The item must be used by a user and must be visible to the current user
getCollectibleItemInfo type:CollectibleItemType = CollectibleItemInfo;


//@description Returns information about a tg:// deep link. Use "tg://need_update_for_some_feature" or "tg:some_unsupported_feature" for testing.
//-Returns a 404 error for unknown links. Can be called before authorization
//@link The link
getDeepLinkInfo link:string = DeepLinkInfo;


//@description Dismisses a received web token without consumption; for official Telegram apps only @token The token to dismiss
dismissWebToken token:string = Ok;


//@description Returns the application config provided by the server. Can be called before authorization
getApplicationConfig = JsonValue;

//@description Saves an application log event on the server. Can be called before authorization
//@type Event type
//@chat_id Optional chat identifier associated with the event
//@data The log event data
saveApplicationLogEvent type:string chat_id:int53 data:JsonValue = Ok;

//@description Returns the link for downloading the official Telegram application to be used when the current user invites friends to Telegram
getApplicationDownloadLink = HttpUrl;


//@description Adds a proxy server for network requests. Can be called before authorization
//@proxy The proxy to add
//@enable Pass true to immediately enable the proxy
//@comment Comment to set for the proxy
addProxy proxy:proxy enable:Bool comment:string = AddedProxy;

//@description Edits an existing proxy server for network requests. Can be called before authorization
//@proxy_id Proxy identifier
//@proxy The new information about the proxy
//@enable Pass true to immediately enable the proxy
//@comment New comment for the proxy
editProxy proxy_id:int32 proxy:proxy enable:Bool comment:string = AddedProxy;

//@description Enables a proxy. Only one proxy can be enabled at a time. Can be called before authorization @proxy_id Proxy identifier
enableProxy proxy_id:int32 = Ok;

//@description Disables the currently enabled proxy. Can be called before authorization
disableProxy = Ok;

//@description Removes a proxy server. Can be called before authorization @proxy_id Proxy identifier
removeProxy proxy_id:int32 = Ok;

//@description Returns the list of proxies that are currently set up. Can be called before authorization
getProxies = AddedProxies;

//@description Computes the time needed to receive a response from a Telegram server through a proxy. Can be called before authorization
//@proxy The proxy to test; pass null to ping a Telegram server without a proxy
pingProxy proxy:proxy = Seconds;

//@description Passes a message, which the page of a web proxy carrier passed to postMessage of the bridge object, to TDLib. Must be called in the order in which the messages were passed.
//-Can be called before authorization
//@carrier_id Identifier of the carrier
//@message The received message
processWebProxyCarrierMessage carrier_id:int32 message:WebProxyCarrierMessage = Ok;

//@description Reports that a web proxy carrier failed. TDLib closes the carrier and decides whether and when to request a new one. Can be called before authorization
//@carrier_id Identifier of the carrier
//@error The error
reportWebProxyCarrierError carrier_id:int32 error:WebProxyCarrierError = Ok;


//@description Sets a new log stream for internal logging of TDLib. Can be called synchronously @log_stream New log stream
setLogStream log_stream:LogStream = Ok;

//@description Returns information about the currently used log stream for internal logging of TDLib. Can be called synchronously
getLogStream = LogStream;

//@description Sets the verbosity level of the internal logging of TDLib. Can be called synchronously
//@new_verbosity_level New value of the verbosity level for logging. Value 0 corresponds to fatal errors, value 1 corresponds to errors, value 2 corresponds to warnings and debug warnings,
//-value 3 corresponds to informational, value 4 corresponds to debug, value 5 corresponds to verbose debug, a value greater than 5 and up to 1023 can be used to enable even more logging
setLogVerbosityLevel new_verbosity_level:int32 = Ok;

//@description Returns the current verbosity level of the internal logging of TDLib. Can be called synchronously
getLogVerbosityLevel = LogVerbosityLevel;

//@description Returns the list of available TDLib internal log tags, for example, ["actor", "binlog", "connections", "notifications", "proxy"]. Can be called synchronously
getLogTags = LogTags;

//@description Sets the verbosity level for a specified TDLib internal log tag. Can be called synchronously
//@tag Logging tag for which to change the verbosity level
//@new_verbosity_level New verbosity level; 1-1024
setLogTagVerbosityLevel tag:string new_verbosity_level:int32 = Ok;

//@description Returns the current verbosity level for a specified TDLib internal log tag. Can be called synchronously @tag Logging tag for which to change the verbosity level
getLogTagVerbosityLevel tag:string = LogVerbosityLevel;

//@description Adds a message to the TDLib internal log. Can be called synchronously
//@verbosity_level The minimum verbosity level needed for the message to be logged; 0-1023
//@text Text of a message to log
addLogMessage verbosity_level:int32 text:string = Ok;


//@description Returns support information for the given user; for Telegram support only @user_id User identifier
getUserSupportInfo user_id:int53 = UserSupportInfo;

//@description Sets support information for the given user; for Telegram support only @user_id User identifier @message New information message
setUserSupportInfo user_id:int53 message:formattedText = UserSupportInfo;

//@description Returns the localized name of the Telegram support user; for Telegram support only
getSupportName = Text;


//@description Does nothing; for testing only. This is an offline method. Can be called before authorization
testCallEmpty = Ok;

//@description Returns the received string; for testing only. This is an offline method. Can be called before authorization @x String to return
testCallString x:string = TestString;

//@description Returns the received bytes; for testing only. This is an offline method. Can be called before authorization @x Bytes to return
testCallBytes x:bytes = TestBytes;

//@description Returns the received vector of numbers; for testing only. This is an offline method. Can be called before authorization @x Vector of numbers to return
testCallVectorInt x:vector<int32> = TestVectorInt;

//@description Returns the received vector of objects containing a number; for testing only. This is an offline method. Can be called before authorization
//@x Vector of objects to return
testCallVectorIntObject x:vector<testInt> = TestVectorIntObject;

//@description Returns the received vector of strings; for testing only. This is an offline method. Can be called before authorization @x Vector of strings to return
testCallVectorString x:vector<string> = TestVectorString;

//@description Returns the received vector of objects containing a string; for testing only. This is an offline method. Can be called before authorization
//@x Vector of objects to return
testCallVectorStringObject x:vector<testString> = TestVectorStringObject;

//@description Returns the squared received number; for testing only. This is an offline method. Can be called before authorization @x Number to square
testSquareInt x:int32 = TestInt;

//@description Sends a simple network request to the Telegram servers; for testing only. Can be called before authorization
testNetwork = Ok;

//@description Sends a simple network request to the Telegram servers via a proxy; for testing only. Can be called before authorization
//@proxy The proxy to test
//@dc_id Identifier of a datacenter with which to test the connection
//@timeout The maximum overall timeout for the request
testProxy proxy:proxy dc_id:int32 timeout:double = Ok;

//@description Forces an updates.getDifference call to the Telegram servers; for testing only
testGetDifference = Ok;

//@description Does nothing and ensures that the Update object is used; for testing only. This is an offline method. Can be called before authorization
testUseUpdate = Update;

//@description Returns the specified error and ensures that the Error object is used; for testing only. Can be called synchronously @error The error to be returned
testReturnError error:error = Error;
