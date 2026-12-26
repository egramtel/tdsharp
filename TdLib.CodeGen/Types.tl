double ? = Double;
string ? = String;

int32 = Int32;
int53 = Int53;
int64 = Int64;
bytes = Bytes;

boolFalse = Bool;
boolTrue = Bool;

vector {t:Type} # [ t ] = Vector t;


//@description An object of this type can be returned on every function call, in case of an error
//@code Error code; subject to future changes. If the error code is 406, the error message must not be processed in any way and must not be displayed to the user
//@message Error message; subject to future changes
error code:int32 message:string = Error;


//@description An object of this type is returned on a successful function call for certain functions
ok = Ok;


//@class AuthenticationCodeType @description Provides information about the method by which an authentication code is delivered to the user

//@description A digit-only authentication code is delivered via a private Telegram message, which can be viewed from another active session
//@length Length of the code
authenticationCodeTypeTelegramMessage length:int32 = AuthenticationCodeType;

//@description A digit-only authentication code is delivered via an SMS message to the specified phone number; unofficial applications may not receive this type of code
//@length Length of the code
authenticationCodeTypeSms length:int32 = AuthenticationCodeType;

//@description An authentication code is a word delivered via an SMS message to the specified phone number; unofficial applications may not receive this type of code
//@first_letter The first letters of the word if known
authenticationCodeTypeSmsWord first_letter:string = AuthenticationCodeType;

//@description An authentication code is a phrase of multiple words delivered via an SMS message to the specified phone number; unofficial applications may not receive this type of code
//@first_word The first word of the phrase if known
authenticationCodeTypeSmsPhrase first_word:string = AuthenticationCodeType;

//@description A digit-only authentication code is delivered via a phone call to the specified phone number
//@length Length of the code
authenticationCodeTypeCall length:int32 = AuthenticationCodeType;

//@description An authentication code is delivered by an immediately canceled call to the specified phone number. The phone number that calls is the code that must be entered automatically
//@pattern Pattern of the phone number from which the call will be made
authenticationCodeTypeFlashCall pattern:string = AuthenticationCodeType;

//@description An authentication code is delivered by an immediately canceled call to the specified phone number.
//-The last digits of the phone number that calls are the code that must be entered manually by the user
//@phone_number_prefix Prefix of the phone number from which the call will be made
//@length Number of digits in the code, excluding the prefix
authenticationCodeTypeMissedCall phone_number_prefix:string length:int32 = AuthenticationCodeType;

//@description A digit-only authentication code is delivered to https://fragment.com. The user must be logged in there via a wallet owning the phone number's NFT
//@url URL to open to receive the code
//@length Length of the code
authenticationCodeTypeFragment url:string length:int32 = AuthenticationCodeType;

//@description A digit-only authentication code is delivered via Firebase Authentication to the official Android application
//@device_verification_parameters Parameters to be used for device verification
//@length Length of the code
authenticationCodeTypeFirebaseAndroid device_verification_parameters:FirebaseDeviceVerificationParameters length:int32 = AuthenticationCodeType;

//@description A digit-only authentication code is delivered via Firebase Authentication to the official iOS application
//@receipt Receipt of successful application token validation to compare with the receipt from a push notification
//@push_timeout Time after which the next authentication method is expected to be used if the verification push notification isn't received, in seconds
//@length Length of the code
authenticationCodeTypeFirebaseIos receipt:string push_timeout:int32 length:int32 = AuthenticationCodeType;


//@description Information about the authentication code that was sent
//@phone_number A phone number that is being authenticated
//@type The way the code was sent to the user
//@next_type The way the next code will be sent to the user; may be null
//@timeout Timeout before the code can be re-sent, in seconds
authenticationCodeInfo phone_number:string type:AuthenticationCodeType next_type:AuthenticationCodeType timeout:int32 = AuthenticationCodeInfo;

//@description Information about the email address authentication code that was sent
//@email_address_pattern Pattern of the email address to which an authentication code was sent
//@length Length of the code; 0 if unknown
emailAddressAuthenticationCodeInfo email_address_pattern:string length:int32 = EmailAddressAuthenticationCodeInfo;


//@class EmailAddressAuthentication @description Contains authentication data for an email address

//@description An authentication code delivered to a user's email address @code The code
emailAddressAuthenticationCode code:string = EmailAddressAuthentication;

//@description An authentication token received through Apple ID @token The token
emailAddressAuthenticationAppleId token:string = EmailAddressAuthentication;

//@description An authentication token received through Google ID @token The token
emailAddressAuthenticationGoogleId token:string = EmailAddressAuthentication;


//@class EmailAddressResetState @description Describes reset state of an email address

//@description The email address can be reset after the given period. Call resetAuthenticationEmailAddress to reset it and allow the user to authorize with a code sent to the user's phone number
//@wait_period Time required to wait before the email address can be reset; 0 if the user is subscribed to Telegram Premium
emailAddressResetStateAvailable wait_period:int32 = EmailAddressResetState;

//@description Email address reset has already been requested. Call resetAuthenticationEmailAddress to check whether immediate reset is possible
//@reset_in Time left before the email address will be reset, in seconds. updateAuthorizationState is not sent when this field changes
emailAddressResetStatePending reset_in:int32 = EmailAddressResetState;


//@description Represents a part of the text that needs to be formatted in some unusual way
//@offset Offset of the entity, in UTF-16 code units
//@length Length of the entity, in UTF-16 code units
//@type Type of the entity
textEntity offset:int32 length:int32 type:TextEntityType = TextEntity;

//@description Contains a list of text entities @entities List of text entities
textEntities entities:vector<textEntity> = TextEntities;

//@description Describes a part of a text
//@offset Offset of the part, in UTF-16 code units
//@length Length of the part, in UTF-16 code units
textRange offset:int32 length:int32 = TextRange;

//@description Contains a list of text parts @ranges List of text parts
textRanges ranges:vector<textRange> = TextRanges;

//@description A text with some entities @text The text @entities Entities contained in the text. Entities can be nested, but must not mutually intersect with each other.
//-Pre, Code, PreCode, and DateTime entities can't contain other entities. BlockQuote entities can't contain other BlockQuote entities.
//-Bold, Italic, Underline, Strikethrough, and Spoiler entities can contain and can be part of any other entities.
//-All other entities can't contain each other
formattedText text:string entities:vector<textEntity> = FormattedText;

//@description Describes a message with rich formatting
//@blocks Content of the message
//@is_rtl True, if the message must be shown from right to left
//@is_full True, if the object contains the full message. Otherwise, getFullRichMessage must be used to get the full message
richMessage blocks:vector<PageBlock> is_rtl:Bool is_full:Bool = RichMessage;

//@description Describes media to be used in a sent rich message
//@id Unique identifier of the media; 1-64 base64url characters
//@media The media to send. Must be one of the following types: inputMessageAnimation, inputMessageAudio, inputMessagePhoto, inputMessageVideo, or inputMessageVoiceNote
inputRichMessageMedia id:string media:InputMessageContent = InputRichMessageMedia;

//@class RichMessageSource @description Describes source of a rich message

//@description A rich message defined by blocks @blocks Content of the message
richMessageSourceBlocks blocks:vector<InputPageBlock> = RichMessageSource;

//@description A Markdown-formatted rich message; for bots only @text Markdown-formatted text of the message @media Media used in the message
richMessageSourceMarkdown text:string media:vector<inputRichMessageMedia> = RichMessageSource;

//@description An HTML-formatted rich message; for bots only @text HTML-formatted text of the message @media Media used in the message
richMessageSourceHtml text:string media:vector<inputRichMessageMedia> = RichMessageSource;

//@description A rich message to send. Total length of all texts, including custom emoji alternative text and formula source, must not exceed getOption("rich_message_text_length_max").
//-The total number of all blocks, list items and table rows must not exceed getOption("rich_message_block_count_max").
//-The maximum allowed depth of nested blocks and rich texts is getOption("rich_message_depth_max").
//-The total number of media in all blocks must not exceed getOption("rich_message_media_count_max").
//-The maximum allowed number of table columns is getOption("rich_message_table_column_count_max")
//@source Source of the rich message
//@is_rtl Pass true if the message must be shown from right to left
//@detect_automatic_blocks Pass true to enable detection of URLs, email addresses and other automatic blocks
inputRichMessage source:RichMessageSource is_rtl:Bool detect_automatic_blocks:Bool = InputRichMessage;

//@description Represents a change of a text @offset Offset of the entity, in UTF-16 code units @length Length of the entity, in UTF-16 code units @type Type of the entity
diffEntity offset:int32 length:int32 type:DiffEntityType = DiffEntity;

//@description A text with some changes highlighted @text The text @entities Entities describing changes in the text. Entities don't mutually intersect with each other
diffText text:string entities:vector<diffEntity> = DiffText;

//@description A text fixed using fixTextWithAi @text The resulting text @diff_text Changes made to the original text
fixedText text:formattedText diff_text:diffText = FixedText;


//@description Contains an example of text composition style usage
//@source_text Source text
//@result_text The text after the style was applied to the source text
textCompositionStyleExample source_text:formattedText result_text:formattedText = TextCompositionStyleExample;

//@description Describes a style that can be used to compose a text
//@name Name of the style
//@custom_emoji_id Identifier of the custom emoji corresponding to the style; 0 if none
//@title Title of the style in the user application's language
//@is_custom True, if the style is created by a user
//@is_creator True, if the user is the creator of the style
//@install_count Number of users who installed the style; for created custom styles only; 0 if unknown
//@prompt Prompt of the style; for created custom styles only
//@creator_user_id User identifier of the creator of the style; 0 if none or unknown
//@english_example Example of the style usage in English; may be null if unknown
textCompositionStyle name:string custom_emoji_id:int64 title:string is_custom:Bool is_creator:Bool install_count:int32 prompt:string creator_user_id:int53 english_example:textCompositionStyleExample = TextCompositionStyle;

//@description Describes parameters of text composition with AI
//@translate_to_language_code Language code to which the text will be translated; may be empty if none. See translateText.to_language_code for the list of supported values
//@style_name Name of the style of the resulting text; may be empty if none. Handle updateTextCompositionStyles to get the list of supported styles
//@add_emojis True, if emoji will be added to the text
//@fix_text True, if the text will be fixed in the same way as by fixTextWithAi
textCompositionParameters translate_to_language_code:string style_name:string add_emojis:Bool fix_text:Bool = TextCompositionParameters;


//@description Contains Telegram terms of service
//@text Text of the terms of service
//@min_user_age The minimum age of a user to be able to accept the terms; 0 if age isn't restricted
//@show_popup True, if a blocking popup with terms of service must be shown to the user
termsOfService text:formattedText min_user_age:int32 show_popup:Bool = TermsOfService;


//@description Describes a passkey
//@id Unique identifier of the passkey
//@name Name of the passkey
//@addition_date Point in time (Unix timestamp) when the passkey was added
//@last_usage_date Point in time (Unix timestamp) when the passkey was last used; 0 if never
//@software_icon_custom_emoji_id Identifier of the custom emoji that is used as the icon of the software that created the passkey; 0 if unknown
passkey id:string name:string addition_date:int32 last_usage_date:int32 software_icon_custom_emoji_id:int64 = Passkey;

//@description Contains a list of passkeys @passkeys List of passkeys
passkeys passkeys:vector<passkey> = Passkeys;


//@class AuthorizationState @description Represents the current authorization state of the TDLib client

//@description Initialization parameters are needed. Call setTdlibParameters to provide them
authorizationStateWaitTdlibParameters = AuthorizationState;

//@description TDLib needs the user's phone number to authorize. Call setAuthenticationPhoneNumber to provide the phone number,
//-or use requestQrCodeAuthentication, getAuthenticationPasskeyParameters, checkAuthenticationWebToken, or checkAuthenticationBotToken for other authentication options
authorizationStateWaitPhoneNumber = AuthorizationState;

//@description The user must buy Telegram Premium as an in-store purchase to log in. Call checkAuthenticationPremiumPurchase and then setAuthenticationPremiumPurchaseTransaction
//@store_product_id Identifier of the store product that must be bought
//@premium_day_count Duration of the Telegram Premium subscription after the purchase; may be 0 if a Telegram Premium subscription will not be granted
//@support_email_address Email address to use for support if the user has issues with the Telegram Premium purchase
//@support_email_subject Subject for the email sent to the support email address
authorizationStateWaitPremiumPurchase store_product_id:string premium_day_count:int32 support_email_address:string support_email_subject:string = AuthorizationState;

//@description TDLib needs the user's email address to authorize.
//-Call setAuthenticationEmailAddress to provide the email address, or directly call checkAuthenticationEmailCode with an Apple ID/Google ID token if allowed
//@allow_apple_id True, if authorization through Apple ID is allowed
//@allow_google_id True, if authorization through Google ID is allowed
authorizationStateWaitEmailAddress allow_apple_id:Bool allow_google_id:Bool = AuthorizationState;

//@description TDLib needs the user's authentication code sent to an email address to authorize. Call checkAuthenticationEmailCode to provide the code
//@allow_apple_id True, if authorization through Apple ID is allowed
//@allow_google_id True, if authorization through Google ID is allowed
//@code_info Information about the sent authentication code
//@email_address_reset_state Reset state of the email address; may be null if the email address can't be reset
authorizationStateWaitEmailCode allow_apple_id:Bool allow_google_id:Bool code_info:emailAddressAuthenticationCodeInfo email_address_reset_state:EmailAddressResetState = AuthorizationState;

//@description TDLib needs the user's authentication code to authorize. Call checkAuthenticationCode to check the code
//@code_info Information about the authorization code that was sent
authorizationStateWaitCode code_info:authenticationCodeInfo = AuthorizationState;

//@description The user needs to confirm authorization on another logged-in device by scanning a QR code with the provided link
//@link A tg:// URL for the QR code. The link will be updated frequently
authorizationStateWaitOtherDeviceConfirmation link:string = AuthorizationState;

//@description The user is unregistered and needs to accept the terms of service and enter their first name and last name to finish registration.
//-Call registerUser to accept the terms of service and provide the data
//@terms_of_service Telegram terms of service; may be null if there are no terms of service to accept
authorizationStateWaitRegistration terms_of_service:termsOfService = AuthorizationState;

//@description The user has been authorized, but needs to enter a 2-step verification password to start using the application.
//-Call checkAuthenticationPassword to provide the password, or requestAuthenticationPasswordRecovery to recover the password, or deleteAccount to delete the account after a week
//@password_hint Hint for the password; may be empty
//@has_recovery_email_address True, if a recovery email address has been set up
//@has_passport_data True, if some Telegram Passport elements were saved
//@recovery_email_address_pattern Pattern of the email address to which the recovery email was sent; empty until a recovery email has been sent
authorizationStateWaitPassword password_hint:string has_recovery_email_address:Bool has_passport_data:Bool recovery_email_address_pattern:string = AuthorizationState;

//@description The user has been successfully authorized. TDLib is now ready to answer general requests
authorizationStateReady = AuthorizationState;

//@description The user is currently logging out
authorizationStateLoggingOut = AuthorizationState;

//@description TDLib is closing; all subsequent queries will be answered with the error 500. Note that closing TDLib can take a while.
//-All resources will be freed only after authorizationStateClosed has been received
authorizationStateClosing = AuthorizationState;

//@description The TDLib client is in its final state. All databases are closed and all resources are released. No other updates will be received after this. All queries will be responded to
//-with error code 500. To continue working, one must create a new instance of the TDLib client
authorizationStateClosed = AuthorizationState;


//@class FirebaseDeviceVerificationParameters @description Describes parameters to be used for device verification

//@description Device verification must be performed with the SafetyNet Attestation API @nonce Nonce to pass to the SafetyNet Attestation API
firebaseDeviceVerificationParametersSafetyNet nonce:bytes = FirebaseDeviceVerificationParameters;

//@description Device verification must be performed with the classic Play Integrity verification (https://developer.android.com/google/play/integrity/classic)
//@nonce Base64url-encoded nonce to pass to the Play Integrity API
//@cloud_project_number Cloud project number to pass to the Play Integrity API
firebaseDeviceVerificationParametersPlayIntegrity nonce:string cloud_project_number:int64 = FirebaseDeviceVerificationParameters;


//@description Represents the current state of 2-step verification
//@has_password True, if a 2-step verification password is set
//@password_hint Hint for the password; may be empty
//@has_recovery_email_address True, if a recovery email is set
//@has_passport_data True, if some Telegram Passport elements were saved
//@recovery_email_address_code_info Information about the recovery email address to which the confirmation email was sent; may be null
//@login_email_address_pattern Pattern of the email address set up for logging in
//@pending_reset_date If not 0, point in time (Unix timestamp) after which the 2-step verification password can be reset immediately using resetPassword
passwordState has_password:Bool password_hint:string has_recovery_email_address:Bool has_passport_data:Bool recovery_email_address_code_info:emailAddressAuthenticationCodeInfo login_email_address_pattern:string pending_reset_date:int32 = PasswordState;

//@description Contains information about the current recovery email address @recovery_email_address Recovery email address
recoveryEmailAddress recovery_email_address:string = RecoveryEmailAddress;


//@description Contains information about the availability of a temporary password
//@has_password True, if a temporary password is available
//@valid_for Time left before the temporary password expires, in seconds
temporaryPasswordState has_password:Bool valid_for:int32 = TemporaryPasswordState;


//@description Represents a local file
//@path Local path to the locally available file part; may be empty
//@can_be_downloaded True, if it is possible to download or generate the file
//@can_be_deleted True, if the file can be deleted
//@is_downloading_active True, if the file is currently being downloaded (or a local copy is being generated by some other means)
//@is_downloading_completed True, if the local copy is fully available
//@download_offset The download will be started from this offset. downloaded_prefix_size is calculated from this offset
//@downloaded_prefix_size If is_downloading_completed is false,
//-then only some prefix of the file starting from download_offset is ready to be read. downloaded_prefix_size is the size of that prefix in bytes
//@downloaded_size Total downloaded file size, in bytes. Can be used only for calculating download progress. The actual file size may be larger, and some parts of it may contain garbage
localFile path:string can_be_downloaded:Bool can_be_deleted:Bool is_downloading_active:Bool is_downloading_completed:Bool download_offset:int53 downloaded_prefix_size:int53 downloaded_size:int53 = LocalFile;

//@description Represents a remote file
//@id Remote file identifier; may be empty. Can be used by the current user across application restarts or even from other devices.
//-Uniquely identifies a file, but a file can have a lot of different valid identifiers.
//-If the identifier starts with "http://" or "https://", it represents the HTTP URL of the file. TDLib is currently unable to download files if only their URL is known.
//-If downloadFile/addFileToDownloads is called on such a file or if it is sent to a secret chat, TDLib starts a file generation
//-process by sending updateFileGenerationStart to the application with the HTTP URL in the original_path and "#url#" as the conversion string.
//-The application must generate the file by downloading it to the specified location
//@unique_id Unique file identifier; may be empty if unknown. The identifier is the same for the same file even for different users and is persistent over time
//@is_uploading_active True, if the file is currently being uploaded (or a remote copy is being generated by some other means)
//@is_uploading_completed True, if a remote copy is fully available
//@uploaded_size Size of the remote available part of the file, in bytes; 0 if unknown
remoteFile id:string unique_id:string is_uploading_active:Bool is_uploading_completed:Bool uploaded_size:int53 = RemoteFile;

//@description Represents a file
//@id Unique file identifier
//@size File size, in bytes; 0 if unknown
//@expected_size Approximate file size in bytes in case the exact file size is unknown. Can be used to show download/upload progress
//@local Information about the local copy of the file
//@remote Information about the remote copy of the file
file id:int32 size:int53 expected_size:int53 local:localFile remote:remoteFile = File;


//@class InputFile @description Points to a file

//@description A file defined by its unique identifier @id Unique file identifier
inputFileId id:int32 = InputFile;

//@description A file defined by its remote identifier. The remote identifier is guaranteed to be usable only if the corresponding file is still accessible to the user and known to TDLib.
//-For example, if the file is from a message, then the message must not be deleted and must be accessible to the user.
//-If the file database is disabled, then the corresponding object with the file must be preloaded by the application
//@id Remote file identifier
inputFileRemote id:string = InputFile;

//@description A file defined by a local path @path Local path to the file
inputFileLocal path:string = InputFile;

//@description A file generated by the application. The application must handle updates updateFileGenerationStart and updateFileGenerationStop to generate the file when asked by TDLib
//@original_path Local path to a file from which the file is generated. The path doesn't have to be a valid path and is used by TDLib only to detect the name and MIME type of the generated file
//@conversion String specifying the conversion applied to the original file; must be persistent across application restarts. Conversions beginning with '#' are reserved for internal TDLib usage
//@expected_size Expected size of the generated file, in bytes; pass 0 if unknown
inputFileGenerated original_path:string conversion:string expected_size:int53 = InputFile;


//@description Describes an image in JPEG format
//@type Image type (see https://core.telegram.org/constructor/photoSize)
//@photo Information about the image file
//@width Image width
//@height Image height
//@progressive_sizes Sizes of progressive JPEG file prefixes, which can be used to preliminarily show the image; in bytes
photoSize type:string photo:file width:int32 height:int32 progressive_sizes:vector<int32> = PhotoSize;

//@description Thumbnail image of very poor quality and low resolution
//@width Thumbnail width; usually doesn't exceed 40
//@height Thumbnail height; usually doesn't exceed 40
//@data The thumbnail in JPEG format
minithumbnail width:int32 height:int32 data:bytes = Minithumbnail;


//@class ThumbnailFormat @description Describes format of a thumbnail

//@description The thumbnail is in JPEG format
thumbnailFormatJpeg = ThumbnailFormat;

//@description The thumbnail is in static GIF format. It will be used only for some bot inline query results
thumbnailFormatGif = ThumbnailFormat;

//@description The thumbnail is in MPEG4 format. It will be used only for some animations and videos
thumbnailFormatMpeg4 = ThumbnailFormat;

//@description The thumbnail is in PNG format. It will be used only for background patterns
thumbnailFormatPng = ThumbnailFormat;

//@description The thumbnail is in TGS format. It will be used only for sticker sets
thumbnailFormatTgs = ThumbnailFormat;

//@description The thumbnail is in WEBM format. It will be used only for sticker sets
thumbnailFormatWebm = ThumbnailFormat;

//@description The thumbnail is in WEBP format. It will be used only for some stickers and sticker sets
thumbnailFormatWebp = ThumbnailFormat;


//@description Represents a thumbnail
//@format Thumbnail format
//@width Thumbnail width
//@height Thumbnail height
//@file The thumbnail
thumbnail format:ThumbnailFormat width:int32 height:int32 file:file = Thumbnail;


//@class MaskPoint @description Part of the face, relative to which a mask is placed

//@description The mask is placed relative to the forehead
maskPointForehead = MaskPoint;

//@description The mask is placed relative to the eyes
maskPointEyes = MaskPoint;

//@description The mask is placed relative to the mouth
maskPointMouth = MaskPoint;

//@description The mask is placed relative to the chin
maskPointChin = MaskPoint;

//@description Position on a photo where a mask is placed
//@point Part of the face, relative to which the mask is placed
//@x_shift Shift along the X-axis measured in widths of the mask scaled to the face size, from left to right. (For example, -1.0 will place the mask just to the left of the default mask position)
//@y_shift Shift along the Y-axis measured in heights of the mask scaled to the face size, from top to bottom. (For example, 1.0 will place the mask just below the default mask position)
//@scale Mask scaling coefficient. (For example, 2.0 means a doubled size)
maskPosition point:MaskPoint x_shift:double y_shift:double scale:double = MaskPosition;


//@class StickerFormat @description Describes format of a sticker

//@description The sticker is an image in WEBP format
stickerFormatWebp = StickerFormat;

//@description The sticker is an animation in TGS format
stickerFormatTgs = StickerFormat;

//@description The sticker is a video in WEBM format
stickerFormatWebm = StickerFormat;


//@class StickerType @description Describes type of sticker

//@description The sticker is a regular sticker
stickerTypeRegular = StickerType;

//@description The sticker is a mask in WEBP format to be placed on photos or videos
stickerTypeMask = StickerType;

//@description The sticker is a custom emoji to be used inside message text and caption
stickerTypeCustomEmoji = StickerType;


//@class StickerFullType @description Contains full information about sticker type

//@description The sticker is a regular sticker @premium_animation Premium animation of the sticker; may be null. If present, only Telegram Premium users can use the sticker
stickerFullTypeRegular premium_animation:file = StickerFullType;

//@description The sticker is a mask in WEBP format to be placed on photos or videos @mask_position Position where the mask is placed; may be null
stickerFullTypeMask mask_position:maskPosition = StickerFullType;

//@description The sticker is a custom emoji to be used inside message text and caption. Currently, only Telegram Premium users can use custom emoji
//@custom_emoji_id Identifier of the custom emoji
//@needs_repainting True, if the sticker must be repainted to a text color in messages, the color of the Telegram Premium badge in emoji status, white color on chat photos,
//-or another appropriate color in other places
stickerFullTypeCustomEmoji custom_emoji_id:int64 needs_repainting:Bool = StickerFullType;


//@description Represents a closed vector path. The path begins at the end point of the last command. The coordinate system origin is in the upper-left corner
//@commands List of vector path commands
closedVectorPath commands:vector<VectorPathCommand> = ClosedVectorPath;

//@description Represents outline of an image @paths The list of closed vector paths
outline paths:vector<closedVectorPath> = Outline;


//@description Describes one answer option of a poll
//@id Unique identifier of the option in the poll; may be empty if yet unassigned
//@text Option text; 1-100 characters; may contain only custom emoji entities
//@media Option media; may be null if none.
//-If present, currently, can only be of the types pollMediaAnimation, pollMediaLink, pollMediaLocation, pollMediaPhoto, pollMediaSticker, pollMediaVenue, or pollMediaVideo
//@voter_count Number of voters for this option; available only for closed or voted polls, or if the current user is the creator of the poll
//@vote_percentage The percentage of votes for this option; 0-100
//@recent_voter_ids Identifiers of recent voters for the option, if the poll is non-anonymous and poll results are available
//@is_chosen True, if the option was chosen by the user
//@is_being_chosen True, if the option is being chosen by a pending setPollAnswer request
//@author Identifier of the user or chat that added the option; may be null if the option existed from creation of the poll
//@addition_date Point in time (Unix timestamp) when the option was added; 0 if the option existed from creation of the poll
pollOption id:string text:formattedText media:PollMedia voter_count:int32 vote_percentage:int32 recent_voter_ids:vector<MessageSender> is_chosen:Bool is_being_chosen:Bool author:MessageSender addition_date:int32 = PollOption;

//@description Describes one answer option of a poll to be created
//@text Option text; 1-100 characters. Only custom emoji entities are allowed to be added and only by Premium users
//@media Option media; pass null if none. Must be one of the following types:
//-inputPollMediaAnimation, inputPollMediaLink, inputPollMediaLocation, inputPollMediaPhoto, inputPollMediaSticker, inputPollMediaVenue, or inputPollMediaVideo without caption
inputPollOption text:formattedText media:InputPollMedia = InputPollOption;


//@class PollType @description Describes the type of poll

//@description A regular poll
pollTypeRegular = PollType;

//@description A poll in quiz mode, which has predefined correct answers
//@correct_option_ids Increasing list of 0-based identifiers of the correct answer options; empty for a yet unanswered poll
//@explanation Text that is shown when the user chooses an incorrect answer or taps on the lamp icon; empty for a yet unanswered poll
//@explanation_media Media that is shown when the user chooses an incorrect answer or taps on the lamp icon; may be null if none or the poll isn't answered yet.
//-If present, currently, can only be of the types pollMediaAnimation, pollMediaAudio, pollMediaDocument, pollMediaLocation, pollMediaPhoto, pollMediaVenue, or pollMediaVideo
pollTypeQuiz correct_option_ids:vector<int32> explanation:formattedText explanation_media:PollMedia = PollType;


//@class InputPollType @description Describes the type of poll to send

//@description A regular poll @allow_adding_options True, if answer options can be added to the poll after creation; not supported in channel chats and for anonymous polls
inputPollTypeRegular allow_adding_options:Bool = InputPollType;

//@description A poll in quiz mode, which has predefined correct answers
//@correct_option_ids Increasing list of 0-based identifiers of the correct answer options; must be non-empty
//@explanation Text that is shown when the user chooses an incorrect answer or taps on the lamp icon; 0-200 characters with at most 2 line feeds
//@explanation_media Media that is shown when the user chooses an incorrect answer or taps on the lamp icon; pass null if none. Must be one of the following types:
//-inputPollMediaAnimation, inputPollMediaAudio, inputPollMediaDocument, inputPollMediaLocation, inputPollMediaPhoto, inputPollMediaVenue, or inputPollMediaVideo without caption
inputPollTypeQuiz correct_option_ids:vector<int32> explanation:formattedText explanation_media:InputPollMedia = InputPollType;


//@class PollVoteRestrictionReason @description Reason for vote restriction in the poll for the current user

//@description The poll is closed
pollVoteRestrictionReasonClosed = PollVoteRestrictionReason;

//@description The poll isn't sent yet
pollVoteRestrictionReasonYetUnsent = PollVoteRestrictionReason;

//@description The poll is from a scheduled message
pollVoteRestrictionReasonScheduled = PollVoteRestrictionReason;

//@description The user is from a country whose users aren't allowed to vote
//@country_code Two-letter ISO 3166-1 alpha-2 code of the current user's country
pollVoteRestrictionReasonCountryRestricted country_code:string = PollVoteRestrictionReason;

//@description The user must have been a member of the chat for at least a day to vote @chat_id Identifier of the chat that must be joined for at least a day before the user can vote
pollVoteRestrictionReasonMembershipRequired chat_id:int53 = PollVoteRestrictionReason;

//@description The user can't vote in the poll due to some other reason
pollVoteRestrictionReasonOther = PollVoteRestrictionReason;


//@description Describes a task in a checklist
//@id Unique identifier of the task
//@text Text of the task; may contain only Bold, Italic, Underline, Strikethrough, Spoiler, CustomEmoji, DateTime and automatically found entities
//@completed_by Identifier of the user or chat that completed the task; may be null if the task isn't completed yet
//@completion_date Point in time (Unix timestamp) when the task was completed; 0 if the task isn't completed
checklistTask id:int32 text:formattedText completed_by:MessageSender completion_date:int32 = ChecklistTask;

//@description Describes a task in a checklist to be sent
//@id Unique identifier of the task; must be positive
//@text Text of the task; 1-getOption("checklist_task_text_length_max") characters without line feeds.
//-May contain only Bold, Italic, Underline, Strikethrough, Spoiler, CustomEmoji, and DateTime entities
inputChecklistTask id:int32 text:formattedText = InputChecklistTask;

//@description Describes a checklist
//@title Title of the checklist; may contain only Bold, Italic, Underline, Strikethrough, Spoiler, CustomEmoji, and DateTime entities
//@tasks List of tasks in the checklist
//@others_can_add_tasks True, if users other than the creator of the list can add tasks to the list
//@can_add_tasks True, if the current user can add tasks to the list if they have a Telegram Premium subscription
//@others_can_mark_tasks_as_done True, if users other than the creator of the list can mark tasks as done or not done. If true, then the checklist is called "group checklist"
//@can_mark_tasks_as_done True, if the current user can mark tasks as done or not done if they have a Telegram Premium subscription
checklist title:formattedText tasks:vector<checklistTask> others_can_add_tasks:Bool can_add_tasks:Bool others_can_mark_tasks_as_done:Bool can_mark_tasks_as_done:Bool = Checklist;

//@description Describes a checklist to be sent
//@title Title of the checklist; 1-getOption("checklist_title_length_max") characters. May contain only Bold, Italic, Underline, Strikethrough, Spoiler, CustomEmoji, and DateTime entities
//@tasks List of tasks in the checklist; 1-getOption("checklist_task_count_max") tasks
//@others_can_add_tasks True, if other users can add tasks to the list
//@others_can_mark_tasks_as_done True, if other users can mark tasks as done or not done
inputChecklist title:formattedText tasks:vector<inputChecklistTask> others_can_add_tasks:Bool others_can_mark_tasks_as_done:Bool = InputChecklist;


//@description Describes an animation file. The animation must be encoded in GIF or MPEG4 format
//@duration Duration of the animation, in seconds; as defined by the sender
//@width Width of the animation
//@height Height of the animation
//@file_name Original name of the file; as defined by the sender
//@mime_type MIME type of the file, usually "image/gif" or "video/mp4"
//@has_stickers True, if stickers were added to the animation. The list of corresponding sticker sets can be received using getAttachedStickerSets
//@minithumbnail Animation minithumbnail; may be null
//@thumbnail Animation thumbnail in JPEG or MPEG4 format; may be null
//@animation File containing the animation
animation duration:int32 width:int32 height:int32 file_name:string mime_type:string has_stickers:Bool minithumbnail:minithumbnail thumbnail:thumbnail animation:file = Animation;

//@description Describes an audio file. Audio is usually in MP3 or M4A format
//@duration Duration of the audio, in seconds; as defined by the sender
//@title Title of the audio; as defined by the sender
//@performer Performer of the audio; as defined by the sender
//@file_name Original name of the file; as defined by the sender
//@mime_type The MIME type of the file; as defined by the sender
//@album_cover_minithumbnail The minithumbnail of the album cover; may be null
//@album_cover_thumbnail The thumbnail of the album cover in JPEG format; as defined by the sender. The full-size thumbnail is expected to be extracted from the downloaded audio file; may be null
//@external_album_covers Album cover variants to use if the downloaded audio file contains no album cover. Provided thumbnail dimensions are approximate
//@audio File containing the audio
audio duration:int32 title:string performer:string file_name:string mime_type:string album_cover_minithumbnail:minithumbnail album_cover_thumbnail:thumbnail external_album_covers:vector<thumbnail> audio:file = Audio;

//@description Contains a list of audio files @total_count Approximate total number of audio files found @audios List of audio files
audios total_count:int32 audios:vector<audio> = Audios;

//@description Describes a document of any type
//@file_name Original name of the file; as defined by the sender
//@mime_type MIME type of the file; as defined by the sender
//@minithumbnail Document minithumbnail; may be null
//@thumbnail Document thumbnail in JPEG or PNG format (PNG will be used only for background patterns); as defined by the sender; may be null
//@document File containing the document
document file_name:string mime_type:string minithumbnail:minithumbnail thumbnail:thumbnail document:file = Document;

//@description Describes a photo
//@has_stickers True, if stickers were added to the photo. The list of corresponding sticker sets can be received using getAttachedStickerSets
//@minithumbnail Photo minithumbnail; may be null
//@sizes Available variants of the photo, in different sizes
photo has_stickers:Bool minithumbnail:minithumbnail sizes:vector<photoSize> = Photo;

//@description Describes a sticker
//@id Unique sticker identifier within the set; 0 if none
//@set_id Identifier of the sticker set to which the sticker belongs; 0 if none
//@width Sticker width; as defined by the sender
//@height Sticker height; as defined by the sender
//@emoji Emoji corresponding to the sticker; may be empty if unknown
//@format Sticker format
//@full_type Sticker's full type
//@thumbnail Sticker thumbnail in WEBP or JPEG format; may be null
//@sticker File containing the sticker
sticker id:int64 set_id:int64 width:int32 height:int32 emoji:string format:StickerFormat full_type:StickerFullType thumbnail:thumbnail sticker:file = Sticker;

//@description Describes a video file
//@duration Duration of the video, in seconds; as defined by the sender
//@width Video width; as defined by the sender
//@height Video height; as defined by the sender
//@file_name Original name of the file; as defined by the sender
//@mime_type MIME type of the file; as defined by the sender
//@has_stickers True, if stickers were added to the video. The list of corresponding sticker sets can be received using getAttachedStickerSets
//@supports_streaming True, if the video is expected to be streamed
//@minithumbnail Video minithumbnail; may be null
//@thumbnail Video thumbnail in JPEG or MPEG4 format; as defined by the sender; may be null
//@video File containing the video
video duration:int32 width:int32 height:int32 file_name:string mime_type:string has_stickers:Bool supports_streaming:Bool minithumbnail:minithumbnail thumbnail:thumbnail video:file = Video;

//@description Describes a video note. The video must be equal in width and height, cropped to a circle, and stored in MPEG4 format
//@duration Duration of the video, in seconds; as defined by the sender
//@waveform A waveform representation of the video note's audio in 5-bit format; may be empty if unknown
//@length Video width and height; as defined by the sender
//@minithumbnail Video minithumbnail; may be null
//@thumbnail Video thumbnail in JPEG format; as defined by the sender; may be null
//@speech_recognition_result Result of speech recognition in the video note; may be null
//@video File containing the video
videoNote duration:int32 waveform:bytes length:int32 minithumbnail:minithumbnail thumbnail:thumbnail speech_recognition_result:SpeechRecognitionResult video:file = VideoNote;

//@description Describes a voice note
//@duration Duration of the voice note, in seconds; as defined by the sender
//@waveform A waveform representation of the voice note in 5-bit format
//@mime_type MIME type of the file; as defined by the sender. Usually, one of "audio/ogg" for Opus in an OGG container, "audio/mpeg" for an MP3 audio, or "audio/mp4" for an M4A audio
//@speech_recognition_result Result of speech recognition in the voice note; may be null
//@voice File containing the voice note
voiceNote duration:int32 waveform:bytes mime_type:string speech_recognition_result:SpeechRecognitionResult voice:file = VoiceNote;

//@description Describes an animated or custom representation of an emoji
//@sticker Sticker for the emoji; may be null if yet unknown for a custom emoji. If the sticker is a custom emoji, then it can have an arbitrary format
//@sticker_width Expected width of the sticker, which can be used if the sticker is null
//@sticker_height Expected height of the sticker, which can be used if the sticker is null
//@fitzpatrick_type Emoji modifier Fitzpatrick type; 0-6; 0 if none
//@sound File containing the sound to be played when the sticker is clicked; may be null. The sound is encoded with the Opus codec and stored inside an OGG container
//@is_regular_emoji True, if the emoji is a regular emoji
animatedEmoji sticker:sticker sticker_width:int32 sticker_height:int32 fitzpatrick_type:int32 sound:file is_regular_emoji:Bool = AnimatedEmoji;

//@description Describes a contact of a user
//@phone_number Phone number of the user
//@first_name First name of the user; 1-64 characters
//@last_name Last name of the user; 0-64 characters
//@vcard Additional data about the user in the form of a vCard; 0-2048 bytes in length
//@user_id Identifier of the user, if known; 0 otherwise
contact phone_number:string first_name:string last_name:string vcard:string user_id:int53 = Contact;

//@description Describes a location on planet Earth
//@latitude Latitude of the location, in degrees; as defined by the sender
//@longitude Longitude of the location, in degrees; as defined by the sender
//@horizontal_accuracy The estimated horizontal accuracy of the location, in meters; as defined by the sender. 0 if unknown
location latitude:double longitude:double horizontal_accuracy:double = Location;

//@description A live location
//@location The current location
//@live_period Time relative to the message send date, for which the location can be updated, in seconds; if 0x7FFFFFFF, then the location can be updated forever
//@heading The direction in which the location moves, in degrees; 1-360; 0 if unknown
//@proximity_alert_radius The maximum distance to another chat member for proximity alerts, in meters (0-100000). 0 if the notification is disabled.
//-Can't be enabled in direct messages chats, channels and Saved Messages. Available only to the message sender
liveLocation location:location live_period:int32 heading:int32 proximity_alert_radius:int32 = LiveLocation;

//@description Describes a venue
//@location Venue location; as defined by the sender
//@title Venue name; as defined by the sender
//@address Venue address; as defined by the sender
//@provider Provider of the venue database; as defined by the sender. Currently, only "foursquare" and "gplaces" (Google Places) need to be supported
//@id Identifier of the venue in the provider database; as defined by the sender
//@type Type of the venue in the provider database; as defined by the sender
venue location:location title:string address:string provider:string id:string type:string = Venue;

//@description Describes a game. Use getInternalLink with internalLinkTypeGame to share the game
//@id Unique game identifier
//@short_name Game short name
//@title Game title
//@text Game text, usually containing scoreboards for a game
//@param_description Game description
//@photo Game photo
//@animation Game animation; may be null
game id:int64 short_name:string title:string text:formattedText description:string photo:photo animation:animation = Game;

//@description Describes state of the stake dice
//@state_hash Hash of the state to use for sending the next dice; may be empty if the stake dice can't be sent by the current user
//@stake_gram_amount The amount of TON Grams staked in the previous roll, in the smallest units of the currency
//@suggested_stake_gram_amounts The amounts of Grams that are suggested to be staked, in the smallest units of the currency
//@current_streak The number of rolled sixes towards the streak; 0-2
//@prize_per_mille The number of Grams received by the user for each 1000 Grams staked if the dice outcome is 1-6 respectively; may be empty if the stake dice can't be sent by the current user
//@streak_prize_per_mille The number of Grams received by the user for each 1000 Grams staked if the dice outcome is 6 three times in a row with the same stake
stakeDiceState state_hash:string stake_gram_amount:int53 suggested_stake_gram_amounts:vector<int53> current_streak:int32 prize_per_mille:vector<int32> streak_prize_per_mille:int32 = StakeDiceState;

//@description Describes a Web App. Use getInternalLink with internalLinkTypeWebApp to share the Web App
//@short_name Web App short name
//@title Web App title
//@param_description Web App description
//@photo Web App photo
//@animation Web App animation; may be null
webApp short_name:string title:string description:string photo:photo animation:animation = WebApp;

//@description Describes a poll
//@id Unique poll identifier
//@question Poll question; 1-300 characters; may contain only custom emoji entities
//@options List of poll answer options
//@total_voter_count Total number of voters participating in the poll
//@recent_voter_ids Identifiers of recent voters, if the poll is non-anonymous and poll results are available
//@can_get_voters True, if the current user can get voters in the poll using getPollVoters
//@can_see_results True, if the current user can see the results of the poll
//@is_anonymous True, if the poll is anonymous
//@allows_multiple_answers True, if multiple answer options can be chosen simultaneously
//@allows_revoting True, if the poll can be answered multiple times
//@members_only True, if only the users who have been members of the chat for more than a day will be able to vote
//@country_codes The list of two-letter ISO 3166-1 alpha-2 codes of countries whose users will be able to vote. If empty, then all users can participate in the poll
//@option_order The list of 0-based poll option identifiers in the order in which the options of the poll must be shown; empty if the order of options must not be changed
//@type Type of the poll
//@open_period Amount of time the poll will be active after creation, in seconds
//@close_date Point in time (Unix timestamp) when the poll will automatically be closed
//@is_closed True, if the poll is closed
//@vote_restriction_reason The reason describing why the current user can't vote in the poll; may be null if the user can vote in the poll
poll id:int64 question:formattedText options:vector<pollOption> total_voter_count:int32 recent_voter_ids:vector<MessageSender> can_get_voters:Bool can_see_results:Bool is_anonymous:Bool allows_multiple_answers:Bool allows_revoting:Bool members_only:Bool country_codes:vector<string> option_order:vector<int32> type:PollType open_period:int32 close_date:int32 is_closed:Bool vote_restriction_reason:PollVoteRestrictionReason = Poll;


//@description Describes an alternative re-encoded quality of a video file
//@id Unique identifier of the alternative video, which is used in the HLS file
//@width Video width
//@height Video height
//@codec Codec used for video file encoding, for example, "h264", "h265", "av1", or "av01"
//@hls_file HLS file describing the video
//@video File containing the video
alternativeVideo id:int64 width:int32 height:int32 codec:string hls_file:file video:file = AlternativeVideo;

//@description Describes a storyboard for a video
//@storyboard_file A JPEG file that contains tiled previews of the video
//@width Width of a tile
//@height Height of a tile
//@map_file File that describes the mapping of a position in the video to a tile in the JPEG file
videoStoryboard storyboard_file:file width:int32 height:int32 map_file:file = VideoStoryboard;


//@description Describes a chat background
//@id Unique background identifier
//@is_default True, if this is one of the default backgrounds
//@is_dark True, if the background is dark and is recommended to be used with a dark theme
//@name Unique background name
//@document Document with the background; may be null. Null only for filled and chat theme backgrounds
//@type Type of the background
background id:int64 is_default:Bool is_dark:Bool name:string document:document type:BackgroundType = Background;

//@description Contains a list of backgrounds @backgrounds A list of backgrounds
backgrounds backgrounds:vector<background> = Backgrounds;

//@description Describes a background set for a specific chat
//@background The background
//@dark_theme_dimming Dimming of the background in dark themes, as a percentage; 0-100. Applied only to Wallpaper and Fill types of background
chatBackground background:background dark_theme_dimming:int32 = ChatBackground;


//@description Describes a user profile photo
//@id Photo identifier; 0 for an empty photo. Can be used to find a photo in a list of user profile photos
//@small A small (160x160) user profile photo. The file can be downloaded only before the photo is changed
//@big A big (640x640) user profile photo. The file can be downloaded only before the photo is changed
//@minithumbnail User profile photo minithumbnail; may be null
//@has_animation True, if the photo has an animated variant
//@is_personal True, if the photo is visible only to the current user
profilePhoto id:int64 small:file big:file minithumbnail:minithumbnail has_animation:Bool is_personal:Bool = ProfilePhoto;

//@description Contains basic information about the photo of a chat
//@small A small (160x160) chat photo variant in JPEG format. The file can be downloaded only before the photo is changed
//@big A big (640x640) chat photo variant in JPEG format. The file can be downloaded only before the photo is changed
//@minithumbnail Chat photo minithumbnail; may be null
//@has_animation True, if the photo has an animated variant
//@is_personal True, if the photo is visible only to the current user
chatPhotoInfo small:file big:file minithumbnail:minithumbnail has_animation:Bool is_personal:Bool = ChatPhotoInfo;


//@class ProfileTab @description Describes a tab shown in a user or a chat profile

//@description A tab with stories posted by the user or the channel chat and saved to the profile
profileTabPosts = ProfileTab;

//@description A tab with gifts received by the user or the channel chat
profileTabGifts = ProfileTab;

//@description A tab with photos and videos posted by the channel
profileTabMedia = ProfileTab;

//@description A tab with documents posted by the channel
profileTabFiles = ProfileTab;

//@description A tab with messages posted by the channel and containing links
profileTabLinks = ProfileTab;

//@description A tab with audio messages posted by the channel
profileTabMusic = ProfileTab;

//@description A tab with voice notes posted by the channel
profileTabVoice = ProfileTab;

//@description A tab with animations posted by the channel
profileTabGifs = ProfileTab;


//@class UserType @description Represents the type of user. The following types are possible: regular users, deleted users and bots

//@description A regular user
userTypeRegular = UserType;

//@description A deleted user or deleted bot. No information on the user besides the user identifier is available. It is not possible to perform any active actions on this type of user
userTypeDeleted = UserType;

//@description A bot (see https://core.telegram.org/bots)
//@can_be_edited True, if the bot is owned by the current user and can be edited using the methods toggleBotUsernameIsActive, reorderBotActiveUsernames, setBotProfilePhoto,
//-setBotName, setBotInfoDescription, and setBotInfoShortDescription
//@can_join_groups True, if the bot can be invited to basic group and supergroup chats
//@can_read_all_group_messages True, if the bot can read all messages in basic group or supergroup chats and not just those addressed to the bot.
//-In private and channel chats a bot can always read all messages
//@has_main_web_app True, if the bot has the main Web App
//@has_topics True, if the bot has topics
//@has_topic_sidebar True, if the bot has topics, which are shown in a sidebar
//@allows_users_to_create_topics True, if users can create and delete topics in the chat with the bot
//@can_manage_bots True, if the bot can manage other bots
//@is_inline True, if the bot supports inline queries
//@inline_query_placeholder Placeholder for inline queries (displayed in the application input field)
//@supports_guest_queries True, if the bot can be queried by username from any non-secret chat
//@is_guard True, if the bot can be set as a guard bot in supergroup chats
//@need_location True, if the location of the user is expected to be sent with every inline query to this bot
//@can_connect_to_business True, if the bot supports connection to user accounts for chat automation
//@can_be_added_to_attachment_menu True, if the bot can be added to the attachment or side menu
//@active_user_count The number of recently active users of the bot
userTypeBot can_be_edited:Bool can_join_groups:Bool can_read_all_group_messages:Bool has_main_web_app:Bool has_topics:Bool has_topic_sidebar:Bool allows_users_to_create_topics:Bool can_manage_bots:Bool is_inline:Bool inline_query_placeholder:string supports_guest_queries:Bool is_guard:Bool need_location:Bool can_connect_to_business:Bool can_be_added_to_attachment_menu:Bool active_user_count:int32 = UserType;

//@description No information on the user besides the user identifier is available, yet this user has not been deleted.
//-This object is extremely rare and must be handled like a deleted user. It is not possible to perform any actions on users of this type
userTypeUnknown = UserType;


//@description Represents a command supported by a bot
//@command Text of the bot command
//@param_description Description of the bot command
//@is_ephemeral True, if the command must send an ephemeral message instead of a regular one
botCommand command:string description:string is_ephemeral:Bool = BotCommand;

//@description Contains a list of bot commands @bot_user_id Bot's user identifier @commands List of bot commands
botCommands bot_user_id:int53 commands:vector<botCommand> = BotCommands;

//@description Describes a button to be shown instead of the bot commands menu button
//@text Text of the button
//@url URL of a Web App to open when the button is pressed. If the link is of the type internalLinkTypeWebApp, then it must be processed accordingly. Otherwise, the link must be passed to openWebApp
botMenuButton text:string url:string = BotMenuButton;

//@description Describes users who have access to a bot
//@is_restricted True, if access to the bot is restricted to its owner and selected users
//@added_user_ids Identifiers of the users who can use the bot in addition to the owner of the bot
botAccessSettings is_restricted:Bool added_user_ids:vector<int53> = BotAccessSettings;


//@class BotCallbackQueryMode @description Describes how callback queries are received by a bot

//@description Callback queries are always received in updateNewCallbackQuery; the message with the button can be inaccessible to the bot
botCallbackQueryModeDefault = BotCallbackQueryMode;

//@description Callback queries are received in updateNewInlineCallbackQuery instead of updateNewCallbackQuery if the message with the button is inaccessible to the bot.
//-Rarely, the message can still be inaccessible to the bot in updateNewCallbackQuery
botCallbackQueryModeAuto = BotCallbackQueryMode;

//@description Callback queries are always received in updateNewInlineCallbackQuery instead of updateNewCallbackQuery
botCallbackQueryModeInline = BotCallbackQueryMode;


//@class BotSetting @description Describes a setting of a bot

//@description A setting for managing whether the bot supports inline queries @is_inline True, if the bot supports inline queries
botSettingIsInline is_inline:Bool = BotSetting;

//@description A setting for managing the placeholder for inline queries to the bot
//@placeholder Placeholder for inline queries (displayed in the application input field); pass an empty string to use the default placeholder
botSettingInlineQueryPlaceholder placeholder:string = BotSetting;

//@description A setting for managing whether the location of the user is expected to be sent with every inline query to the bot
//@need_location True, if the location of the user is expected to be sent with every inline query to the bot
botSettingNeedLocation need_location:Bool = BotSetting;

//@description A setting for managing the share of chosen inline query results that are received by the bot in updateNewChosenInlineResult
//@share_denominator Denominator of the share of chosen inline query results that are received by the bot; the bot receives 1 out of share_denominator chosen results.
//-Must be one of 1, 10, 100, or 1000; pass 0 to stop receiving chosen inline query results
botSettingInlineFeedback share_denominator:int32 = BotSetting;

//@description A setting for managing whether the bot can be invited to basic group and supergroup chats
//@can_join_groups True, if the bot can be invited to basic group and supergroup chats
botSettingCanJoinGroups can_join_groups:Bool = BotSetting;

//@description A setting for managing whether the bot can read all messages in basic group or supergroup chats and not just those addressed to the bot
//@can_read_all_group_messages True, if the bot can read all messages in basic group or supergroup chats and not just those addressed to the bot
botSettingCanReadAllGroupMessages can_read_all_group_messages:Bool = BotSetting;

//@description A setting for managing whether the bot supports connection to user accounts for chat automation
//@can_connect_to_business True, if the bot supports connection to user accounts for chat automation
botSettingCanConnectToBusiness can_connect_to_business:Bool = BotSetting;

//@description A setting for managing whether the bot can manage other bots @can_manage_bots True, if the bot can manage other bots
botSettingCanManageBots can_manage_bots:Bool = BotSetting;

//@description A setting for managing whether the bot can be queried by username from any non-secret chat
//@supports_guest_queries True, if the bot can be queried by username from any non-secret chat
botSettingSupportsGuestQueries supports_guest_queries:Bool = BotSetting;

//@description A setting for managing whether the bot can be set as a guard bot in supergroup chats
//@is_guard True, if the bot can be set as a guard bot in supergroup chats
botSettingIsGuard is_guard:Bool = BotSetting;

//@description A setting for managing whether the bot has topics @has_topics True, if the bot has topics
botSettingHasTopics has_topics:Bool = BotSetting;

//@description A setting for managing whether users can create and delete topics in the chat with the bot
//@allows_users_to_create_topics True, if users can create and delete topics in the chat with the bot
botSettingAllowsUsersToCreateTopics allows_users_to_create_topics:Bool = BotSetting;

//@description A setting for managing whether topics of the bot are shown in a sidebar @has_topic_sidebar True, if the bot has topics, which are shown in a sidebar
botSettingHasTopicSidebar has_topic_sidebar:Bool = BotSetting;

//@description A setting for managing whether the bot can communicate with other bots in groups, private chats, and through business accounts
//@can_communicate_with_bots True, if the bot can communicate with other bots in groups, private chats, and through business accounts
botSettingCanCommunicateWithBots can_communicate_with_bots:Bool = BotSetting;

//@description A setting for managing how callback queries are received by the bot @mode The new mode
botSettingCallbackQueryMode mode:BotCallbackQueryMode = BotSetting;


//@description Describes parameters of verification that is provided by a bot
//@icon_custom_emoji_id Identifier of the custom emoji that is used as the verification sign
//@organization_name Name of the organization that provides verification
//@default_custom_description Default custom description of verification reason to be used as placeholder in setMessageSenderBotVerification; may be null if none
//@can_set_custom_description True, if the bot is allowed to provide a custom description for verified entities
botVerificationParameters icon_custom_emoji_id:int64 organization_name:string default_custom_description:formattedText can_set_custom_description:Bool = BotVerificationParameters;

//@description Describes verification status provided by a bot
//@bot_user_id Identifier of the bot that provided the verification
//@icon_custom_emoji_id Identifier of the custom emoji that is used as the verification sign
//@custom_description Custom description of the verification reason set by the bot. Can contain only Mention, Hashtag, Cashtag, PhoneNumber, BankCardNumber, TonAddress, Url, and EmailAddress entities
botVerification bot_user_id:int53 icon_custom_emoji_id:int64 custom_description:formattedText = BotVerification;

//@description Contains information about the verification status of a chat or a user
//@is_verified True, if the chat or the user is verified by Telegram
//@is_scam True, if the chat or the user is marked as scam by Telegram
//@is_fake True, if the chat or the user is marked as fake by Telegram
//@bot_verification_icon_custom_emoji_id Identifier of the custom emoji to be shown as verification sign provided by a bot for the user; 0 if none
verificationStatus is_verified:Bool is_scam:Bool is_fake:Bool bot_verification_icon_custom_emoji_id:int64 = VerificationStatus;


//@description Represents a location to which a chat is connected @location The location @address Location address; 1-64 characters, as defined by the chat owner
chatLocation location:location address:string = ChatLocation;


//@description Represents a birthdate of a user @day Day of the month; 1-31 @month Month of the year; 1-12 @year Birth year; 0 if unknown
birthdate day:int32 month:int32 year:int32 = Birthdate;

//@description Describes a user who had or will have a birthday soon @user_id User identifier @birthdate Birthdate of the user
closeBirthdayUser user_id:int53 birthdate:birthdate = CloseBirthdayUser;


//@class BusinessAwayMessageSchedule @description Describes conditions for sending away messages by a Telegram Business account

//@description Send away messages always
businessAwayMessageScheduleAlways = BusinessAwayMessageSchedule;

//@description Send away messages outside of the business opening hours
businessAwayMessageScheduleOutsideOfOpeningHours = BusinessAwayMessageSchedule;

//@description Send away messages only in the specified time span
//@start_date Point in time (Unix timestamp) when the away messages will start to be sent
//@end_date Point in time (Unix timestamp) when the away messages will stop being sent
businessAwayMessageScheduleCustom start_date:int32 end_date:int32 = BusinessAwayMessageSchedule;


//@description Represents a location of a business @location The location; may be null if not specified @address Location address; 1-96 characters
businessLocation location:location address:string = BusinessLocation;

//@description Describes private chats chosen for automatic interaction with a business
//@chat_ids Identifiers of selected private chats
//@excluded_chat_ids Identifiers of private chats that are always excluded; for businessConnectedBot only
//@select_existing_chats True, if all existing private chats are selected
//@select_new_chats True, if all new private chats are selected
//@select_contacts True, if all private chats with contacts are selected
//@select_non_contacts True, if all private chats with non-contacts are selected
//@exclude_selected If true, then all private chats except the selected are chosen. Otherwise, only the selected chats are chosen
businessRecipients chat_ids:vector<int53> excluded_chat_ids:vector<int53> select_existing_chats:Bool select_new_chats:Bool select_contacts:Bool select_non_contacts:Bool exclude_selected:Bool = BusinessRecipients;

//@description Describes settings for messages that are automatically sent by a Telegram Business account when it is away
//@shortcut_id Unique quick reply shortcut identifier for the away messages
//@recipients Chosen recipients of the away messages
//@schedule Settings used to check whether the current user is away
//@offline_only True, if the messages must not be sent if the account was online in the last 10 minutes
businessAwayMessageSettings shortcut_id:int32 recipients:businessRecipients schedule:BusinessAwayMessageSchedule offline_only:Bool = BusinessAwayMessageSettings;

//@description Describes settings for greeting messages that are automatically sent by a Telegram Business account as a response to incoming messages in an inactive private chat
//@shortcut_id Unique quick reply shortcut identifier for the greeting messages
//@recipients Chosen recipients of the greeting messages
//@inactivity_days The number of days after which a chat will be considered as inactive; currently, must be one of 7, 14, 21, or 28
businessGreetingMessageSettings shortcut_id:int32 recipients:businessRecipients inactivity_days:int32 = BusinessGreetingMessageSettings;

//@description Describes rights of a business bot
//@can_reply True, if the bot can send and edit messages in the private chats that had incoming messages in the last 24 hours
//@can_read_messages True, if the bot can mark incoming private messages as read
//@can_delete_sent_messages True, if the bot can delete sent messages
//@can_delete_all_messages True, if the bot can delete any message
//@can_edit_name True, if the bot can edit the name of the business account
//@can_edit_bio True, if the bot can edit the bio of the business account
//@can_edit_profile_photo True, if the bot can edit the profile photo of the business account
//@can_edit_username True, if the bot can edit the username of the business account
//@can_view_gifts_and_stars True, if the bot can view gifts and the Telegram Star amount owned by the business account
//@can_sell_gifts True, if the bot can sell or delete regular gifts received by the business account
//@can_change_gift_settings True, if the bot can change gift receiving settings of the business account
//@can_transfer_and_upgrade_gifts True, if the bot can transfer and upgrade gifts received by the business account
//@can_transfer_stars True, if the bot can transfer Telegram Stars received by the business account to the account of the bot, or use them to upgrade and transfer gifts
//@can_manage_stories True, if the bot can post, edit and delete stories
businessBotRights can_reply:Bool can_read_messages:Bool can_delete_sent_messages:Bool can_delete_all_messages:Bool can_edit_name:Bool can_edit_bio:Bool can_edit_profile_photo:Bool can_edit_username:Bool can_view_gifts_and_stars:Bool can_sell_gifts:Bool can_change_gift_settings:Bool can_transfer_and_upgrade_gifts:Bool can_transfer_stars:Bool can_manage_stories:Bool = BusinessBotRights;

//@description Describes a business bot connected to an account
//@bot_user_id User identifier of the bot
//@recipients Private chats that will be accessible to the bot
//@rights Rights of the bot
businessConnectedBot bot_user_id:int53 recipients:businessRecipients rights:businessBotRights = BusinessConnectedBot;

//@description Describes a connection of a bot to an account
//@bot Information about the bot
//@connection_date Point in time (Unix timestamp) when the bot was added; may be 0 if unknown
//@device_model Model of the device that was used for the bot connection, as provided by the application; may be empty if unknown
//@location A human-readable description of the location from which the bot was connected, based on the IP address; may be empty if unknown
businessConnectedBotInfo bot:businessConnectedBot connection_date:int32 device_model:string location:string = BusinessConnectedBotInfo;

//@description Describes settings for a business account start page
//@title Title text of the start page
//@message Message text of the start page
//@sticker Greeting sticker of the start page; may be null if none
businessStartPage title:string message:string sticker:sticker = BusinessStartPage;

//@description Describes settings for a business account start page to set
//@title Title text of the start page; 0-getOption("business_start_page_title_length_max") characters
//@message Message text of the start page; 0-getOption("business_start_page_message_length_max") characters
//@sticker Greeting sticker of the start page; pass null if none. The sticker must belong to a sticker set and must not be a custom emoji
inputBusinessStartPage title:string message:string sticker:InputFile = InputBusinessStartPage;

//@description Describes an interval of time when the business is open
//@start_minute The minute's sequence number in a week, starting on Monday, marking the start of the time interval during which the business is open; 0-7*24*60
//@end_minute The minute's sequence number in a week, starting on Monday, marking the end of the time interval during which the business is open; 1-8*24*60
businessOpeningHoursInterval start_minute:int32 end_minute:int32 = BusinessOpeningHoursInterval;

//@description Describes opening hours of a business @time_zone_id Unique time zone identifier @opening_hours Intervals of the time when the business is open
businessOpeningHours time_zone_id:string opening_hours:vector<businessOpeningHoursInterval> = BusinessOpeningHours;

//@description Contains information about a Telegram Business account
//@location Location of the business; may be null if none
//@opening_hours Opening hours of the business; may be null if none. The hours are guaranteed to be valid and have already been split by week days
//@local_opening_hours Opening hours of the business in the local time; may be null if none. The hours are guaranteed to be valid and have already been split by week days.
//-The local time zone identifier will be empty. An updateUserFullInfo update is not triggered when the value of this field changes
//@next_open_in Time left before the business will open the next time, in seconds; 0 if unknown. An updateUserFullInfo update is not triggered when the value of this field changes
//@next_close_in Time left before the business will close the next time, in seconds; 0 if unknown. An updateUserFullInfo update is not triggered when the value of this field changes
//@greeting_message_settings The greeting message; may be null if none or the business account doesn't belong to the current user
//@away_message_settings The away message; may be null if none or the business account doesn't belong to the current user
//@start_page Information about the start page of the account; may be null if none
businessInfo location:businessLocation opening_hours:businessOpeningHours local_opening_hours:businessOpeningHours next_open_in:int32 next_close_in:int32 greeting_message_settings:businessGreetingMessageSettings away_message_settings:businessAwayMessageSettings start_page:businessStartPage = BusinessInfo;


//@description Contains information about a business chat link
//@link The HTTPS link
//@text Message draft text that will be added to the input field
//@title Link title
//@view_count Number of times the link was used
businessChatLink link:string text:formattedText title:string view_count:int32 = BusinessChatLink;

//@description Contains a list of business chat links created by the user @links List of links
businessChatLinks links:vector<businessChatLink> = BusinessChatLinks;

//@description Describes a business chat link to create or edit
//@text Message draft text that will be added to the input field
//@title Link title
inputBusinessChatLink text:formattedText title:string = InputBusinessChatLink;

//@description Contains information about a business chat link
//@chat_id Identifier of the private chat that created the link
//@text Message draft text that must be added to the input field
businessChatLinkInfo chat_id:int53 text:formattedText = BusinessChatLinkInfo;


//@class ChatPhotoStickerType @description Describes type of sticker that was used to create a chat photo

//@description Information about the sticker that was used to create the chat photo
//@sticker_set_id Sticker set identifier
//@sticker_id Identifier of the sticker in the set
chatPhotoStickerTypeRegularOrMask sticker_set_id:int64 sticker_id:int64 = ChatPhotoStickerType;

//@description Information about the custom emoji that was used to create the chat photo
//@custom_emoji_id Identifier of the custom emoji
chatPhotoStickerTypeCustomEmoji custom_emoji_id:int64 = ChatPhotoStickerType;


//@description Information about the sticker that was used to create the chat photo. The sticker is shown at the center of the photo and occupies at most 67% of it
//@type Type of the sticker
//@background_fill The fill to be used as the background for the sticker; rotation angle in backgroundFillGradient isn't supported
chatPhotoSticker type:ChatPhotoStickerType background_fill:BackgroundFill = ChatPhotoSticker;

//@description Animated variant of a chat photo in MPEG4 format
//@length Animation width and height
//@file Information about the animation file
//@main_frame_timestamp Timestamp of the frame used as a static chat photo
animatedChatPhoto length:int32 file:file main_frame_timestamp:double = AnimatedChatPhoto;


//@description Describes a chat or user profile photo
//@id Unique photo identifier
//@added_date Point in time (Unix timestamp) when the photo was added
//@minithumbnail Photo minithumbnail; may be null
//@sizes Available variants of the photo in JPEG format, in different sizes
//@animation A big (up to 1280x1280) animated variant of the photo in MPEG4 format; may be null
//@small_animation A small (160x160) animated variant of the photo in MPEG4 format; may be null even if the big animation is available
//@sticker Sticker-based version of the chat photo; may be null
chatPhoto id:int64 added_date:int32 minithumbnail:minithumbnail sizes:vector<photoSize> animation:animatedChatPhoto small_animation:animatedChatPhoto sticker:chatPhotoSticker = ChatPhoto;

//@description Contains a list of chat or user profile photos @total_count Total number of photos @photos List of photos
chatPhotos total_count:int32 photos:vector<chatPhoto> = ChatPhotos;


//@class InputChatPhoto @description Describes a photo to be set as a user profile or chat photo

//@description A previously used profile photo of the current user @chat_photo_id Identifier of the current user's profile photo to reuse
inputChatPhotoPrevious chat_photo_id:int64 = InputChatPhoto;

//@description A static photo in JPEG format @photo Photo to be set as profile photo. Only inputFileLocal and inputFileGenerated are allowed
inputChatPhotoStatic photo:InputFile = InputChatPhoto;

//@description An animation in MPEG4 format; must be square, at most 10 seconds long, have a width between 160 and 1280 and be at most 2 MB in size
//@animation Animation to be set as profile photo. Only inputFileLocal and inputFileGenerated are allowed
//@main_frame_timestamp Timestamp of the frame that will be used as a static chat photo
inputChatPhotoAnimation animation:InputFile main_frame_timestamp:double = InputChatPhoto;

//@description A sticker on a custom background @sticker Information about the sticker
inputChatPhotoSticker sticker:chatPhotoSticker = InputChatPhoto;


//@description Describes actions that a user is allowed to take in a chat
//@can_send_basic_messages True, if the user can send text messages, rich messages, contacts, giveaways, giveaway winners, invoices, locations, and venues
//@can_send_audios True, if the user can send music files
//@can_send_documents True, if the user can send documents
//@can_send_photos True, if the user can send photos
//@can_send_videos True, if the user can send videos
//@can_send_video_notes True, if the user can send video notes
//@can_send_voice_notes True, if the user can send voice notes
//@can_send_polls True, if the user can send polls and checklists
//@can_send_other_messages True, if the user can send animations, games, stickers, widgets, and dice and use inline bots
//@can_add_link_previews True, if the user may add a link preview to their messages
//@can_react_to_messages True, if the user can react to messages
//@can_edit_tag True, if the user may change their own tag
//@can_change_info True, if the user can change the chat title, photo, and other settings
//@can_invite_users True, if the user can invite new users to the chat
//@can_pin_messages True, if the user can pin messages
//@can_create_topics True, if the user can create topics
chatPermissions can_send_basic_messages:Bool can_send_audios:Bool can_send_documents:Bool can_send_photos:Bool can_send_videos:Bool can_send_video_notes:Bool can_send_voice_notes:Bool can_send_polls:Bool can_send_other_messages:Bool can_add_link_previews:Bool can_react_to_messages:Bool can_edit_tag:Bool can_change_info:Bool can_invite_users:Bool can_pin_messages:Bool can_create_topics:Bool = ChatPermissions;

//@description Describes rights of the administrator
//@can_manage_chat True, if the administrator can access the chat event log, get the boost list, see hidden supergroup and channel members, report supergroup spam messages,
//-ignore slow mode, and send messages to the chat without paying Telegram Stars. Implied by any other privilege; applicable to supergroups and channels only
//@can_change_info True, if the administrator can change the chat title, photo, and other settings
//@can_post_messages True, if the administrator can create channel posts, approve suggested channel posts, or view channel statistics; applicable to channels only
//@can_edit_messages True, if the administrator can edit messages of other users and pin messages; applicable to channels only
//@can_delete_messages True, if the administrator can delete messages of other users
//@can_invite_users True, if the administrator can invite new users to the chat
//@can_restrict_members True, if the administrator can restrict, ban, or unban chat members or view supergroup statistics
//@can_pin_messages True, if the administrator can pin messages; applicable to basic groups and supergroups only
//@can_manage_topics True, if the administrator can create, rename, close, reopen, hide, and unhide forum topics; applicable to forum supergroups only
//@can_promote_members True, if the administrator can add new administrators with a subset of their own privileges or demote administrators
//-who were directly or indirectly promoted by them; applicable to supergroups and channels only
//@can_manage_video_chats True, if the administrator can manage video chats
//@can_post_stories True, if the administrator can create new chat stories, or edit and delete posted stories; applicable to supergroups and channels only
//@can_edit_stories True, if the administrator can edit stories posted by other users, post stories to the chat page, pin chat stories, and access the story archive;
//-applicable to supergroups and channels only
//@can_delete_stories True, if the administrator can delete stories posted by other users; applicable to supergroups and channels only
//@can_manage_direct_messages True, if the administrator can answer channel direct messages; applicable to channels only
//@can_manage_tags True, if the administrator can change tags of other users; applicable to basic groups and supergroups only
//@can_send_welcome_messages True, if the administrator can manage and send welcome messages
//@is_anonymous True, if the administrator isn't shown in the chat member list and sends messages anonymously; applicable to supergroups only
chatAdministratorRights can_manage_chat:Bool can_change_info:Bool can_post_messages:Bool can_edit_messages:Bool can_delete_messages:Bool can_invite_users:Bool can_restrict_members:Bool can_pin_messages:Bool can_manage_topics:Bool can_promote_members:Bool can_manage_video_chats:Bool can_post_stories:Bool can_edit_stories:Bool can_delete_stories:Bool can_manage_direct_messages:Bool can_manage_tags:Bool can_send_welcome_messages:Bool is_anonymous:Bool = ChatAdministratorRights;


//@description Contains parameters of the application theme
//@background_color A color of the background in the RGB format
//@secondary_background_color A secondary color for the background in the RGB format
//@header_background_color A color of the header background in the RGB format
//@bottom_bar_background_color A color of the bottom bar background in the RGB format
//@section_background_color A color of the section background in the RGB format
//@section_separator_color A color of the section separator in the RGB format
//@text_color A color of text in the RGB format
//@accent_text_color An accent color of the text in the RGB format
//@section_header_text_color A color of text on the section headers in the RGB format
//@subtitle_text_color A color of the subtitle text in the RGB format
//@destructive_text_color A color of the text for destructive actions in the RGB format
//@hint_color A color of hints in the RGB format
//@link_color A color of links in the RGB format
//@button_color A color of the buttons in the RGB format
//@button_text_color A color of text on the buttons in the RGB format
themeParameters background_color:int32 secondary_background_color:int32 header_background_color:int32 bottom_bar_background_color:int32 section_background_color:int32 section_separator_color:int32 text_color:int32 accent_text_color:int32 section_header_text_color:int32 subtitle_text_color:int32 destructive_text_color:int32 hint_color:int32 link_color:int32 button_color:int32 button_text_color:int32 = ThemeParameters;


//@class WebAppOpenMode @description Describes mode in which a Web App is opened

//@description The Web App is opened in the compact mode
webAppOpenModeCompact = WebAppOpenMode;

//@description The Web App is opened in the full-size mode
webAppOpenModeFullSize = WebAppOpenMode;

//@description The Web App is opened in the full-screen mode
webAppOpenModeFullScreen = WebAppOpenMode;


//@description Contains information about a Web App found by its short name
//@web_app The Web App
//@request_write_access True, if the user must be asked for the permission for the bot to send them messages
//@skip_confirmation True, if there is no need to show an ordinary open URL confirmation before opening the Web App.
//-The field must be ignored and confirmation must be shown anyway if the Web App link was hidden
foundWebApp web_app:webApp request_write_access:Bool skip_confirmation:Bool = FoundWebApp;

//@description Contains information about a Web App URL
//@url The Web App URL to open in a web view
//@require_same_origin True, if events from the Web App must be accepted only from the same origin as the URL
webAppUrl url:string require_same_origin:Bool = WebAppUrl;

//@description Contains information about a Web App
//@launch_id Unique identifier for the Web App launch
//@url The Web App URL to open in a web view
webAppInfo launch_id:int64 url:webAppUrl = WebAppInfo;

//@description Contains information about the main Web App of a bot
//@url URL of the Web App to open
//@mode The mode in which the Web App must be opened
mainWebApp url:webAppUrl mode:WebAppOpenMode = MainWebApp;

//@description Options to be used when a Web App is opened
//@theme Preferred Web App theme; pass null to use the default theme
//@application_name Short name of the current application; 0-64 English letters, digits, and underscores
//@mode The mode in which the Web App is opened; pass null to open in webAppOpenModeFullSize
webAppOpenParameters theme:themeParameters application_name:string mode:WebAppOpenMode = WebAppOpenParameters;


//@description Describes position of a rectangular area on story media or a TON wallet card
//@x_percentage The abscissa of the rectangle's center, as a percentage of the media or the card width
//@y_percentage The ordinate of the rectangle's center, as a percentage of the media or the card height
//@width_percentage The width of the rectangle, as a percentage of the media or the card width
//@height_percentage The height of the rectangle, as a percentage of the media or the card height
//@rotation_angle Clockwise rotation angle of the rectangle, in degrees; 0-360
//@corner_radius_percentage The radius of the rectangle corner rounding, as a percentage of the media or the card width
areaPosition x_percentage:double y_percentage:double width_percentage:double height_percentage:double rotation_angle:double corner_radius_percentage:double = AreaPosition;


//@class GiftResalePrice @description Describes price of a resold gift

//@description Describes price of a resold gift in Telegram Stars
//@star_count The Telegram Star amount expected to be paid for the gift. Must be in the range
//-getOption("gift_resale_star_count_min")-getOption("gift_resale_star_count_max") for gifts put up for resale
giftResalePriceStar star_count:int53 = GiftResalePrice;

//@description Describes price of a resold gift in TON Grams
//@gram_cent_count The amount of 1/100 of a Gram expected to be paid for the gift. Must be in the range
//-getOption("gift_resale_gram_cent_count_min")-getOption("gift_resale_gram_cent_count_max")
giftResalePriceGram gram_cent_count:int53 = GiftResalePrice;


//@class GiftPurchaseOfferState @description Describes state of a gift purchase offer

//@description The offer must be accepted or rejected
giftPurchaseOfferStatePending = GiftPurchaseOfferState;

//@description The offer was accepted
giftPurchaseOfferStateAccepted = GiftPurchaseOfferState;

//@description The offer was rejected
giftPurchaseOfferStateRejected = GiftPurchaseOfferState;


//@class GiftOnChainPurchaseOfferState @description Describes state of an on-chain gift purchase offer

//@description The offer is waiting for a response from the owner of the gift
giftOnChainPurchaseOfferStatePending = GiftOnChainPurchaseOfferState;

//@description The offer was accepted and executed on the TON blockchain; the gift is being transferred to the buyer
giftOnChainPurchaseOfferStateSettled = GiftOnChainPurchaseOfferState;

//@description The offer was accepted and the gift was transferred to the TON wallet of the buyer
giftOnChainPurchaseOfferStateAccepted = GiftOnChainPurchaseOfferState;

//@description The offer is being canceled and the buyer is being refunded
giftOnChainPurchaseOfferStateCanceling = GiftOnChainPurchaseOfferState;

//@description The offer was declined
//@refund_amount The amount returned to the buyer, in the smallest units of TON Grams; -1 if unknown
giftOnChainPurchaseOfferStateDeclined refund_amount:int64 = GiftOnChainPurchaseOfferState;

//@description The offer was canceled
//@refund_amount The amount returned to the buyer, in the smallest units of TON Grams; -1 if unknown
//@fine_amount The fine for the cancellation of the offer, in the smallest units of TON Grams; -1 if unknown
giftOnChainPurchaseOfferStateCanceled refund_amount:int64 fine_amount:int64 = GiftOnChainPurchaseOfferState;

//@description The offer has expired and the buyer was refunded
//@refund_amount The amount returned to the buyer, in the smallest units of TON Grams; -1 if unknown
giftOnChainPurchaseOfferStateExpired refund_amount:int64 = GiftOnChainPurchaseOfferState;


//@class SuggestedPostPrice @description Describes price of a suggested post

//@description Describes price of a suggested post in Telegram Stars
//@star_count The Telegram Star amount expected to be paid for the post; getOption("suggested_post_star_count_min")-getOption("suggested_post_star_count_max")
suggestedPostPriceStar star_count:int53 = SuggestedPostPrice;

//@description Describes price of a suggested post in TON Grams
//@gram_cent_count The amount of 1/100 of a Gram expected to be paid for the post
suggestedPostPriceGram gram_cent_count:int53 = SuggestedPostPrice;


//@class SuggestedPostState @description Describes state of a suggested post

//@description The post must be approved or declined
suggestedPostStatePending = SuggestedPostState;

//@description The post was approved
suggestedPostStateApproved = SuggestedPostState;

//@description The post was declined
suggestedPostStateDeclined = SuggestedPostState;


//@description Contains information about a suggested post. If the post can be approved or declined, then changes to the post can also be suggested. Use sendMessage with a reply to the message
//-and suggested post information to suggest message changes. Use addOffer to suggest price or time changes
//@price Price of the suggested post; may be null if the post is non-paid
//@send_date Point in time (Unix timestamp) when the post is expected to be published; 0 if the specific date isn't set yet
//@state State of the post
//@can_be_approved True, if the suggested post can be approved by the current user using approveSuggestedPost; updates aren't sent when the value of this field changes
//@can_be_declined True, if the suggested post can be declined by the current user using declineSuggestedPost; updates aren't sent when the value of this field changes
suggestedPostInfo price:SuggestedPostPrice send_date:int32 state:SuggestedPostState can_be_approved:Bool can_be_declined:Bool = SuggestedPostInfo;

//@description Contains information about a post to suggest
//@price Price of the suggested post; pass null to suggest a post without payment; suggestedPostPriceGram isn't supported.
//-If the current user isn't an administrator of the channel direct messages chat and doesn't have enough funds to pay for the post,
//-then the error "BALANCE_TOO_LOW" will be returned immediately
//@send_date Point in time (Unix timestamp) when the post is expected to be published; pass 0 if the date isn't restricted. If specified,
//-then the date must be getOption("suggested_post_send_delay_min")-getOption("suggested_post_send_delay_max") seconds in the future
inputSuggestedPostInfo price:SuggestedPostPrice send_date:int32 = InputSuggestedPostInfo;


//@class SuggestedPostRefundReason @description Describes reason for refund of the payment for a suggested post

//@description The post was refunded because it was deleted by channel administrators in less than getOption("suggested_post_lifetime_min") seconds
suggestedPostRefundReasonPostDeleted = SuggestedPostRefundReason;

//@description The post was refunded because the payment for the post was refunded
suggestedPostRefundReasonPaymentRefunded = SuggestedPostRefundReason;


//@description Describes a possibly non-integer Telegram Star amount
//@star_count The integer Telegram Star amount rounded to 0
//@nanostar_count The number of 1/1000000000 shares of Telegram Stars; from -999999999 to 999999999
starAmount star_count:int53 nanostar_count:int32 = StarAmount;


//@class StarSubscriptionType @description Describes type of subscription paid in Telegram Stars

//@description Describes a subscription to a channel chat
//@can_reuse True, if the subscription is active and the user can use the method reuseStarSubscription to join the subscribed chat again
//@invite_link The invite link that can be used to renew the subscription if it has expired; may be empty if the link isn't available anymore
starSubscriptionTypeChannel can_reuse:Bool invite_link:string = StarSubscriptionType;

//@description Describes a subscription in a bot or a business account
//@is_canceled_by_bot True, if the subscription was canceled by the bot and can't be extended
//@title Subscription invoice title
//@photo Subscription invoice photo; may be null
//@invoice_link The link to the subscription invoice
starSubscriptionTypeBot is_canceled_by_bot:Bool title:string photo:photo invoice_link:string = StarSubscriptionType;


//@description Describes subscription plan paid in Telegram Stars
//@period The number of seconds between consecutive Telegram Star debits
//@star_count The Telegram Star amount that must be paid for each period
starSubscriptionPricing period:int32 star_count:int53 = StarSubscriptionPricing;

//@description Contains information about a subscription to a channel chat, a bot, or a business account that was paid in Telegram Stars
//@id Unique identifier of the subscription
//@chat_id Identifier of the chat that is subscribed
//@expiration_date Point in time (Unix timestamp) when the subscription will expire or expired
//@is_canceled True, if the subscription was canceled
//@is_expiring True, if the subscription expires soon and there aren't enough Telegram Stars on the user's balance to extend it
//@pricing The subscription plan
//@type Type of the subscription
starSubscription id:string chat_id:int53 expiration_date:int32 is_canceled:Bool is_expiring:Bool pricing:starSubscriptionPricing type:StarSubscriptionType = StarSubscription;

//@description Represents a list of Telegram Star subscriptions
//@star_amount The amount of owned Telegram Stars
//@subscriptions List of subscriptions for Telegram Stars
//@required_star_count The number of Telegram Stars that must be bought to extend subscriptions expiring soon
//@next_offset The offset for the next request. If empty, then there are no more results
starSubscriptions star_amount:starAmount subscriptions:vector<starSubscription> required_star_count:int53 next_offset:string = StarSubscriptions;


//@class AffiliateType @description Describes type of affiliate for an affiliate program

//@description The affiliate is the current user
affiliateTypeCurrentUser = AffiliateType;

//@description The affiliate is a bot owned by the current user @user_id User identifier of the bot
affiliateTypeBot user_id:int53 = AffiliateType;

//@description The affiliate is a channel chat where the current user has can_post_messages administrator right @chat_id Identifier of the channel chat
affiliateTypeChannel chat_id:int53 = AffiliateType;


//@class AffiliateProgramSortOrder @description Describes the order of the found affiliate programs

//@description The affiliate programs must be sorted by the profitability
affiliateProgramSortOrderProfitability = AffiliateProgramSortOrder;

//@description The affiliate programs must be sorted by creation date
affiliateProgramSortOrderCreationDate = AffiliateProgramSortOrder;

//@description The affiliate programs must be sorted by the expected revenue
affiliateProgramSortOrderRevenue = AffiliateProgramSortOrder;


//@description Describes parameters of an affiliate program
//@commission_per_mille The number of Telegram Stars received by the affiliate for each 1000 Telegram Stars received by the program owner;
//-getOption("affiliate_program_commission_per_mille_min")-getOption("affiliate_program_commission_per_mille_max")
//@month_count Number of months the program will be active; 0-36. If 0, then the program is eternal
affiliateProgramParameters commission_per_mille:int32 month_count:int32 = AffiliateProgramParameters;

//@description Contains information about an active affiliate program
//@parameters Parameters of the affiliate program
//@end_date Point in time (Unix timestamp) when the affiliate program will be closed; 0 if the affiliate program isn't scheduled to be closed.
//-If positive, then the program can't be connected using connectAffiliateProgram, but active connections will work until the date
//@daily_revenue_per_user_amount The amount of daily revenue per user in Telegram Stars of the bot that created the affiliate program
affiliateProgramInfo parameters:affiliateProgramParameters end_date:int32 daily_revenue_per_user_amount:starAmount = AffiliateProgramInfo;

//@description Contains information about an affiliate that received commission from a Telegram Star transaction
//@commission_per_mille The number of Telegram Stars received by the affiliate for each 1000 Telegram Stars received by the program owner
//@affiliate_chat_id Identifier of the chat that received the commission
//@star_amount The Telegram Star amount that was received by the affiliate; can be negative for refunds
affiliateInfo commission_per_mille:int32 affiliate_chat_id:int53 star_amount:starAmount = AffiliateInfo;

//@description Describes a found affiliate program
//@bot_user_id User identifier of the bot that created the program
//@info Information about the affiliate program
foundAffiliateProgram bot_user_id:int53 info:affiliateProgramInfo = FoundAffiliateProgram;

//@description Represents a list of found affiliate programs
//@total_count The total number of found affiliate programs
//@programs The list of affiliate programs
//@next_offset The offset for the next request. If empty, then there are no more results
foundAffiliatePrograms total_count:int32 programs:vector<foundAffiliateProgram> next_offset:string = FoundAffiliatePrograms;

//@description Describes an affiliate program that was connected to an affiliate
//@url The link that can be used to refer users if the program is still active
//@bot_user_id User identifier of the bot that created the program
//@parameters The parameters of the affiliate program
//@connection_date Point in time (Unix timestamp) when the affiliate program was connected
//@is_disconnected True, if the program was canceled by the bot, or disconnected by the chat owner and isn't available anymore
//@user_count The number of users who used the affiliate program
//@revenue_star_count The number of Telegram Stars that were earned by the affiliate program
connectedAffiliateProgram url:string bot_user_id:int53 parameters:affiliateProgramParameters connection_date:int32 is_disconnected:Bool user_count:int64 revenue_star_count:int53 = ConnectedAffiliateProgram;

//@description Represents a list of affiliate programs that were connected to an affiliate
//@total_count The total number of affiliate programs that were connected to the affiliate
//@programs The list of connected affiliate programs
//@next_offset The offset for the next request. If empty, then there are no more results
connectedAffiliatePrograms total_count:int32 programs:vector<connectedAffiliateProgram> next_offset:string = ConnectedAffiliatePrograms;


//@description Contains information about a product that can be paid for with an invoice
//@title Product title
//@param_description Product description
//@photo Product photo; may be null
productInfo title:string description:formattedText photo:photo = ProductInfo;


//@description Describes an option for buying Telegram Premium for a user
//@currency ISO 4217 currency code for Telegram Premium subscription payment
//@amount The amount to pay, in the smallest units of the currency
//@discount_percentage The discount associated with this option, as a percentage
//@month_count Number of months the Telegram Premium subscription will be active. Use getPremiumInfoSticker to get the sticker to be used as representation of the Telegram Premium subscription
//@store_product_id Identifier of the store product associated with the option
//@payment_link An internal link to be opened for buying Telegram Premium for the user if store payment isn't possible; may be null if direct payment isn't available
premiumPaymentOption currency:string amount:int53 discount_percentage:int32 month_count:int32 store_product_id:string payment_link:InternalLinkType = PremiumPaymentOption;

//@description Describes an option for buying or upgrading Telegram Premium for self
//@payment_option Information about the payment option
//@is_current True, if this is the currently used Telegram Premium subscription option
//@is_upgrade True, if the payment option can be used to upgrade the existing Telegram Premium subscription
//@last_transaction_id Identifier of the last in-store transaction for the currently used option
premiumStatePaymentOption payment_option:premiumPaymentOption is_current:Bool is_upgrade:Bool last_transaction_id:string = PremiumStatePaymentOption;

//@description Describes an option for gifting Telegram Premium to a user. Use telegramPaymentPurposePremiumGift for out-of-store payments or payments in Telegram Stars
//@currency ISO 4217 currency code for the payment
//@amount The amount to pay, in the smallest units of the currency
//@star_count The alternative Telegram Star amount to pay; 0 if payment in Telegram Stars is not possible
//@discount_percentage The discount associated with this option, as a percentage
//@month_count Number of months the Telegram Premium subscription will be active
//@store_product_id Identifier of the store product associated with the option
//@sticker A sticker to be shown along with the option; may be null if unknown
premiumGiftPaymentOption currency:string amount:int53 star_count:int53 discount_percentage:int32 month_count:int32 store_product_id:string sticker:sticker = PremiumGiftPaymentOption;

//@description Contains a list of options for gifting Telegram Premium to a user @options The list of options sorted by Telegram Premium subscription duration
premiumGiftPaymentOptions options:vector<premiumGiftPaymentOption> = PremiumGiftPaymentOptions;

//@description Describes an option for creating a Telegram Premium giveaway or manual distribution of Telegram Premium among chat members.
//-Use telegramPaymentPurposePremiumGiftCodes or telegramPaymentPurposePremiumGiveaway for out-of-store payments
//@currency ISO 4217 currency code for Telegram Premium gift code payment
//@amount The amount to pay, in the smallest units of the currency
//@winner_count Number of users who will be able to activate the gift codes
//@month_count Number of months the Telegram Premium subscription will be active
//@store_product_id Identifier of the store product associated with the option; may be empty if none
//@store_product_quantity Number of times the store product must be paid for
premiumGiveawayPaymentOption currency:string amount:int53 winner_count:int32 month_count:int32 store_product_id:string store_product_quantity:int32 = PremiumGiveawayPaymentOption;

//@description Contains a list of options for creating a Telegram Premium giveaway or manual distribution of Telegram Premium among chat members @options The list of options
premiumGiveawayPaymentOptions options:vector<premiumGiveawayPaymentOption> = PremiumGiveawayPaymentOptions;

//@description Contains information about a Telegram Premium gift code
//@creator_id Identifier of a chat or a user who created the gift code; may be null if unknown.
//-If null and the code is from a messagePremiumGiftCode message, then creator_id from the message can be used
//@creation_date Point in time (Unix timestamp) when the code was created
//@is_from_giveaway True, if the gift code was created for a giveaway
//@giveaway_message_id Identifier of the corresponding giveaway message in the creator_id chat; may be 0 or an identifier of a deleted message
//@month_count Number of months the Telegram Premium subscription will be active after code activation; 0 if the number of months isn't an integer
//@day_count Number of days the Telegram Premium subscription will be active after code activation
//@user_id Identifier of a user for whom the code was created; 0 if none
//@use_date Point in time (Unix timestamp) when the code was activated; 0 if none
premiumGiftCodeInfo creator_id:MessageSender creation_date:int32 is_from_giveaway:Bool giveaway_message_id:int53 month_count:int32 day_count:int32 user_id:int53 use_date:int32 = PremiumGiftCodeInfo;

//@description Describes an option for buying Telegram Stars. Use telegramPaymentPurposeStars for out-of-store payments
//@currency ISO 4217 currency code for the payment
//@amount The amount to pay, in the smallest units of the currency
//@star_count Number of Telegram Stars that will be purchased
//@store_product_id Identifier of the store product associated with the option; may be empty if none
//@is_additional True, if the option must be shown only in the full list of payment options
starPaymentOption currency:string amount:int53 star_count:int53 store_product_id:string is_additional:Bool = StarPaymentOption;

//@description Contains a list of options for buying Telegram Stars @options The list of options
starPaymentOptions options:vector<starPaymentOption> = StarPaymentOptions;

//@description Describes an option for the number of winners of a Telegram Star giveaway
//@winner_count The number of users who will be chosen as winners
//@won_star_count The number of Telegram Stars that will be won by the winners of the giveaway
//@is_default True, if the option must be chosen by default
starGiveawayWinnerOption winner_count:int32 won_star_count:int53 is_default:Bool = StarGiveawayWinnerOption;

//@description Describes an option for creating a Telegram Star giveaway. Use telegramPaymentPurposeStarGiveaway for out-of-store payments
//@currency ISO 4217 currency code for the payment
//@amount The amount to pay, in the smallest units of the currency
//@star_count Number of Telegram Stars that will be distributed among winners
//@store_product_id Identifier of the store product associated with the option; may be empty if none
//@yearly_boost_count Number of times the chat will be boosted for one year if the option is chosen
//@winner_options Allowed options for the number of giveaway winners
//@is_default True, if the option must be chosen by default
//@is_additional True, if the option must be shown only in the full list of payment options
starGiveawayPaymentOption currency:string amount:int53 star_count:int53 store_product_id:string yearly_boost_count:int32 winner_options:vector<starGiveawayWinnerOption> is_default:Bool is_additional:Bool = StarGiveawayPaymentOption;

//@description Contains a list of options for creating a Telegram Star giveaway @options The list of options
starGiveawayPaymentOptions options:vector<starGiveawayPaymentOption> = StarGiveawayPaymentOptions;


//@description Describes gift types that are accepted by a user
//@unlimited_gifts True, if unlimited regular gifts are accepted
//@limited_gifts True, if limited regular gifts are accepted
//@upgraded_gifts True, if upgraded gifts and regular gifts that can be upgraded for free are accepted
//@gifts_from_channels True, if gifts from channels are accepted subject to other restrictions
//@premium_subscription True, if a Telegram Premium subscription is accepted
acceptedGiftTypes unlimited_gifts:Bool limited_gifts:Bool upgraded_gifts:Bool gifts_from_channels:Bool premium_subscription:Bool = AcceptedGiftTypes;

//@description Contains settings for gift receiving for a user
//@show_gift_button True, if a button for sending a gift to the user or by the user must always be shown in the input field
//@accepted_gift_types Types of gifts accepted by the user; for Telegram Premium users only
giftSettings show_gift_button:Bool accepted_gift_types:acceptedGiftTypes = GiftSettings;


//@description Describes an auction at which a gift can be purchased
//@id Identifier of the auction
//@gifts_per_round Number of gifts distributed in each round
//@start_date Point in time (Unix timestamp) when the auction will start
giftAuction id:string gifts_per_round:int32 start_date:int32 = GiftAuction;

//@description Describes background of a gift
//@center_color Center color in RGB format
//@edge_color Edge color in RGB format
//@text_color Text color in RGB format
giftBackground center_color:int32 edge_color:int32 text_color:int32 = GiftBackground;

//@description Describes the maximum number of times that a specific gift can be purchased
//@total_count The maximum number of times the gift can be purchased
//@remaining_count Number of remaining times the gift can be purchased
giftPurchaseLimits total_count:int32 remaining_count:int32 = GiftPurchaseLimits;

//@description Describes parameters of a unique gift available for resale
//@star_count Resale price of the gift in Telegram Stars
//@gram_cent_count Resale price of the gift in 1/100 of a TON Gram
//@gram_amount Exact resale price of the gift, in the smallest units of TON Grams; must be passed to getGiftOnChainPurchaseTransaction if upgradedGift.uses_on_chain_resale is true
//@gram_only True, if the gift can be bought only using Grams
//@is_fixed_on_chain True, if the gift is sold on-chain using a fixed-price sale contract
//@can_be_managed True, if the sale of the gift is managed by the current user. If upgradedGift.uses_on_chain_resale is true, then the sale can be canceled
//-using getGiftOnChainDelistingTransaction, and the price can be changed using getGiftOnChainListingTransaction if is_fixed_on_chain is true.
//-Otherwise, the price can be changed and the sale can be canceled using setGiftResalePrice
giftResaleParameters star_count:int53 gram_cent_count:int53 gram_amount:int64 gram_only:Bool is_fixed_on_chain:Bool can_be_managed:Bool = GiftResaleParameters;

//@description Describes collection of gifts
//@id Unique identifier of the collection
//@name Name of the collection
//@icon Icon of the collection; may be null if none
//@gift_count Total number of gifts in the collection
giftCollection id:int32 name:string icon:sticker gift_count:int32 = GiftCollection;

//@description Contains a list of gift collections @collections List of gift collections
giftCollections collections:vector<giftCollection> = GiftCollections;


//@class CanSendGiftResult @description Describes whether a gift can be sent now by the current user

//@description The gift can be sent now by the current user
canSendGiftResultOk = CanSendGiftResult;

//@description The gift can't be sent now by the current user @reason Reason to be shown to the user
canSendGiftResultFail reason:formattedText = CanSendGiftResult;


//@class UpgradedGiftOrigin @description Describes origin from which the upgraded gift was obtained

//@description The gift was obtained by upgrading a previously received gift
//@gift_message_id Identifier of the message with the regular gift that was upgraded; may be 0 or an identifier of a deleted message
upgradedGiftOriginUpgrade gift_message_id:int53 = UpgradedGiftOrigin;

//@description The gift was transferred from another owner
upgradedGiftOriginTransfer = UpgradedGiftOrigin;

//@description The gift was bought from another user @price Price paid for the gift
upgradedGiftOriginResale price:GiftResalePrice = UpgradedGiftOrigin;

//@description The minted gift was linked to a user or a chat and isn't owned by the current user. The gift can't be transferred or resold
upgradedGiftOriginBlockchain = UpgradedGiftOrigin;

//@description The sender or receiver of the message has paid for the upgrade of the gift, which has been completed
upgradedGiftOriginPrepaidUpgrade = UpgradedGiftOrigin;

//@description The gift was bought through an offer @price Price paid for the gift
upgradedGiftOriginOffer price:GiftResalePrice = UpgradedGiftOrigin;

//@description The gift was crafted from other gifts
upgradedGiftOriginCraft = UpgradedGiftOrigin;

//@description The gift was bought on the TON blockchain using a fixed-price sale contract @gram_amount Price paid for the gift, in the smallest units of TON Grams
upgradedGiftOriginOnChainResale gram_amount:int64 = UpgradedGiftOrigin;

//@description The gift was bought through an on-chain purchase offer @gram_amount Price paid for the gift, in the smallest units of TON Grams
upgradedGiftOriginOnChainOffer gram_amount:int64 = UpgradedGiftOrigin;


//@class UpgradedGiftAttributeRarity @description Describes rarity of an upgraded gift attribute

//@description The rarity is represented as the numeric frequency of the model
//@per_mille The number of upgraded gifts that receive this attribute for each 1000 gifts upgraded; if 0, then it can be shown as "<0.1%"
upgradedGiftAttributeRarityPerMille per_mille:int32 = UpgradedGiftAttributeRarity;

//@description The attribute is uncommon
upgradedGiftAttributeRarityUncommon = UpgradedGiftAttributeRarity;

//@description The attribute is rare
upgradedGiftAttributeRarityRare = UpgradedGiftAttributeRarity;

//@description The attribute is epic
upgradedGiftAttributeRarityEpic = UpgradedGiftAttributeRarity;

//@description The attribute is legendary
upgradedGiftAttributeRarityLegendary = UpgradedGiftAttributeRarity;


//@description Describes a model of an upgraded gift
//@name Name of the model
//@sticker The sticker representing the upgraded gift
//@rarity The rarity of the model
//@is_crafted True, if the model can be obtained only through gift crafting
upgradedGiftModel name:string sticker:sticker rarity:UpgradedGiftAttributeRarity is_crafted:Bool = UpgradedGiftModel;

//@description Describes a symbol shown on the pattern of an upgraded gift
//@name Name of the symbol
//@sticker The sticker representing the symbol
//@rarity The rarity of the symbol
upgradedGiftSymbol name:string sticker:sticker rarity:UpgradedGiftAttributeRarity = UpgradedGiftSymbol;

//@description Describes colors of a backdrop of an upgraded gift
//@center_color A color in the center of the backdrop in the RGB format
//@edge_color A color on the edges of the backdrop in the RGB format
//@symbol_color A color to be applied for the symbol in the RGB format
//@text_color A color for the text on the backdrop in the RGB format
upgradedGiftBackdropColors center_color:int32 edge_color:int32 symbol_color:int32 text_color:int32 = UpgradedGiftBackdropColors;

//@description Describes a backdrop of an upgraded gift
//@id Unique identifier of the backdrop
//@name Name of the backdrop
//@colors Colors of the backdrop
//@rarity The rarity of the backdrop
upgradedGiftBackdrop id:int32 name:string colors:upgradedGiftBackdropColors rarity:UpgradedGiftAttributeRarity = UpgradedGiftBackdrop;

//@description Describes the original details about the gift
//@sender_id Identifier of the user or the chat that sent the gift; may be null if the gift was private
//@receiver_id Identifier of the user or the chat that received the gift
//@text Message added to the gift
//@date Point in time (Unix timestamp) when the gift was sent
upgradedGiftOriginalDetails sender_id:MessageSender receiver_id:MessageSender text:formattedText date:int32 = UpgradedGiftOriginalDetails;

//@description Contains information about color scheme for user's name, background of empty chat photo, replies to messages, and link previews
//@id Unique identifier of the upgraded gift colors
//@model_custom_emoji_id Custom emoji identifier of the model of the upgraded gift
//@symbol_custom_emoji_id Custom emoji identifier of the symbol of the upgraded gift
//@light_theme_accent_color Accent color to use in light themes in RGB format
//@light_theme_colors The list of 1-3 colors in RGB format, describing the accent color, as expected to be shown in light themes
//@dark_theme_accent_color Accent color to use in dark themes in RGB format
//@dark_theme_colors The list of 1-3 colors in RGB format, describing the accent color, as expected to be shown in dark themes
upgradedGiftColors id:int64 model_custom_emoji_id:int64 symbol_custom_emoji_id:int64 light_theme_accent_color:int32 light_theme_colors:vector<int32> dark_theme_accent_color:int32 dark_theme_colors:vector<int32> = UpgradedGiftColors;

//@description Describes a gift that can be sent to another user or channel chat
//@id Unique identifier of the gift
//@publisher_chat_id Identifier of the chat that published the gift; 0 if none
//@sticker The sticker representing the gift
//@star_count Number of Telegram Stars that must be paid for the gift
//@default_sell_star_count Number of Telegram Stars that can be claimed by the receiver instead of the regular gift by default.
//-If the gift was paid for with just bought Telegram Stars, then the full value can be claimed
//@upgrade_star_count Number of Telegram Stars that must be paid to upgrade the gift; 0 if upgrade isn't possible
//@upgrade_variant_count Number of unique gift variants that are available for the upgraded gift; 0 if unknown
//@has_colors True, if the gift can be used to customize the user's name, and backgrounds of profile photo, reply header, and link preview
//@is_for_birthday True, if the gift is a birthday gift
//@is_premium True, if the gift can be bought only by Telegram Premium subscribers
//@is_new True, if the gift is new and must be marked with a "NEW" badge
//@auction_info Information about the auction at which the gift can be purchased; may be null if the gift can be purchased directly
//@next_send_date Point in time (Unix timestamp) when the gift can next be sent by the current user; may be 0 or a date in the past.
//-If the date is in the future, then call canSendGift to get the reason why the gift can't be sent now
//@user_limits Number of times the gift can be purchased by the current user; may be null if not limited
//@overall_limits Number of times the gift can be purchased by all users; may be null if not limited
//@background Background of the gift; may be null if the gift has no background
//@first_send_date Point in time (Unix timestamp) when the gift was sent for the first time; for sold-out gifts only
//@last_send_date Point in time (Unix timestamp) when the gift was sent for the last time; for sold-out gifts only
gift id:int64 publisher_chat_id:int53 sticker:sticker star_count:int53 default_sell_star_count:int53 upgrade_star_count:int53 upgrade_variant_count:int32 has_colors:Bool is_for_birthday:Bool is_premium:Bool is_new:Bool auction_info:giftAuction next_send_date:int32 user_limits:giftPurchaseLimits overall_limits:giftPurchaseLimits background:giftBackground first_send_date:int32 last_send_date:int32 = Gift;

//@description Describes an upgraded gift that can be transferred to another owner or minted as an NFT on the TON blockchain
//@id Unique identifier of the gift
//@regular_gift_id Unique identifier of the regular gift from which the gift was upgraded; may be 0 for a short period of time for old gifts from the database
//@publisher_chat_id Identifier of the chat that published the gift; 0 if none
//@title The title of the upgraded gift
//@name Unique name of the upgraded gift that can be used with internalLinkTypeUpgradedGift or sendResoldGift
//@number Unique number of the upgraded gift among gifts upgraded from the same gift
//@total_upgraded_count Total number of gifts that were upgraded from the same gift
//@max_upgraded_count The maximum number of gifts that can be upgraded from the same gift
//@is_burned True, if the gift was used to craft another gift
//@is_crafted True, if the gift was crafted from other gifts
//@is_premium True, if the original gift could have been bought only by Telegram Premium subscribers
//@is_theme_available True, if the gift can be used to set a theme in a chat
//@used_theme_chat_id Identifier of the chat for which the gift is used to set a theme; 0 if none or the gift isn't owned by the current user
//@host_id Identifier of the user or the chat to which the minted gift is linked; may be null if none or unknown
//@owner_id Identifier of the user or the chat that owns the upgraded gift; may be null if none or unknown
//@owner_address Address of the gift NFT owner on the TON blockchain; may be empty if none.
//-Append the address to getOption("ton_blockchain_explorer_url") to get a link with information about the address
//@owner_name Name of the owner for the case when the owner identifier and address aren't known
//@gift_address Address of the gift NFT on the TON blockchain; empty if the gift isn't minted.
//-Append the address to getOption("ton_blockchain_explorer_url") to get a link with information about the address
//@can_be_ton_wallet_card_background True, if the gift NFT can be used as background_nft_address in setTonWalletCardStickers
//@model Model of the upgraded gift
//@symbol Symbol of the upgraded gift
//@backdrop Backdrop of the upgraded gift
//@original_details Information about the originally sent gift; may be null if unknown
//@colors Colors that can be set for user's name, background of empty chat photo, replies to messages, and link previews; may be null if none or unknown
//@uses_on_chain_resale True, if the gift must be bought, put up for sale, and delisted using getGiftOnChainPurchaseTransaction, getGiftOnChainListingTransaction,
//-and getGiftOnChainDelistingTransaction; otherwise, sendResoldGift and setGiftResalePrice must be used
//@resale_parameters Resale parameters of the gift; may be null if resale isn't possible
//@fee_basis_points The fee for the sale of the gift, in basis points; 1 basis point is 0.01%; 0 if unknown. The fee is deducted from the price received by the seller
//@can_send_purchase_offer True, if an offer to purchase the gift can be sent using sendGiftPurchaseOffer
//@min_on_chain_purchase_offer_gram_amount The minimum price for an on-chain offer to purchase the gift, in the smallest units of TON Grams; 0 if on-chain purchase offers can't be sent for the gift
//@craft_probability_per_mille Probability that the gift adds to the chance of successful crafting of a new gift; 0 if the gift can't be used for crafting
//@value_currency ISO 4217 currency code of the currency in which the value of the gift is represented; may be empty if unavailable
//@value_amount Estimated value of the gift, in the smallest units of the currency; 0 if unavailable
//@value_usd_amount Estimated value of the gift in USD; in USD cents; 0 if unavailable
upgradedGift id:int64 regular_gift_id:int64 publisher_chat_id:int53 title:string name:string number:int32 total_upgraded_count:int32 max_upgraded_count:int32 is_burned:Bool is_crafted:Bool is_premium:Bool is_theme_available:Bool used_theme_chat_id:int53 host_id:MessageSender owner_id:MessageSender owner_address:string owner_name:string gift_address:string can_be_ton_wallet_card_background:Bool model:upgradedGiftModel symbol:upgradedGiftSymbol backdrop:upgradedGiftBackdrop original_details:upgradedGiftOriginalDetails colors:upgradedGiftColors uses_on_chain_resale:Bool resale_parameters:giftResaleParameters fee_basis_points:int32 can_send_purchase_offer:Bool min_on_chain_purchase_offer_gram_amount:int64 craft_probability_per_mille:int32 value_currency:string value_amount:int53 value_usd_amount:int53 = UpgradedGift;

//@description Contains information about the value of an upgraded gift
//@currency ISO 4217 currency code of the currency in which the prices are represented
//@value Estimated value of the gift, in the smallest units of the currency
//@is_value_average True, if the value is calculated as the average value of similar sold gifts. Otherwise, it is based on the sale price of the gift
//@initial_sale_date Point in time (Unix timestamp) when the corresponding regular gift was originally purchased
//@initial_sale_star_count The Telegram Star amount that was paid for the gift
//@initial_sale_price Initial price of the gift, in the smallest units of the currency
//@last_sale_date Point in time (Unix timestamp) when the upgraded gift was last purchased; 0 if never
//@last_sale_price Last purchase price of the gift, in the smallest units of the currency; 0 if the gift has never been resold
//@is_last_sale_on_fragment True, if the last sale was completed on Fragment
//@min_price The current minimum price of gifts upgraded from the same gift, in the smallest units of the currency; 0 if there are no such gifts
//@average_sale_price The average sale price in the last month of gifts upgraded from the same gift, in the smallest units of the currency; 0 if there were no such sales
//@telegram_listed_gift_count Number of gifts upgraded from the same gift being resold on Telegram
//@fragment_listed_gift_count Number of gifts upgraded from the same gift being resold on Fragment
//@fragment_url The HTTPS link to Fragment for the gift; may be empty if there are no such gifts being sold on Fragment
upgradedGiftValueInfo currency:string value:int53 is_value_average:Bool initial_sale_date:int32 initial_sale_star_count:int53 initial_sale_price:int53 last_sale_date:int32 last_sale_price:int53 is_last_sale_on_fragment:Bool min_price:int53 average_sale_price:int53 telegram_listed_gift_count:int32 fragment_listed_gift_count:int32 fragment_url:string = UpgradedGiftValueInfo;

//@description Contains information needed to deposit an upgraded gift from the TON wallet of the current user to a Telegram account.
//-The gift must be transferred by an internal message from the wallet to nft_address with gram_amount attached and with payload as the message body. Use sendTonWalletTransaction to send the message
//@nft_address Address on the TON blockchain to which the message must be sent
//@payload Body of the NFT transfer message
//@gram_amount The amount that must be attached to the message to cover fees, in the smallest units of TON Grams; the excess amount will be returned to the wallet
upgradedGiftDepositInfo nft_address:string payload:bytes gram_amount:int64 = UpgradedGiftDepositInfo;

//@description Describes initial state of a smart contract on the TON blockchain
//@code Code of the smart contract
//@data Initial data of the smart contract
tonSmartContractInitialState code:bytes data:bytes = TonSmartContractInitialState;

//@description Describes an internal message that must be sent from the TON wallet of the current user. The message must be signed and sent without any changes
//@destination_address Address on the TON blockchain to which the message must be sent
//@gram_amount The amount that must be attached to the message, in the smallest units of TON Grams; already includes all the required amounts
//@send_mode Send mode of the message
//@body Body of the message
//@initial_state Initial state of the smart contract that must be deployed with the message; may be null if none
tonWalletMessage destination_address:string gram_amount:int64 send_mode:int32 body:bytes initial_state:tonSmartContractInitialState = TonWalletMessage;

//@description Contains information about a transaction that must be sent from the TON wallet of the current user to send, accept, or cancel an on-chain gift purchase offer.
//-Use sendTonWalletTransaction with regular_transaction_data and gasless_transaction_data created from message and gasless_message respectively
//-to send the transaction. Successful sending of the transaction doesn't mean that the operation was completed;
//-the result of the operation must be checked in the corresponding messageUpgradedGiftOnChainPurchaseOffer message in the chat 777000
//@offer_address Address of the smart contract of the offer on the TON blockchain
//@expiration_date Point in time (Unix timestamp) when the offer will expire
//@message The message that must be sent for a regular transfer
//@gasless_message The message that must be sent for a gasless transfer; may be null if gasless transfer isn't available
//@rent_budget_amount The amount included in the message for rent of the offer smart contract, in the smallest units of TON Grams; 0 if none
//@execution_allowance_amount The amount included in the message for execution of the offer smart contract, in the smallest units of TON Grams; 0 if none
//@forward_amount The amount forwarded with the gift transfer on acceptance of the offer, in the smallest units of TON Grams; 0 if none
//@fine_amount The expected fine for cancellation of the offer, in the smallest units of TON Grams; 0 if none.
//-The final fine will be known after the cancellation is executed on the TON blockchain
giftOnChainPurchaseOfferTransaction offer_address:string expiration_date:int32 message:tonWalletMessage gasless_message:tonWalletMessage rent_budget_amount:int64 execution_allowance_amount:int64 forward_amount:int64 fine_amount:int64 = GiftOnChainPurchaseOfferTransaction;

//@class GiftOnChainSaleTransaction @description Describes a transaction that must be sent from the TON wallet of the current user

//@description The transaction for a gift sold on-chain on Fragment. The transaction consists of one message, which must be sent to nft_address
//-with gram_amount attached and with payload as the message body. Use sendTonWalletTransaction to send the transaction
//@nft_address Address on the TON blockchain to which the transaction must be sent
//@payload Body of the transaction message; may be empty
//@gram_amount The amount that must be sent with the transaction, in the smallest units of TON Grams
//@is_gasless_transfer_available True, if the transaction can be sent as a gasless transfer
giftOnChainSaleTransactionFragment nft_address:string payload:bytes gram_amount:int64 is_gasless_transfer_available:Bool = GiftOnChainSaleTransaction;

//@description The transaction for a gift sold on-chain using a fixed-price sale contract. All messages must be signed and sent in one transfer in the specified order.
//-Use sendTonWalletTransaction with regular_transaction_data and gasless_transaction_data created from messages and gasless_messages respectively to send the transaction
//@sale_address Address of the sale smart contract on the TON blockchain
//@messages The messages that must be sent for a regular transfer
//@gasless_messages The messages that must be sent for a gasless transfer instead of messages; empty if gasless transfer isn't available
giftOnChainSaleTransactionFixedPrice sale_address:string messages:vector<tonWalletMessage> gasless_messages:vector<tonWalletMessage> = GiftOnChainSaleTransaction;

//@description Contains result of gift upgrading
//@gift The upgraded gift; may be null for bots
//@received_gift_id Unique identifier of the received gift for the current user
//@is_saved True, if the gift is displayed on the user's or the channel's profile page
//@can_be_transferred True, if the gift can be transferred to another owner
//@transfer_star_count Number of Telegram Stars that must be paid to transfer the upgraded gift
//@drop_original_details_star_count Number of Telegram Stars that must be paid to drop the original details of the upgraded gift; 0 if not available
//@next_transfer_date Point in time (Unix timestamp) when the gift can be transferred to another owner; can be in the past; 0 if the gift can be transferred immediately or transfer isn't possible
//@next_resale_date Point in time (Unix timestamp) when the gift can be resold to another user; can be in the past; 0 if the gift can't be resold; only for the receiver of the gift
//@mint_date Point in time (Unix timestamp) when the gift can be minted as an NFT; can be in the past
upgradeGiftResult gift:upgradedGift received_gift_id:string is_saved:Bool can_be_transferred:Bool transfer_star_count:int53 drop_original_details_star_count:int53 next_transfer_date:int32 next_resale_date:int32 mint_date:int32 = UpgradeGiftResult;


//@class CraftGiftResult @description Contains result of gift crafting

//@description Crafting was successful
//@gift The created gift
//@received_gift_id Unique identifier of the received gift for the current user
craftGiftResultSuccess gift:upgradedGift received_gift_id:string = CraftGiftResult;

//@description Crafting isn't possible because one of the gifts can't be used for crafting yet @retry_after Time left before the gift can be used for crafting
craftGiftResultTooEarly retry_after:int32 = CraftGiftResult;

//@description Crafting isn't possible because one of the gifts isn't suitable for crafting
craftGiftResultInvalidGift = CraftGiftResult;

//@description Crafting has failed
craftGiftResultFail = CraftGiftResult;


//@description Describes a gift that is available for purchase
//@gift The gift
//@resale_count Number of gifts that are available for resale
//@min_resale_star_count The minimum price for the gifts available for resale in Telegram Star equivalent; 0 if there are no such gifts
//@title The title of the upgraded gift; empty if the gift isn't available for resale
availableGift gift:gift resale_count:int32 min_resale_star_count:int53 title:string = AvailableGift;

//@description Contains a list of gifts that can be sent to another user or channel chat @gifts The list of gifts
availableGifts gifts:vector<availableGift> = AvailableGifts;


//@description Describes a price that must be paid to upgrade a gift
//@date Point in time (Unix timestamp) when the price will be in effect
//@star_count The Telegram Star amount that must be paid to upgrade the gift
giftUpgradePrice date:int32 star_count:int53 = GiftUpgradePrice;


//@class UpgradedGiftAttributeId @description Contains identifier of an upgraded gift attribute to search for

//@description Identifier of a gift model @sticker_id Identifier of the sticker representing the model
upgradedGiftAttributeIdModel sticker_id:int64 = UpgradedGiftAttributeId;

//@description Identifier of a gift symbol @sticker_id Identifier of the sticker representing the symbol
upgradedGiftAttributeIdSymbol sticker_id:int64 = UpgradedGiftAttributeId;

//@description Identifier of a gift backdrop @backdrop_id Identifier of the backdrop
upgradedGiftAttributeIdBackdrop backdrop_id:int32 = UpgradedGiftAttributeId;


//@description Describes a model of an upgraded gift with the number of gifts found @model The model @total_count Total number of gifts with the model
upgradedGiftModelCount model:upgradedGiftModel total_count:int32 = UpgradedGiftModelCount;

//@description Describes a symbol shown on the pattern of an upgraded gift @symbol The symbol @total_count Total number of gifts with the symbol
upgradedGiftSymbolCount symbol:upgradedGiftSymbol total_count:int32 = UpgradedGiftSymbolCount;

//@description Describes a backdrop of an upgraded gift @backdrop The backdrop @total_count Total number of gifts with the backdrop
upgradedGiftBackdropCount backdrop:upgradedGiftBackdrop total_count:int32 = UpgradedGiftBackdropCount;


//@class GiftForResaleOrder @description Describes order in which upgraded gifts for resale will be sorted

//@description The gifts will be sorted by their price from the lowest to the highest
giftForResaleOrderPrice = GiftForResaleOrder;

//@description The gifts will be sorted by the last date when their price was changed from the newest to the oldest
giftForResaleOrderPriceChangeDate = GiftForResaleOrder;

//@description The gifts will be sorted by their number from the smallest to the largest
giftForResaleOrderNumber = GiftForResaleOrder;


//@description Describes a gift available for resale
//@gift The gift
//@received_gift_id Unique identifier of the received gift for the current user; only for the gifts owned by the current user
giftForResale gift:upgradedGift received_gift_id:string = GiftForResale;

//@description Describes gifts available for resale
//@total_count Approximate total number of gifts found
//@gifts The gifts
//@models Available models; for searchGiftsForResale requests without offset and attributes only
//@symbols Available symbols; for searchGiftsForResale requests without offset and attributes only
//@backdrops Available backdrops; for searchGiftsForResale requests without offset and attributes only
//@next_offset The offset for the next request. If empty, then there are no more results
giftsForResale total_count:int32 gifts:vector<giftForResale> models:vector<upgradedGiftModelCount> symbols:vector<upgradedGiftSymbolCount> backdrops:vector<upgradedGiftBackdropCount> next_offset:string = GiftsForResale;


//@class GiftResaleResult @description Describes result of sending a resold gift

//@description The operation was successfully completed
//@received_gift_id Unique identifier of the received gift; only for the gifts sent to the current user
giftResaleResultOk received_gift_id:string = GiftResaleResult;

//@description The operation has failed because the price has increased. If the price has decreased, then the buying will succeed anyway @price New price for the gift
giftResaleResultPriceIncreased price:GiftResalePrice = GiftResaleResult;


//@class SentGift @description Represents content of a gift received by a user or a channel chat

//@description Regular gift @gift The gift
sentGiftRegular gift:gift = SentGift;

//@description Upgraded gift @gift The gift
sentGiftUpgraded gift:upgradedGift = SentGift;


//@description Represents a gift received by a user or a chat
//@received_gift_id Unique identifier of the received gift for the current user; only for the receiver of the gift
//@sender_id Identifier of a user or a chat that sent the gift; may be null if unknown
//@text Message added to the gift
//@unique_gift_number Unique number of the gift among gifts upgraded from the same gift after upgrade; 0 if yet unassigned
//@is_private True, if the sender and gift text are shown only to the gift receiver; otherwise, everyone is able to see them
//@is_saved True, if the gift is displayed on the chat's profile page; only for the receiver of the gift
//@is_pinned True, if the gift is pinned to the top of the chat's profile page
//@can_be_upgraded True, if the gift is a regular gift that can be upgraded to a unique gift; only for the receiver of the gift
//@can_be_transferred True, if the gift is an upgraded gift that can be transferred to another owner; only for the receiver of the gift
//@can_be_deleted True, if the gift is a regular gift that can be deleted using deleteGift; only for the receiver of the gift
//@was_refunded True, if the gift was refunded and isn't available anymore
//@date Point in time (Unix timestamp) when the gift was sent
//@gift The gift
//@collection_ids Identifiers of collections to which the gift is added; only for the receiver of the gift
//@sell_star_count Number of Telegram Stars that can be claimed by the receiver instead of the regular gift within getOption("gift_sell_period") seconds from its sending;
//-0 if the gift can't be sold by the receiver
//@prepaid_upgrade_star_count Number of Telegram Stars that were paid by the sender for the ability to upgrade the gift
//@is_upgrade_separate True, if the upgrade was bought after the gift was sent. In this case, the prepaid upgrade cost must not be added to the gift cost
//@transfer_star_count Number of Telegram Stars that must be paid to transfer the upgraded gift; only for the receiver of the gift
//@drop_original_details_star_count Number of Telegram Stars that must be paid to drop the original details of the upgraded gift; 0 if not available; only for the receiver of the gift
//@next_transfer_date Point in time (Unix timestamp) when the gift can be transferred to another owner; can be in the past;
//-0 if the gift can be transferred immediately or transfer isn't possible; only for the receiver of the gift
//@next_resale_date Point in time (Unix timestamp) when the gift can be resold to another user; can be in the past; 0 if the gift can't be resold; only for the receiver of the gift
//@mint_date Point in time (Unix timestamp) when the upgraded gift can be minted as an NFT; can be in the past; 0 if the gift can't be minted; only for the receiver of the gift
//@prepaid_upgrade_hash If non-empty, then the user can pay for an upgrade of the gift using buyGiftUpgrade
//@craft_date Point in time (Unix timestamp) when the gift can be used to craft another gift; can be in the past; only for the receiver of the gift
receivedGift received_gift_id:string sender_id:MessageSender text:formattedText unique_gift_number:int32 is_private:Bool is_saved:Bool is_pinned:Bool can_be_upgraded:Bool can_be_transferred:Bool can_be_deleted:Bool was_refunded:Bool date:int32 gift:SentGift collection_ids:vector<int32> sell_star_count:int53 prepaid_upgrade_star_count:int53 is_upgrade_separate:Bool transfer_star_count:int53 drop_original_details_star_count:int53 next_transfer_date:int32 next_resale_date:int32 mint_date:int32 prepaid_upgrade_hash:string craft_date:int32 = ReceivedGift;

//@description Represents a list of gifts received by a user or a chat
//@total_count The total number of received gifts
//@gifts The list of gifts
//@are_notifications_enabled True, if notifications about new gifts of the owner are enabled
//@next_offset The offset for the next request. If empty, then there are no more results
receivedGifts total_count:int32 gifts:vector<receivedGift> are_notifications_enabled:Bool next_offset:string = ReceivedGifts;

//@description Describes chance of the crafted gift to have the backdrop or symbol of one of the original gifts
//@persistence_chance_per_mille The 4 numbers that describe probability of the craft result to have the same attribute as one of the original gifts
//-if 1, 2, 3, or 4 gifts with the attribute are used in the craft. Each number represents the number of crafted gifts with the original attribute per 1000 successful crafts
attributeCraftPersistenceProbability persistence_chance_per_mille:vector<int32> = AttributeCraftPersistenceProbability;

//@description Represents a list of gifts received by a user or a chat
//@total_count The total number of received gifts
//@gifts The list of gifts
//@attribute_persistence_probabilities The 4 objects that describe probabilities of the crafted gift to have the backdrop or symbol of one of the original gifts
//-for the cases when 1-4 gifts are used in the craft respectively
//@next_offset The offset for the next request. If empty, then there are no more results
giftsForCrafting total_count:int32 gifts:vector<receivedGift> attribute_persistence_probabilities:vector<attributeCraftPersistenceProbability> next_offset:string = GiftsForCrafting;

//@description Contains examples of possible upgraded gifts for the given regular gift
//@models Examples of possible models that can be chosen for the gift after upgrade
//@symbols Examples of possible symbols that can be chosen for the gift after upgrade
//@backdrops Examples of possible backdrops that can be chosen for the gift after upgrade
//@prices Examples of price for gift upgrade from the maximum price to the minimum price
//@next_prices Next changes for the price for gift upgrade with more granularity than in prices
giftUpgradePreview models:vector<upgradedGiftModel> symbols:vector<upgradedGiftSymbol> backdrops:vector<upgradedGiftBackdrop> prices:vector<giftUpgradePrice> next_prices:vector<giftUpgradePrice> = GiftUpgradePreview;

//@description Contains all possible variants of upgraded gifts for the given regular gift
//@models Models that can be chosen for the gift after upgrade
//@symbols Symbols that can be chosen for the gift after upgrade
//@backdrops Backdrops that can be chosen for the gift after upgrade
giftUpgradeVariants models:vector<upgradedGiftModel> symbols:vector<upgradedGiftSymbol> backdrops:vector<upgradedGiftBackdrop> = GiftUpgradeVariants;


//@description Describes a bid in an auction
//@star_count The number of Telegram Stars that were put in the bid
//@bid_date Point in time (Unix timestamp) when the bid was made
//@position Position of the bid in the list of all bids
auctionBid star_count:int53 bid_date:int32 position:int32 = AuctionBid;

//@description Describes a bid of the current user in an auction
//@star_count The number of Telegram Stars that were put in the bid
//@bid_date Point in time (Unix timestamp) when the bid was made
//@next_bid_star_count The minimum number of Telegram Stars that can be put for the next bid
//@owner_id Identifier of the user or the chat that will receive the auctioned item.
//-If the auction is opened in the context of another user or chat, then a warning is supposed to be shown to the current user
//@was_returned True, if the bid was returned to the user because it was outbid and can't win anymore
userAuctionBid star_count:int53 bid_date:int32 next_bid_star_count:int53 owner_id:MessageSender was_returned:Bool = UserAuctionBid;

//@description Describes a round of an auction
//@number 1-based number of the round
//@duration Duration of the round, in seconds
//@extend_time The number of seconds for which the round will be extended if there are changes in the top winners
//@top_winner_count The number of top winners who trigger round extension if changed
auctionRound number:int32 duration:int32 extend_time:int32 top_winner_count:int32 = AuctionRound;


//@class AuctionState @description Describes state of an auction

//@description Contains information about an ongoing or scheduled auction
//@start_date Point in time (Unix timestamp) when the auction started or will start
//@end_date Point in time (Unix timestamp) when the auction will end
//@min_bid The minimum possible bid in the auction in Telegram Stars
//@bid_levels A sparse list of bids that were made in the auction
//@top_bidder_user_ids User identifiers of at most 3 users with the largest bids
//@rounds Rounds of the auction in which their duration or extension rules are changed
//@current_round_end_date Point in time (Unix timestamp) when the current round will end
//@current_round_number 1-based number of the current round
//@total_round_count The total number of rounds
//@distributed_item_count The number of items that were purchased at the auction by all users
//@left_item_count The number of items that have to be distributed at the auction
//@acquired_item_count The number of items that were purchased by the current user at the auction
//@user_bid Bid of the current user in the auction; may be null if none
auctionStateActive start_date:int32 end_date:int32 min_bid:int53 bid_levels:vector<auctionBid> top_bidder_user_ids:vector<int53> rounds:vector<auctionRound> current_round_end_date:int32 current_round_number:int32 total_round_count:int32 distributed_item_count:int32 left_item_count:int32 acquired_item_count:int32 user_bid:userAuctionBid = AuctionState;

//@description Contains information about a finished auction
//@start_date Point in time (Unix timestamp) when the auction started
//@end_date Point in time (Unix timestamp) when the auction will end
//@average_price Average price of bought items in Telegram Stars
//@acquired_item_count The number of items that were purchased by the current user at the auction
//@telegram_listed_item_count Number of items from the auction being resold on Telegram
//@fragment_listed_item_count Number of items from the auction being resold on Fragment
//@fragment_url The HTTPS link to Fragment for the resold items; may be empty if there are no such items being sold on Fragment
auctionStateFinished start_date:int32 end_date:int32 average_price:int53 acquired_item_count:int32 telegram_listed_item_count:int32 fragment_listed_item_count:int32 fragment_url:string = AuctionState;


//@description Represents auction state of a gift
//@gift The gift
//@state Auction state of the gift
giftAuctionState gift:gift state:AuctionState = GiftAuctionState;

//@description Represents a gift that was acquired by the current user at an auction
//@receiver_id Receiver of the gift
//@date Point in time (Unix timestamp) when the gift was acquired
//@star_count The number of Telegram Stars that were paid for the gift
//@auction_round_number Identifier of the auction round in which the gift was acquired
//@auction_round_position Position of the user in the round among all auction participants
//@unique_gift_number Unique number of the gift among gifts upgraded from the same gift after upgrade; 0 if yet unassigned
//@text Message added to the gift
//@is_private True, if the sender and gift text are shown only to the gift receiver; otherwise, everyone will be able to see them
giftAuctionAcquiredGift receiver_id:MessageSender date:int32 star_count:int53 auction_round_number:int32 auction_round_position:int32 unique_gift_number:int32 text:formattedText is_private:Bool = GiftAuctionAcquiredGift;

//@description Represents a list of gifts that were acquired by the current user at an auction @gifts The list of acquired gifts
giftAuctionAcquiredGifts gifts:vector<giftAuctionAcquiredGift> = GiftAuctionAcquiredGifts;


//@class TransactionDirection @description Describes direction of transactions in a transaction list

//@description The transaction is incoming and increases the amount of owned currency
transactionDirectionIncoming = TransactionDirection;

//@description The transaction is outgoing and decreases the amount of owned currency
transactionDirectionOutgoing = TransactionDirection;


//@class StarTransactionType @description Describes type of transaction with Telegram Stars

//@description The transaction is a deposit of Telegram Stars from the Premium bot; relevant for regular users only
starTransactionTypePremiumBotDeposit = StarTransactionType;

//@description The transaction is a deposit of Telegram Stars from the App Store; relevant for regular users only
starTransactionTypeAppStoreDeposit = StarTransactionType;

//@description The transaction is a deposit of Telegram Stars from Google Play; relevant for regular users only
starTransactionTypeGooglePlayDeposit = StarTransactionType;

//@description The transaction is a deposit of Telegram Stars from Fragment; relevant for regular users and bots only
starTransactionTypeFragmentDeposit = StarTransactionType;

//@description The transaction is a deposit of Telegram Stars by another user; relevant for regular users only
//@user_id Identifier of the user who gifted Telegram Stars; 0 if the user was anonymous
//@sticker The sticker to be shown in the transaction information; may be null if unknown
starTransactionTypeUserDeposit user_id:int53 sticker:sticker = StarTransactionType;

//@description The transaction is a deposit of Telegram Stars from a giveaway; relevant for regular users only
//@chat_id Identifier of a supergroup or a channel chat that created the giveaway
//@giveaway_message_id Identifier of the message with the giveaway; may be 0 or an identifier of a deleted message
starTransactionTypeGiveawayDeposit chat_id:int53 giveaway_message_id:int53 = StarTransactionType;

//@description The transaction is a withdrawal of earned Telegram Stars to Fragment; relevant for regular users, bots, and supergroup and channel chats only
//@withdrawal_state State of the withdrawal; may be null for refunds from Fragment
starTransactionTypeFragmentWithdrawal withdrawal_state:RevenueWithdrawalState = StarTransactionType;

//@description The transaction is a withdrawal of earned Telegram Stars to the Telegram Ad platform; relevant for bots and channel chats only
starTransactionTypeTelegramAdsWithdrawal = StarTransactionType;

//@description The transaction is a payment for Telegram API usage; relevant for bots only @request_count The number of billed requests
starTransactionTypeTelegramApiUsage request_count:int32 = StarTransactionType;

//@description The transaction is a purchase of paid media from a bot or a business account by the current user; relevant for regular users only
//@user_id Identifier of the bot or the business account user who sent the paid media
//@media The bought media if the transaction wasn't refunded
starTransactionTypeBotPaidMediaPurchase user_id:int53 media:vector<PaidMedia> = StarTransactionType;

//@description The transaction is a sale of paid media by the bot or a business account managed by the bot; relevant for bots only
//@user_id Identifier of the user who bought the media
//@media The bought media
//@payload Bot-provided payload
//@affiliate Information about the affiliate that received commission from the transaction; may be null if none
starTransactionTypeBotPaidMediaSale user_id:int53 media:vector<PaidMedia> payload:string affiliate:affiliateInfo = StarTransactionType;

//@description The transaction is a purchase of paid media from a channel by the current user; relevant for regular users only
//@chat_id Identifier of the channel chat that sent the paid media
//@message_id Identifier of the corresponding message with paid media; may be 0 or an identifier of a deleted message
//@media The bought media if the transaction wasn't refunded
starTransactionTypeChannelPaidMediaPurchase chat_id:int53 message_id:int53 media:vector<PaidMedia> = StarTransactionType;

//@description The transaction is a sale of paid media by the channel chat; relevant for channel chats only
//@user_id Identifier of the user who bought the media
//@message_id Identifier of the corresponding message with paid media; may be 0 or an identifier of a deleted message
//@media The bought media
starTransactionTypeChannelPaidMediaSale user_id:int53 message_id:int53 media:vector<PaidMedia> = StarTransactionType;

//@description The transaction is a purchase of a product from a bot or a business account by the current user; relevant for regular users only
//@user_id Identifier of the bot or the business account user who created the invoice
//@product_info Information about the bought product
starTransactionTypeBotInvoicePurchase user_id:int53 product_info:productInfo = StarTransactionType;

//@description The transaction is a sale of a product by the bot; relevant for bots only
//@user_id Identifier of the user who bought the product
//@product_info Information about the bought product
//@invoice_payload Invoice payload
//@affiliate Information about the affiliate that received commission from the transaction; may be null if none
starTransactionTypeBotInvoiceSale user_id:int53 product_info:productInfo invoice_payload:bytes affiliate:affiliateInfo = StarTransactionType;

//@description The transaction is a purchase of a subscription from a bot or a business account by the current user; relevant for regular users only
//@user_id Identifier of the bot or the business account user who created the subscription link
//@subscription_period The number of seconds between consecutive Telegram Star debits
//@product_info Information about the bought subscription; may be null if no information about the subscription is available
starTransactionTypeBotSubscriptionPurchase user_id:int53 subscription_period:int32 product_info:productInfo = StarTransactionType;

//@description The transaction is a sale of a subscription by the bot; relevant for bots only
//@user_id Identifier of the user who bought the subscription
//@subscription_period The number of seconds between consecutive Telegram Star debits
//@product_info Information about the bought subscription; may be null if no information about the subscription is available
//@invoice_payload Invoice payload
//@affiliate Information about the affiliate that received commission from the transaction; may be null if none
starTransactionTypeBotSubscriptionSale user_id:int53 subscription_period:int32 product_info:productInfo invoice_payload:bytes affiliate:affiliateInfo = StarTransactionType;

//@description The transaction is a purchase of a subscription to a channel chat by the current user; relevant for regular users only
//@chat_id Identifier of the channel chat that created the subscription
//@subscription_period The number of seconds between consecutive Telegram Star debits
starTransactionTypeChannelSubscriptionPurchase chat_id:int53 subscription_period:int32 = StarTransactionType;

//@description The transaction is a sale of a subscription by the channel chat; relevant for channel chats only
//@user_id Identifier of the user who bought the subscription
//@subscription_period The number of seconds between consecutive Telegram Star debits
starTransactionTypeChannelSubscriptionSale user_id:int53 subscription_period:int32 = StarTransactionType;

//@description The transaction is a bid on a gift auction; relevant for regular users only @owner_id Identifier of the user who will receive the gift @gift The gift
starTransactionTypeGiftAuctionBid owner_id:MessageSender gift:gift = StarTransactionType;

//@description The transaction is a purchase of a regular gift; relevant for regular users and bots only
//@owner_id Identifier of the user or the channel that received the gift
//@gift The gift
starTransactionTypeGiftPurchase owner_id:MessageSender gift:gift = StarTransactionType;

//@description The transaction is an offer of gift purchase; relevant for regular users only @gift The gift
starTransactionTypeGiftPurchaseOffer gift:upgradedGift = StarTransactionType;

//@description The transaction is a transfer of an upgraded gift; relevant for regular users only
//@owner_id Identifier of the user or the channel that received the gift
//@gift The gift
starTransactionTypeGiftTransfer owner_id:MessageSender gift:upgradedGift = StarTransactionType;

//@description The transaction is a drop of the original details of an upgraded gift; relevant for regular users only
//@owner_id Identifier of the user or the channel that owns the gift
//@gift The gift
starTransactionTypeGiftOriginalDetailsDrop owner_id:MessageSender gift:upgradedGift = StarTransactionType;

//@description The transaction is a sale of a received gift; relevant for regular users and channel chats only @user_id Identifier of the user who sent the gift @gift The gift
starTransactionTypeGiftSale user_id:int53 gift:gift = StarTransactionType;

//@description The transaction is an upgrade of a gift; relevant for regular users only @user_id Identifier of the user who initially sent the gift @gift The upgraded gift
starTransactionTypeGiftUpgrade user_id:int53 gift:upgradedGift = StarTransactionType;

//@description The transaction is a purchase of an upgrade of a gift owned by another user or channel; relevant for regular users only
//@owner_id Owner of the upgraded gift
//@gift The gift
starTransactionTypeGiftUpgradePurchase owner_id:MessageSender gift:gift = StarTransactionType;

//@description The transaction is a purchase of an upgraded gift for some user or channel; relevant for regular users only
//@user_id Identifier of the user who sold the gift
//@gift The gift
starTransactionTypeUpgradedGiftPurchase user_id:int53 gift:upgradedGift = StarTransactionType;

//@description The transaction is a sale of an upgraded gift; relevant for regular users only
//@user_id Identifier of the user who bought the gift
//@gift The gift
//@commission_per_mille The number of Telegram Stars received by Telegram for each 1000 Telegram Stars received by the seller of the gift
//@commission_star_amount The Telegram Star amount that was received by Telegram; can be negative for refunds
//@via_offer True, if the gift was sold through a purchase offer
starTransactionTypeUpgradedGiftSale user_id:int53 gift:upgradedGift commission_per_mille:int32 commission_star_amount:starAmount via_offer:Bool = StarTransactionType;

//@description The transaction is the sending of a paid reaction to a message in a channel chat by the current user; relevant for regular users only
//@chat_id Identifier of the channel chat
//@message_id Identifier of the message that was reacted to; may be 0 or an identifier of a deleted message
starTransactionTypeChannelPaidReactionSend chat_id:int53 message_id:int53 = StarTransactionType;

//@description The transaction is the receiving of a paid reaction to a message by the channel chat; relevant for channel chats only
//@user_id Identifier of the user who added the paid reaction
//@message_id Identifier of the message that was reacted to; may be 0 or an identifier of a deleted message
starTransactionTypeChannelPaidReactionReceive user_id:int53 message_id:int53 = StarTransactionType;

//@description The transaction is the receiving of a commission from an affiliate program; relevant for regular users, bots, and channel chats only
//@chat_id Identifier of the chat that created the affiliate program
//@commission_per_mille The number of Telegram Stars received by the affiliate for each 1000 Telegram Stars received by the program owner
starTransactionTypeAffiliateProgramCommission chat_id:int53 commission_per_mille:int32 = StarTransactionType;

//@description The transaction is the sending of a paid message; relevant for regular users only
//@chat_id Identifier of the chat that received the payment
//@message_count Number of sent paid messages
starTransactionTypePaidMessageSend chat_id:int53 message_count:int32 = StarTransactionType;

//@description The transaction is the receiving of a paid message; relevant for regular users and supergroup and channel chats only
//@sender_id Identifier of the sender of the message
//@message_count Number of received paid messages
//@commission_per_mille The number of Telegram Stars received by Telegram for each 1000 Telegram Stars paid for message sending
//@commission_star_amount The Telegram Star amount that was received by Telegram; can be negative for refunds
starTransactionTypePaidMessageReceive sender_id:MessageSender message_count:int32 commission_per_mille:int32 commission_star_amount:starAmount = StarTransactionType;

//@description The transaction is the sending of a paid group call message; relevant for regular users only @chat_id Identifier of the chat that received the payment
starTransactionTypePaidGroupCallMessageSend chat_id:int53 = StarTransactionType;

//@description The transaction is the receiving of a paid group call message; relevant for regular users and channel chats only
//@sender_id Identifier of the sender of the message
//@commission_per_mille The number of Telegram Stars received by Telegram for each 1000 Telegram Stars paid for message sending
//@commission_star_amount The Telegram Star amount that was received by Telegram; can be negative for refunds
starTransactionTypePaidGroupCallMessageReceive sender_id:MessageSender commission_per_mille:int32 commission_star_amount:starAmount = StarTransactionType;

//@description The transaction is the sending of a paid group call reaction; relevant for regular users only @chat_id Identifier of the chat that received the payment
starTransactionTypePaidGroupCallReactionSend chat_id:int53 = StarTransactionType;

//@description The transaction is the receiving of a paid group call reaction; relevant for regular users and channel chats only
//@sender_id Identifier of the sender of the reaction
//@commission_per_mille The number of Telegram Stars received by Telegram for each 1000 Telegram Stars paid for reaction sending
//@commission_star_amount The Telegram Star amount that was received by Telegram; can be negative for refunds
starTransactionTypePaidGroupCallReactionReceive sender_id:MessageSender commission_per_mille:int32 commission_star_amount:starAmount = StarTransactionType;

//@description The transaction is a payment for a suggested post; relevant for regular users only
//@chat_id Identifier of the channel chat that posted the post
starTransactionTypeSuggestedPostPaymentSend chat_id:int53 = StarTransactionType;

//@description The transaction is the receiving of a payment for a suggested post by the channel chat; relevant for channel chats only
//@user_id Identifier of the user who paid for the suggested post
starTransactionTypeSuggestedPostPaymentReceive user_id:int53 = StarTransactionType;

//@description The transaction is a purchase of a Telegram Premium subscription; relevant for regular users and bots only
//@user_id Identifier of the user who received the Telegram Premium subscription
//@month_count Number of months the Telegram Premium subscription will be active
//@sticker A sticker to be shown in the transaction information; may be null if unknown
starTransactionTypePremiumPurchase user_id:int53 month_count:int32 sticker:sticker = StarTransactionType;

//@description The transaction is a transfer of Telegram Stars to a business bot; relevant for regular users only @user_id Identifier of the bot that received Telegram Stars
starTransactionTypeBusinessBotTransferSend user_id:int53 = StarTransactionType;

//@description The transaction is a transfer of Telegram Stars from a business account; relevant for bots only @user_id Identifier of the user who sent Telegram Stars
starTransactionTypeBusinessBotTransferReceive user_id:int53 = StarTransactionType;

//@description The transaction is a payment for search of posts in public Telegram channels; relevant for regular users only
starTransactionTypePublicPostSearch = StarTransactionType;

//@description The transaction is a transaction of an unsupported type
starTransactionTypeUnsupported = StarTransactionType;


//@description Represents a transaction changing the amount of owned Telegram Stars
//@id Unique identifier of the transaction
//@star_amount The amount of added owned Telegram Stars; negative for outgoing transactions
//@is_refund True, if the transaction is a refund of a previous transaction
//@date Point in time (Unix timestamp) when the transaction was completed
//@type Type of the transaction
starTransaction id:string star_amount:starAmount is_refund:Bool date:int32 type:StarTransactionType = StarTransaction;

//@description Represents a list of Telegram Star transactions
//@star_amount The amount of owned Telegram Stars
//@transactions List of transactions with Telegram Stars
//@next_offset The offset for the next request. If empty, then there are no more results
starTransactions star_amount:starAmount transactions:vector<starTransaction> next_offset:string = StarTransactions;


//@class TonTransactionType @description Describes type of transaction with TON Grams

//@description The transaction is a deposit of Grams from Fragment
//@is_gift True, if the transaction is a gift from another user
//@sticker The sticker to be shown in the transaction information; may be null if unknown
tonTransactionTypeFragmentDeposit is_gift:Bool sticker:sticker = TonTransactionType;

//@description The transaction is a withdrawal of earned Grams to Fragment @withdrawal_state State of the withdrawal; may be null for refunds from Fragment
tonTransactionTypeFragmentWithdrawal withdrawal_state:RevenueWithdrawalState = TonTransactionType;

//@description The transaction is a payment for a suggested post @chat_id Identifier of the channel chat that posted the post
tonTransactionTypeSuggestedPostPayment chat_id:int53 = TonTransactionType;

//@description The transaction is an offer of gift purchase @gift The gift
tonTransactionTypeGiftPurchaseOffer gift:upgradedGift = TonTransactionType;

//@description The transaction is a purchase of an upgraded gift for some user or channel @user_id Identifier of the user who sold the gift @gift The gift
tonTransactionTypeUpgradedGiftPurchase user_id:int53 gift:upgradedGift = TonTransactionType;

//@description The transaction is a sale of an upgraded gift
//@user_id Identifier of the user who bought the gift
//@gift The gift
//@commission_per_mille The number of Grams received by Telegram for each 1000 Grams received by the seller of the gift
//@commission_gram_amount The Gram amount that was received by Telegram, in the smallest units of the currency
//@via_offer True, if the gift was sold through a purchase offer
tonTransactionTypeUpgradedGiftSale user_id:int53 gift:upgradedGift commission_per_mille:int32 commission_gram_amount:int53 via_offer:Bool = TonTransactionType;

//@description The transaction is a payment for a stake dice throw
tonTransactionTypeStakeDiceStake = TonTransactionType;

//@description The transaction is a payment for a successful stake dice throw
tonTransactionTypeStakeDicePayout = TonTransactionType;

//@description The transaction is a transaction of an unsupported type
tonTransactionTypeUnsupported = TonTransactionType;


//@description Represents a transaction changing the amount of owned TON Grams
//@id Unique identifier of the transaction
//@gram_amount The added amount, in the smallest units of TON Grams; negative for outgoing transactions
//@is_refund True, if the transaction is a refund of a previous transaction
//@date Point in time (Unix timestamp) when the transaction was completed
//@type Type of the transaction
tonTransaction id:string gram_amount:int53 is_refund:Bool date:int32 type:TonTransactionType = TonTransaction;

//@description Represents a list of TON Gram transactions
//@gram_amount The total owned amount, in the smallest units of TON Grams
//@transactions List of Gram transactions
//@next_offset The offset for the next request. If empty, then there are no more results
tonTransactions gram_amount:int53 transactions:vector<tonTransaction> next_offset:string = TonTransactions;


//@class TonCenterApiRequestType @description Describes a type of request to the TON Center API

//@description A GET request @query URL-encoded query of the request
tonCenterApiRequestTypeGet query:string = TonCenterApiRequestType;

//@description A POST request @payload Payload of the request
tonCenterApiRequestTypePost payload:string = TonCenterApiRequestType;


//@class TonWalletTransferReceiver @description Represents expected receiver of a TON wallet transfer

//@description The receiver is specified by its username @username Username of the user. Use searchPublicChat to find the user, check that it is a regular user,
//-and then use createUserTonWallet to get information about the user's TON wallet
tonWalletTransferReceiverUser username:string = TonWalletTransferReceiver;

//@description The receiver is specified by its address @address Address of the receiver. Use getAddressTonWallet to get information about the user's TON wallet
tonWalletTransferReceiverAddress address:string = TonWalletTransferReceiver;


//@description Contains an HTTP URL for the TON Center Streaming API @url The URL @expires_in Time after which the URL expires
tonCenterStreamingApiUrl url:string expires_in:int32 = TonCenterStreamingApiUrl;

//@description Describes balance of the current user in the bot https://t.me/walt
//@has_balance True, if the user has a positive TON Gram balance
//@url The URL to open to launch the bot; may be empty if none
walletBotBalance has_balance:Bool url:string = WalletBotBalance;

//@description Contains TON wallet address of a user
//@user_id Identifier of the user; 0 if unknown
//@wallet_address Address of the user's wallet on the TON blockchain
//@public_key Public key of the user
userTonWalletAddress user_id:int53 wallet_address:string public_key:bytes = UserTonWalletAddress;

//@description Represents a list of TON wallet addresses of users @addresses A list of TON wallet addresses
userTonWalletAddresses addresses:vector<userTonWalletAddress> = UserTonWalletAddresses;

//@description Represents a challenge for TON wallet ownership proof
//@payload Payload of the challenge
//@domain Domain of the proof requester
tonWalletOwnershipProofChallenge payload:string domain:string = TonWalletOwnershipProofChallenge;

//@description Represents a proof of TON wallet ownership
//@public_key Public key of the wallet
//@timestamp The current Unix timestamp that was used to create the proof
//@signature The signature proving the ownership
tonWalletOwnershipProof public_key:bytes timestamp:int32 signature:bytes = TonWalletOwnershipProof;

//@description Contains the secret phrase of a TON wallet @secret_phrase The secret phrase as a space-separated list of words
tonWalletSecretPhrase secret_phrase:string = TonWalletSecretPhrase;

//@description Represents state of gasless transfers for the current user
//@left_count Number of remaining gasless transfers. The daily available number of gasless transfers is available as getOption("ton_wallet_gasless_transfer_daily_count_max")
//@reset_date Point in time (Unix timestamp) when the number of remaining transfers will be reset; 0 if never
//@relayer_address Address of the relayer for gasless transfers; may be empty if unavailable
tonWalletGaslessTransfersInfo left_count:int32 reset_date:int32 relayer_address:string = TonWalletGaslessTransfersInfo;

//@description Describes exchange rate of a currency to USD
//@currency ISO 4217 currency code of the payment currency
//@rate Exchange rate of the currency to USD
currencyExchangeRate currency:string rate:double = CurrencyExchangeRate;

//@description Represents a list of currency exchange rates @rates A list of currency exchange rates
currencyExchangeRates rates:vector<currencyExchangeRate> = CurrencyExchangeRates;

//@description Describes an on-ramp provider
//@id Unique identifier of the provider
//@name Name of the provider
//@cryptocurrencies List of cryptocurrencies supported by the provider
//@supports_base_currencies True, if the provider supports base currencies and can be used in the method getOnRampProviderBaseCurrencies
//@supports_limits True, if the provider supports limits retrieval using the method getOnRampPaymentLimits
//@supports_quote True, if the provider supports quote retrieval using the method getOnRampPaymentQuote
onRampProvider id:string name:string cryptocurrencies:vector<string> supports_base_currencies:Bool supports_limits:Bool supports_quote:Bool = OnRampProvider;

//@description Represents a list of on-ramp providers @providers A list of providers
onRampProviders providers:vector<onRampProvider> = OnRampProviders;

//@description Represents a list of currencies @currencies A list of ISO 4217 currency codes
currencies currencies:vector<string> = Currencies;

//@description Describes a payment method of an on-ramp provider
//@name Name of the method
//@is_available True, if the method is available to the user
onRampPaymentMethod name:string is_available:Bool = OnRampPaymentMethod;

//@description Describes availability of cryptocurrency purchase through an on-ramp provider
//@is_allowed True, if the current user can use the provider
//@is_purchase_allowed True, if the current user can purchase through the provider
//@methods The list of available payment methods
//@country_code A two-letter ISO 3166-1 alpha-2 country code of the current user's country
//@state Code of the state of the current user; may be empty if unknown
onRampPaymentAvailability is_allowed:Bool is_purchase_allowed:Bool methods:vector<onRampPaymentMethod> country_code:string state:string = OnRampPaymentAvailability;

//@description Describes limits for an on-ramp purchase
//@payment_method The payment method to be used
//@base_currency_min_amount The minimum allowed amount of the base currency
//@base_currency_max_amount The maximum allowed amount of the base currency
//@cryptocurrency_min_amount The minimum allowed amount of the bought cryptocurrency
//@cryptocurrency_max_amount The maximum allowed amount of the bought cryptocurrency
onRampPaymentLimits payment_method:string base_currency_min_amount:string base_currency_max_amount:string cryptocurrency_min_amount:string cryptocurrency_max_amount:string = OnRampPaymentLimits;

//@description Describes a quote for an on-ramp purchase
//@payment_method The payment method to be used
//@expiration_date Point in time (Unix timestamp) when the quote will expire
//@base_currency_amount Paid amount of the base currency
//@cryptocurrency_amount Purchased amount of the cryptocurrency
//@cryptocurrency_price The price of the cryptocurrency
//@fee_amount Fee amount
//@extra_fee_amount Extra fee amount
//@network_fee_amount Network fee amount
//@total_amount Total paid amount
onRampPaymentQuote payment_method:string expiration_date:int32 base_currency_amount:string cryptocurrency_amount:string cryptocurrency_price:string fee_amount:string extra_fee_amount:string network_fee_amount:string total_amount:string = OnRampPaymentQuote;

//@description Describes a session for an on-ramp purchase
//@session_id Identifier of the session
//@expiration_date Point in time (Unix timestamp) when the session will expire
//@url HTTPS URL to be opened in a WebView to complete the purchase
onRampPaymentSession session_id:string expiration_date:int32 url:string = OnRampPaymentSession;

//@description Describes state of the wallet of the current user on the TON blockchain
//@address Address of the wallet; may be empty if none
//@public_key Public key of the wallet; may be empty if none
//@gram_amount The total owned amount, in the smallest units of TON Grams
//@is_being_created True, if the wallet is being created
//@is_backup_enabled True, if backup for the wallet key is enabled
//@can_enable_backup True, if the user can enable backup for the wallet key
//@can_export_phrase True, if the wallet key can be exported using getTonWalletSecretPhrase
tonWalletState address:string public_key:bytes gram_amount:int64 is_being_created:Bool is_backup_enabled:Bool can_enable_backup:Bool can_export_phrase:Bool = TonWalletState;

//@description Represents an attribute of an NFT on the TON blockchain
//@trait_type Trait type
//@value Value of the attribute
tonNftAttribute trait_type:string value:string = TonNftAttribute;

//@description Represents an NFT on the TON blockchain
//@collection_address Address of the collection to which the NFT belongs; may be empty if unknown
//@address Address of the NFT
//@owner_address Address of the owner of the NFT
//@index Index of the NFT among all NFTs from the collection as a decimal number
//@name Name of the NFT
//@param_description Description of the NFT
//@image Image of the NFT; may be null if none
//@thumbnail Thumbnail of the NFT; may be null if none
//@content Content of the NFT; may be null if none
//@sticker Sticker of the NFT; may be null if none
//@attributes Attributes of the NFT
//@extra Additional data about the NFT; may be null if none
//@gift The upgraded gift corresponding to the NFT; may be null if none. Information about the owner of the gift isn't available.
//-Original details of the gift are available only to the sender and the receiver of the original gift
tonNft collection_address:string address:string owner_address:string index:string name:string description:string image:photoSize thumbnail:photoSize content:document sticker:sticker attributes:vector<tonNftAttribute> extra:JsonValue gift:upgradedGift = TonNft;

//@description Represents a list of TON NFTs
//@nfts List of NFTs
//@next_offset The offset for the next request. If empty, then there are no more results
tonNfts nfts:vector<tonNft> next_offset:string = TonNfts;

//@description Describes a sticker on a TON wallet card
//@position Position of the sticker on the card
//@nft The NFT shown as the sticker. If nft.gift is non-null, then it is enough to draw the sticker and there is no need to download the media of the NFT
tonWalletCardSticker position:areaPosition nft:tonNft = TonWalletCardSticker;

//@description Describes a TON wallet card, which is shown on the profile page of a user to everyone
//@address Address of the wallet
//@gram_amount Balance of the wallet, in the smallest units of TON Grams; may be slightly outdated
//@stickers Stickers placed on the card
//@background_nft_address Address of the NFT of one of the stickers, whose colors must be used for the card background; may be empty if the default background must be used
tonWalletCard address:string gram_amount:int64 stickers:vector<tonWalletCardSticker> background_nft_address:string = TonWalletCard;

//@description Contains information about staking of TON Grams from the TON wallet of the current user
//@is_halted True, if staking is temporarily halted; all staking operations are unavailable
//@are_deposits_closed True, if new deposits aren't accepted; staked TON Grams can still be withdrawn
//@annual_rate Estimated annual rate of return for the current staking round as a fraction; for example, 0.114 means 11.4% per year. The rate isn't guaranteed
//@staked_amount The current value of staked TON Grams, in the smallest units of TON Grams; grows automatically as staking rewards are received
//@available_amount The part of staked_amount that can be withdrawn immediately, in the smallest units of TON Grams
//@pending_amount The amount that will be automatically received after the end of the current staking round, in the smallest units of TON Grams
//@round_close_date Point in time (Unix timestamp) when the current staking round ends
tonWalletStakingInfo is_halted:Bool are_deposits_closed:Bool annual_rate:double staked_amount:int64 available_amount:int64 pending_amount:int64 round_close_date:int32 = TonWalletStakingInfo;

//@description Describes a staking transaction that must be sent from the TON wallet of the current user.
//-The transaction must be signed with the default send mode for regular transfers and sent using sendTonWalletTransaction
//@destination_address Address on the TON blockchain to which the message must be sent
//@gram_amount The amount that must be attached to the message, in the smallest units of TON Grams; must be used without any changes
//@body Body of the message
tonWalletStakingTransaction destination_address:string gram_amount:int64 body:bytes = TonWalletStakingTransaction;

//@description Describes a sticker to be placed on the TON wallet card of the current user
//@position Position of the sticker on the card
//@nft_address Address of an NFT owned by the wallet, which is an upgraded gift; use getTonWalletNfts to get the list of owned NFTs
inputTonWalletCardSticker position:areaPosition nft_address:string = InputTonWalletCardSticker;

//@description Contains a list of names of upgraded gift collections. The name of the collection of an upgraded gift is the part of upgradedGift.name before the last "-"
//@names The names
upgradedGiftCollectionNames names:vector<string> = UpgradedGiftCollectionNames;


//@class TonWalletTransactionState @description Describes state of a transaction with a TON wallet

//@description The transaction succeeded @tx_hash Hash of the transaction
tonWalletTransactionStateSucceeded tx_hash:string = TonWalletTransactionState;

//@description The transaction failed
tonWalletTransactionStateFailed = TonWalletTransactionState;


//@class TonWalletTransactionType @description Describes type of transaction with a TON wallet

//@description The transaction is a deposit from an on-ramp provider
//@amount The received amount, in the smallest units of TON Grams
//@provider_name Name of the on-ramp provider
tonWalletTransactionTypeOnRampDeposit amount:int64 provider_name:string = TonWalletTransactionType;

//@description A transfer of TON Grams to or from the wallet
//@amount The received amount, in the smallest units of TON Grams; negative for outgoing transactions
//@is_gasless True, if the fee was paid by Telegram
//@comment Comment added to the transaction
//@is_comment_encrypted True, if the comment is encrypted and must be decrypted using the user's private key
tonWalletTransactionTypeTransfer amount:int64 is_gasless:Bool comment:string is_comment_encrypted:Bool = TonWalletTransactionType;

//@description A transfer of a TON NFT to or from the wallet
//@nft The transferred NFT
//@is_outgoing True, if the transfer is outgoing
//@comment Comment added to the transaction
//@is_comment_encrypted True, if the comment is encrypted and must be decrypted using the user's private key
tonWalletTransactionTypeNftTransfer nft:tonNft is_outgoing:Bool comment:string is_comment_encrypted:Bool = TonWalletTransactionType;

//@description A Telegram gift was minted as a TON NFT directly to the wallet, or a minted gift was linked to or unlinked from a Telegram account.
//-Information about the other user isn't available
//@nft The minted or transferred NFT
//@is_outgoing True, if the transfer is from the wallet to Telegram
//@is_saved True, if the gift was displayed on the current user's profile page before or after the transfer
tonWalletTransactionTypeTelegramGiftTransfer nft:tonNft is_outgoing:Bool is_saved:Bool = TonWalletTransactionType;

//@description A Telegram gift was bought on the TON blockchain
//@nft The bought NFT; may be null if unknown
//@amount The amount paid for the gift, in the smallest units of TON Grams; always negative
tonWalletTransactionTypeTelegramGiftPurchase nft:tonNft amount:int64 = TonWalletTransactionType;

//@description A Telegram gift was sold on the TON blockchain
//@nft The sold NFT; may be null if unknown
//@amount The amount received for the gift, in the smallest units of TON Grams
tonWalletTransactionTypeTelegramGiftSale nft:tonNft amount:int64 = TonWalletTransactionType;

//@description A Telegram gift was put up for sale on the TON blockchain or its price was changed
//@nft The NFT put up for sale; may be null if unknown
//@old_price The previous price of the gift, in the smallest units of TON Grams; 0 if the gift wasn't on sale before
//@price The new price of the gift, in the smallest units of TON Grams
//@amount The cost of the action including refunds, in the smallest units of TON Grams; negative for outgoing transactions
tonWalletTransactionTypeTelegramGiftListing nft:tonNft old_price:int64 price:int64 amount:int64 = TonWalletTransactionType;

//@description A Telegram gift was removed from sale on the TON blockchain
//@nft The NFT removed from sale; may be null if unknown
//@amount The cost of the action including refunds, in the smallest units of TON Grams; negative for outgoing transactions
tonWalletTransactionTypeTelegramGiftDelisting nft:tonNft amount:int64 = TonWalletTransactionType;

//@description An offer to buy a Telegram gift was created on the TON blockchain and the funds were placed in escrow
//@nft The NFT for which the offer was created; may be null if unknown
//@offer_address Address of the smart contract of the offer on the TON blockchain; the same for all transactions related to the offer
//@counterparty_address Address of the seller on the TON blockchain; may be empty if unknown
//@price The offered price for the NFT without the service fee and blockchain fees, in the smallest units of TON Grams
//@amount The total amount placed in escrow, including the price, the service fee, and the rent and execution fees, in the smallest units of TON Grams
//@service_fee_amount The service fee for the offer, in the smallest units of TON Grams; included in amount
//@expiration_date Point in time (Unix timestamp) when the offer expires; 0 if unknown
tonWalletTransactionTypeTelegramGiftOfferCreation nft:tonNft offer_address:string counterparty_address:string price:int64 amount:int64 service_fee_amount:int64 expiration_date:int32 = TonWalletTransactionType;

//@description An offer to buy a Telegram gift was accepted on the TON blockchain. The buyer received the NFT and the seller received the price
//@nft The NFT for which the offer was created; may be null if unknown
//@is_buyer True, if the current user is the buyer of the NFT; otherwise, the current user is the seller of the NFT
//@offer_address Address of the smart contract of the offer on the TON blockchain; the same for all transactions related to the offer
//@counterparty_address Address of the other party on the TON blockchain: the seller for the buyer and the buyer for the seller
//@price The price of the NFT without the service fee and blockchain fees, in the smallest units of TON Grams
//@service_fee_amount The service fee for the offer, in the smallest units of TON Grams
tonWalletTransactionTypeTelegramGiftOfferAcceptance nft:tonNft is_buyer:Bool offer_address:string counterparty_address:string price:int64 service_fee_amount:int64 = TonWalletTransactionType;

//@description An offer to buy a Telegram gift was canceled by the buyer on the TON blockchain
//@nft The NFT for which the offer was created; may be null if unknown
//@offer_address Address of the smart contract of the offer on the TON blockchain; the same for all transactions related to the offer
//@counterparty_address Address of the seller on the TON blockchain; may be empty if unknown
//@price The offered price for the NFT without the service fee and blockchain fees, in the smallest units of TON Grams; 0 if unknown
//@refund_amount The amount returned to the buyer, in the smallest units of TON Grams
//@fine_amount The fine for the cancellation of the offer, in the smallest units of TON Grams; -1 if unknown
tonWalletTransactionTypeTelegramGiftOfferCancellation nft:tonNft offer_address:string counterparty_address:string price:int64 refund_amount:int64 fine_amount:int64 = TonWalletTransactionType;

//@description An offer to buy a Telegram gift was declined by the owner of the NFT or canceled by Telegram on the TON blockchain
//@nft The NFT for which the offer was created; may be null if unknown
//@offer_address Address of the smart contract of the offer on the TON blockchain; the same for all transactions related to the offer
//@counterparty_address Address of the seller on the TON blockchain; may be empty if unknown
//@price The offered price for the NFT without the service fee and blockchain fees, in the smallest units of TON Grams; 0 if unknown
//@refund_amount The amount returned to the buyer, in the smallest units of TON Grams
tonWalletTransactionTypeTelegramGiftOfferDecline nft:tonNft offer_address:string counterparty_address:string price:int64 refund_amount:int64 = TonWalletTransactionType;

//@description An offer to buy a Telegram gift has expired on the TON blockchain
//@nft The NFT for which the offer was created; may be null if unknown
//@offer_address Address of the smart contract of the offer on the TON blockchain; the same for all transactions related to the offer
//@counterparty_address Address of the seller on the TON blockchain; may be empty if unknown
//@price The offered price for the NFT without the service fee and blockchain fees, in the smallest units of TON Grams; 0 if unknown
//@refund_amount The amount returned to the buyer, in the smallest units of TON Grams
tonWalletTransactionTypeTelegramGiftOfferExpiration nft:tonNft offer_address:string counterparty_address:string price:int64 refund_amount:int64 = TonWalletTransactionType;

//@description TON Grams were deposited for staking
//@amount The deposited amount, in the smallest units of TON Grams; always negative
tonWalletTransactionTypeStakingDeposit amount:int64 = TonWalletTransactionType;

//@description Staked TON Grams were withdrawn to the wallet
//@amount The received amount including staking rewards, in the smallest units of TON Grams
tonWalletTransactionTypeStakingWithdrawal amount:int64 = TonWalletTransactionType;

//@description A withdrawal of staked TON Grams was requested. The TON Grams will be received in a separate transaction after the end of the current staking round
tonWalletTransactionTypeStakingWithdrawalRequest = TonWalletTransactionType;

//@description Change of the wallet key
tonWalletTransactionTypeKeyChange = TonWalletTransactionType;


//@description Represents a transaction with the TON wallet of the current user
//@id Unique identifier of the transaction
//@peer_address Address on the TON blockchain of the transaction peer; may be empty if the transaction isn't a wallet transfer
//@peer_user_id Identifier of the other user who participated in the transaction; 0 if unknown
//@peer_domain Identifier of the domain assigned to the peer address; may be empty if none
//@date Point in time (Unix timestamp) when the transaction was completed
//@fee_amount The fee amount paid for the transaction, in the smallest units of TON Grams
//@is_suspected_spam True, if the transaction is suspected to be spam
//@state State of the transaction
//@type Type of the transaction
tonWalletTransaction id:string peer_address:string peer_user_id:int53 peer_domain:string date:int32 fee_amount:int64 is_suspected_spam:Bool state:TonWalletTransactionState type:TonWalletTransactionType = TonWalletTransaction;

//@description Represents a list of TON Gram transactions
//@gram_amount The total owned amount, in the smallest units of TON Grams
//@transactions List of transactions
//@next_offset The offset for the next request. If empty, then there are no more results
tonWalletTransactions gram_amount:int64 transactions:vector<tonWalletTransaction> next_offset:string = TonWalletTransactions;


//@class TonConnectRequestState @description Describes state of a request received from a dApp through TON Connect

//@description The request must be accepted or rejected if it hasn't expired yet
//@expiration_date Point in time (Unix timestamp) when the request will expire or has expired
tonConnectRequestStatePending expiration_date:int32 = TonConnectRequestState;

//@description The request was accepted
tonConnectRequestStateAccepted = TonConnectRequestState;

//@description The request was rejected
tonConnectRequestStateRejected = TonConnectRequestState;


//@class TonConnectManifest @description Describes manifest of the dApp that is being connected using TON Connect

//@description The manifest is being downloaded
tonConnectManifestPending = TonConnectManifest;

//@description The manifest is available
//@url URL of the dApp
//@name Name of the dApp
//@icon App icon in PNG or ICO format; may be null if the dApp has no icon
tonConnectManifestInfo url:string name:string icon:document = TonConnectManifest;

//@description The manifest has failed to download
tonConnectManifestFailed = TonConnectManifest;

//@description The manifest is invalid
tonConnectManifestInvalid = TonConnectManifest;


//@class TonConnectSessionState @description Describes state of a TON Connect session

//@description The session is pending
tonConnectSessionStatePending = TonConnectSessionState;

//@description The session is ready
tonConnectSessionStateReady = TonConnectSessionState;

//@description The session is being closed
tonConnectSessionStateClosing = TonConnectSessionState;

//@description The session is closed
tonConnectSessionStateClosed = TonConnectSessionState;


//@class TonConnectConnectItem @description Represents a data item to share with a dApp

//@description Address of the wallet @network Stringified TON network global_id (e.g., "-239" for mainnet); may be empty
tonConnectConnectItemAddress network:string = TonConnectConnectItem;

//@description Proof of the wallet ownership @payload Payload to be used for the proof (e.g., nonce + expiration timestamp)
tonConnectConnectItemProof payload:string = TonConnectConnectItem;


//@description Contains information about a request to connect the user's TON wallet to a dApp using TON Connect
//@manifest_url URL of the manifest of the dApp
//@items Items requested from the wallet
tonConnectConnectRequest manifest_url:string items:vector<TonConnectConnectItem> = TonConnectConnectRequest;

//@description Contains data required to give access to the TON wallet of the current user in acceptOauthRequest
//@session_id Unique identifier of the session
//@challenge_answer Answer to the challenge received from setTonConnectSessionWalletClientId
//@body Body of the result of the connection request as in sendTonConnectSessionConnectResult
//@proof Proof of the TON wallet ownership for the payload oauthLinkInfo.ton_proof_payload
tonConnectConnectData session_id:int64 challenge_answer:bytes body:bytes proof:tonWalletOwnershipProof = TonConnectConnectData;

//@description Represents a TON Connect session. See https://github.com/ton-blockchain/ton-connect/tree/main/spec for full TON Connect protocol documentation
//@id Unique identifier of the session
//@dapp_client_id Hex-encoded public X25519 key of the dApp
//@wallet_client_id Hex-encoded public X25519 key of the current user's application; may be empty if none
//@creation_date Point in time (Unix timestamp) when the session was created
//@manifest Manifest of the dApp
//@nonce Nonce used for the session
//@state Session state
tonConnectSession id:int64 dapp_client_id:string wallet_client_id:string creation_date:int32 manifest:TonConnectManifest nonce:bytes state:TonConnectSessionState = TonConnectSession;

//@description Contains a list of TON Connect sessions @sessions The list of sessions
tonConnectSessions sessions:vector<tonConnectSession> = TonConnectSessions;

//@description Represents a pending TON Connect request
//@session_id Unique identifier of the session
//@message_id Unique identifier of the service message in the chat 777000 with the request
//@body Body of the request
//@expiration_date Point in time (Unix timestamp) when the request will expire; 0 if never
//@topic Topic of the request; may be empty if none
//@trace_id Identifier to trace the request; may be empty if none
tonConnectRequest session_id:int64 message_id:int53 body:bytes expiration_date:int32 topic:string trace_id:string = TonConnectRequest;

//@description Represents a session with its pending TON Connect requests
//@session The session
//@requests The requests
tonConnectRequests session:tonConnectSession requests:vector<tonConnectRequest> = TonConnectRequests;

//@description Represents a TON Connect challenge
//@challenge 104-byte challenge
//@event_id Unique identifier of the first outgoing event
tonConnectChallenge challenge:bytes event_id:int64 = TonConnectChallenge;

//@description Represents identifier of an event in a TON Connect session @event_id The event identifier
tonConnectSessionEventId event_id:int64 = TonConnectSessionEventId;


//@description Represents result of sending a transaction from the current user's TON wallet
//@is_gasless True, if the transfer is gasless
//@msg_hash Unique identifier of the sent message; use getTonWalletTransactionByMsgHash to poll information about the transaction
//@transaction The completed transaction; may be null if the transaction is still pending
tonWalletTransferResult is_gasless:Bool msg_hash:bytes transaction:tonWalletTransaction = TonWalletTransferResult;


//@class ActiveStoryState @description Describes state of active stories posted by a chat

//@description The chat has an active live story @story_id Identifier of the active live story
activeStoryStateLive story_id:int32 = ActiveStoryState;

//@description The chat has some unread active stories
activeStoryStateUnread = ActiveStoryState;

//@description The chat has active stories, all of which were read
activeStoryStateRead = ActiveStoryState;


//@class GiveawayParticipantStatus @description Contains information about the status of a user in a giveaway

//@description The user is eligible for the giveaway
giveawayParticipantStatusEligible = GiveawayParticipantStatus;

//@description The user participates in the giveaway
giveawayParticipantStatusParticipating = GiveawayParticipantStatus;

//@description The user can't participate in the giveaway because they have already been a member of the chat
//@joined_chat_date Point in time (Unix timestamp) when the user joined the chat
giveawayParticipantStatusAlreadyWasMember joined_chat_date:int32 = GiveawayParticipantStatus;

//@description The user can't participate in the giveaway because they are an administrator in one of the chats that created the giveaway
//@chat_id Identifier of the chat administered by the user
giveawayParticipantStatusAdministrator chat_id:int53 = GiveawayParticipantStatus;

//@description The user can't participate in the giveaway because their phone number is from a disallowed country
//@user_country_code A two-letter ISO 3166-1 alpha-2 country code of the user's country
giveawayParticipantStatusDisallowedCountry user_country_code:string = GiveawayParticipantStatus;


//@class GiveawayInfo @description Contains information about a giveaway

//@description Describes an ongoing giveaway
//@creation_date Point in time (Unix timestamp) when the giveaway was created
//@status Status of the current user in the giveaway
//@is_ended True, if the giveaway has ended and the results are being prepared
giveawayInfoOngoing creation_date:int32 status:GiveawayParticipantStatus is_ended:Bool = GiveawayInfo;

//@description Describes a completed giveaway
//@creation_date Point in time (Unix timestamp) when the giveaway was created
//@actual_winners_selection_date Point in time (Unix timestamp) when the winners were selected. May be later than the winners selection date specified in the parameters of the giveaway
//@was_refunded True, if the giveaway was canceled and was fully refunded
//@is_winner True, if the current user is a winner of the giveaway
//@winner_count Number of winners in the giveaway
//@activation_count Number of winners who activated their gift codes; for Telegram Premium giveaways only
//@gift_code Telegram Premium gift code that was received by the current user; empty if the user isn't a winner in the giveaway or the giveaway isn't a Telegram Premium giveaway
//@won_star_count The Telegram Star amount won by the current user; 0 if the user isn't a winner in the giveaway or the giveaway isn't a Telegram Star giveaway
giveawayInfoCompleted creation_date:int32 actual_winners_selection_date:int32 was_refunded:Bool is_winner:Bool winner_count:int32 activation_count:int32 gift_code:string won_star_count:int53 = GiveawayInfo;


//@class GiveawayPrize @description Contains information about a giveaway prize

//@description The giveaway sends Telegram Premium subscriptions to the winners @month_count Number of months the Telegram Premium subscription will be active after code activation
giveawayPrizePremium month_count:int32 = GiveawayPrize;

//@description The giveaway sends Telegram Stars to the winners @star_count Number of Telegram Stars that will be shared by all winners
giveawayPrizeStars star_count:int53 = GiveawayPrize;


//@description Options to be used for generation of a link preview
//@is_disabled True, if the link preview must be disabled
//@url URL to use for the link preview. If empty, then the first URL found in the message text will be used
//@force_small_media True, if the shown media preview must be small; ignored in secret chats or if the URL isn't explicitly specified
//@force_large_media True, if the shown media preview must be large; ignored in secret chats or if the URL isn't explicitly specified
//@show_above_text True, if the link preview must be shown above the message text; otherwise, the link preview will be shown below the message text; ignored in secret chats
linkPreviewOptions is_disabled:Bool url:string force_small_media:Bool force_large_media:Bool show_above_text:Bool = LinkPreviewOptions;


//@description Contains information about a supported accent color for user/chat name, background of empty chat photo, replies to messages, and link previews
//@id Accent color identifier
//@built_in_accent_color_id Identifier of a built-in color to use in places where only one color is needed; 0-6
//@light_theme_colors The list of 1-3 colors in RGB format, describing the accent color, as expected to be shown in light themes
//@dark_theme_colors The list of 1-3 colors in RGB format, describing the accent color, as expected to be shown in dark themes
//@min_channel_chat_boost_level The minimum chat boost level required to use the color in a channel chat
accentColor id:int32 built_in_accent_color_id:int32 light_theme_colors:vector<int32> dark_theme_colors:vector<int32> min_channel_chat_boost_level:int32 = AccentColor;

//@description Contains information about supported accent colors for user profile photo background in RGB format
//@palette_colors The list of 1-2 colors in RGB format, describing the colors, as expected to be shown in the color palette settings
//@background_colors The list of 1-2 colors in RGB format, describing the colors, as expected to be used for the profile photo background
//@story_colors The list of 2 colors in RGB format, describing the colors of the gradient to be used for the unread active story indicator around the profile photo
profileAccentColors palette_colors:vector<int32> background_colors:vector<int32> story_colors:vector<int32> = ProfileAccentColors;

//@description Contains information about a supported accent color for user profile photo background
//@id Profile accent color identifier
//@light_theme_colors Accent colors expected to be used in light themes
//@dark_theme_colors Accent colors expected to be used in dark themes
//@min_supergroup_chat_boost_level The minimum chat boost level required to use the color in a supergroup chat
//@min_channel_chat_boost_level The minimum chat boost level required to use the color in a channel chat
profileAccentColor id:int32 light_theme_colors:profileAccentColors dark_theme_colors:profileAccentColors min_supergroup_chat_boost_level:int32 min_channel_chat_boost_level:int32 = ProfileAccentColor;


//@class NotificationSettingsScope @description Describes the types of chats to which notification settings are relevant

//@description Notification settings applied to all private and secret chats when the corresponding chat setting has a default value
notificationSettingsScopePrivateChats = NotificationSettingsScope;

//@description Notification settings applied to all basic group and supergroup chats when the corresponding chat setting has a default value
notificationSettingsScopeGroupChats = NotificationSettingsScope;

//@description Notification settings applied to all channel chats when the corresponding chat setting has a default value
notificationSettingsScopeChannelChats = NotificationSettingsScope;


//@description Contains information about notification settings for a chat or a forum topic
//@use_default_mute_for If true, the value for the topic's chat, the chat's community, or the relevant type of chat is used instead of mute_for
//@mute_for Time left before notifications will be unmuted, in seconds
//@use_default_sound If true, the value for the topic's chat, the chat's community, or the relevant type of chat is used instead of sound_id
//@sound_id Identifier of the notification sound to be played for messages; 0 if sound is disabled
//@use_default_show_preview If true, the value for the topic's chat, the chat's community, or the relevant type of chat is used instead of show_preview
//@show_preview True, if message content must be displayed in notifications
//@use_default_mute_stories If true, the value for the chat's community or the relevant type of chat is used instead of mute_stories
//@mute_stories True, if story notifications are disabled for the chat
//@use_default_story_sound If true, the value for the chat's community or the relevant type of chat is used instead of story_sound_id
//@story_sound_id Identifier of the notification sound to be played for stories; 0 if sound is disabled
//@use_default_show_story_poster If true, the value for the chat's community or the relevant type of chat is used instead of show_story_poster
//@show_story_poster True, if the chat that posted a story must be displayed in notifications
//@use_default_disable_pinned_message_notifications If true, the value for the topic's chat, the chat's community, or the relevant type of chat is used instead of disable_pinned_message_notifications
//@disable_pinned_message_notifications If true, notifications for incoming pinned messages will be created as for an ordinary unread message
//@use_default_disable_mention_notifications If true, the value for the topic's chat, the chat's community, or the relevant type of chat is used instead of disable_mention_notifications
//@disable_mention_notifications If true, notifications for messages with mentions will be created as for an ordinary unread message
chatNotificationSettings use_default_mute_for:Bool mute_for:int32 use_default_sound:Bool sound_id:int64 use_default_show_preview:Bool show_preview:Bool use_default_mute_stories:Bool mute_stories:Bool use_default_story_sound:Bool story_sound_id:int64 use_default_show_story_poster:Bool show_story_poster:Bool use_default_disable_pinned_message_notifications:Bool disable_pinned_message_notifications:Bool use_default_disable_mention_notifications:Bool disable_mention_notifications:Bool = ChatNotificationSettings;

//@description Contains information about notification settings for several chats
//@mute_for Time left before notifications will be unmuted, in seconds
//@sound_id Identifier of the notification sound to be played; 0 if sound is disabled; pass -1 to use the app-dependent default sound
//@show_preview True, if message content must be displayed in notifications
//@use_default_mute_stories If true, story notifications are received only for the first 5 chats from topChatCategoryUsers regardless of the value of mute_stories
//@mute_stories True, if story notifications are disabled
//@story_sound_id Identifier of the notification sound to be played for stories; 0 if sound is disabled; pass -1 to use the app-dependent default sound
//@show_story_poster True, if the chat that posted a story must be displayed in notifications
//@disable_pinned_message_notifications True, if notifications for incoming pinned messages will be created as for an ordinary unread message
//@disable_mention_notifications True, if notifications for messages with mentions will be created as for an ordinary unread message
scopeNotificationSettings mute_for:int32 sound_id:int64 show_preview:Bool use_default_mute_stories:Bool mute_stories:Bool story_sound_id:int64 show_story_poster:Bool disable_pinned_message_notifications:Bool disable_mention_notifications:Bool = ScopeNotificationSettings;


//@class ReactionNotificationSource @description Describes sources of reactions for which notifications will be shown

//@description Notifications for reactions are disabled
reactionNotificationSourceNone = ReactionNotificationSource;

//@description Notifications for reactions are shown only for reactions from contacts
reactionNotificationSourceContacts = ReactionNotificationSource;

//@description Notifications for reactions are shown for all reactions
reactionNotificationSourceAll = ReactionNotificationSource;


//@description Contains information about notification settings for reactions and poll votes
//@message_reaction_source Source of message reactions for which notifications are shown
//@story_reaction_source Source of story reactions for which notifications are shown
//@poll_vote_source Source of poll votes for which notifications are shown
//@sound_id Identifier of the notification sound to be played; 0 if sound is disabled; pass -1 to use the app-dependent default sound
//@show_preview True, if the reaction sender and emoji must be displayed in notifications
reactionNotificationSettings message_reaction_source:ReactionNotificationSource story_reaction_source:ReactionNotificationSource poll_vote_source:ReactionNotificationSource sound_id:int64 show_preview:Bool = ReactionNotificationSettings;


//@description Contains identifier of a community @id Community identifier
communityId id:int53 = CommunityId;

//@description Describes actions that a user is allowed to take in a community
//@can_edit_chat_list True, if the user can change the chats added to the community
communityPermissions can_edit_chat_list:Bool = CommunityPermissions;

//@description Describes rights of the administrator in a community
//@can_manage_community True, if the user is an administrator. Implied by any other privilege
//@can_change_info True, if the administrator can change the community name, photo, and other settings
//@can_edit_chat_list True, if the user can change the chats added to the community
//@can_promote_members True, if the administrator can add new administrators with a subset of their own privileges or demote administrators who were directly or indirectly promoted by them
//@can_ban_members True, if the administrator can ban or unban community members
communityAdministratorRights can_manage_community:Bool can_change_info:Bool can_edit_chat_list:Bool can_promote_members:Bool can_ban_members:Bool = CommunityAdministratorRights;

//@class CommunityMemberStatus @description Provides information about the status of a member in a community

//@description The user is the owner of the community and has all the administrator privileges
communityMemberStatusCreator = CommunityMemberStatus;

//@description The user is a member of the community and has some additional privileges
//@can_be_edited True, if the current user can edit the administrator privileges for the called user
//@rights Rights of the administrator
communityMemberStatusAdministrator can_be_edited:Bool rights:communityAdministratorRights = CommunityMemberStatus;

//@description The user is a member of the community, without any additional privileges or restrictions
communityMemberStatusMember = CommunityMemberStatus;

//@description The user or the chat is not a community member
communityMemberStatusLeft = CommunityMemberStatus;

//@description The user or the chat was banned in the community; implies a ban in all chats in the community
communityMemberStatusBanned = CommunityMemberStatus;

//@description Represents a community consisting of supergroup chats, channel chats and chats with bots
//@id Community identifier
//@have_access If false, the community is inaccessible, and the only information known about the community is inside this class. The identifier of the community can't be passed to any method
//@name Community name
//@photo Community photo; may be null
//@date Point in time (Unix timestamp) when the community was joined, or the point in time when the community was created, in case the user is not a member of any chat in the community
//@status Status of the current user in the community
//@permissions Actions that non-administrator community members are allowed to take in the community
//@are_chats_collapsed True, if all chats of the community are collapsed into one entry in the chat list
community id:int53 have_access:Bool name:string photo:chatPhotoInfo date:int32 status:CommunityMemberStatus permissions:communityPermissions are_chats_collapsed:Bool = Community;

//@description Describes a chat in a community
//@chat_id Identifier of the chat in the community
//@can_view_history True, if the message history of the chat can be viewed
//@is_hidden True, if the chat is hidden in the list of community chats; for community administrators only
communityChat chat_id:int53 can_view_history:Bool is_hidden:Bool = CommunityChat;

//@description Contains full information about a community
//@photo Photo of the community; may be null
//@chats Chats belonging to the community
//@administrator_count Number of privileged users in the community; 0 if the current user isn't an administrator of the community
//@banned_count Number of users banned from the community; 0 if the current user isn't an administrator of the community
//@add_chat_request_count Number of pending requests for addition of chats to the community; 0 if the current user isn't an administrator of the community
//@notification_settings Notification settings for the community. Default notification settings are chosen based on the type of chat in the community
communityFullInfo photo:chatPhoto chats:vector<communityChat> administrator_count:int32 banned_count:int32 add_chat_request_count:int32 notification_settings:chatNotificationSettings = CommunityFullInfo;

//@description Represents a list of communities @community_ids List of community identifiers
communities community_ids:vector<int53> = Communities;

//@description Describes a request to add a chat to a community
//@chat_id Identifier of the chat to be added
//@is_hidden True, if the chat will be visible only to administrators of the community
//@sender_user_id Identifier of the user who sent the request
//@date Point in time (Unix timestamp) when the request was sent
communityAddChatRequest chat_id:int53 is_hidden:Bool sender_user_id:int53 date:int32 = CommunityAddChatRequest;

//@description Contains a list of requests to add chats to a community
//@total_count Approximate total number of requests found
//@requests List of the requests
//@next_offset The offset for the next getCommunityAddChatRequests request. If empty, then there are no more results
communityAddChatRequests total_count:int32 requests:vector<communityAddChatRequest> next_offset:string = CommunityAddChatRequests;

//@description Contains information about chats in a community that are joined or owned by a member of the community
//@owned_chat_ids Identifiers of the chats owned by the member. The chats will be removed from the community if the member is banned in the community
//@joined_chat_ids Identifiers of the non-owned chats joined by the member
communityMemberChats owned_chat_ids:vector<int53> joined_chat_ids:vector<int53> = CommunityMemberChats;

//@description Describes an administrator of a community
//@user_id Identifier of the user
//@status Status of the user in the community; communityMemberStatusCreator or communityMemberStatusAdministrator
communityAdministrator user_id:int53 status:CommunityMemberStatus = CommunityAdministrator;

//@description Represents a list of administrators of a community @administrators List of the administrators
communityAdministrators administrators:vector<communityAdministrator> = CommunityAdministrators;

//@description Describes a member banned in a community
//@member_id Identifier of the banned member
//@banned_by_user_id Identifier of the user who banned the member
//@ban_date Point in time (Unix timestamp) when the member was banned
communityBannedMember member_id:MessageSender banned_by_user_id:int53 ban_date:int32 = CommunityBannedMember;

//@description Represents a list of members banned in a community
//@total_count Approximate total number of banned members found
//@members List of the banned members
communityBannedMembers total_count:int32 members:vector<communityBannedMember> = CommunityBannedMembers;


//@description Contains description of user rating
//@level The level of the user; may be negative
//@is_maximum_level_reached True, if the maximum level is reached
//@rating Numerical value of the rating
//@current_level_rating The rating required for the current level
//@next_level_rating The rating required for the next level; 0 if the maximum level is reached
userRating level:int32 is_maximum_level_reached:Bool rating:int53 current_level_rating:int53 next_level_rating:int53 = UserRating;

//@description Contains information about restrictions that must be applied to a chat or a message
//@restriction_reason A human-readable description of the reason why access to the content must be restricted. If empty, then the content can be accessed,
//-but may be hidden with an 18+ spoiler anyway
//@has_sensitive_content True, if the media content of the messages must be hidden with an 18+ spoiler.
//-Use the value of the option "can_ignore_sensitive_content_restrictions" to check whether the current user can ignore the restriction.
//-If age verification parameters were received in updateAgeVerificationParameters, then the user must complete age verification to ignore the restriction.
//-Set the option "ignore_sensitive_content_restrictions" to true if the user passes age verification
restrictionInfo restriction_reason:string has_sensitive_content:Bool = RestrictionInfo;


//@class EmojiStatusType @description Describes type of emoji status

//@description A custom emoji set as emoji status @custom_emoji_id Identifier of the custom emoji in stickerFormatTgs format
emojiStatusTypeCustomEmoji custom_emoji_id:int64 = EmojiStatusType;

//@description An upgraded gift set as emoji status
//@upgraded_gift_id Identifier of the upgraded gift
//@gift_title The title of the upgraded gift
//@gift_name Unique name of the upgraded gift that can be used with internalLinkTypeUpgradedGift
//@model_custom_emoji_id Custom emoji identifier of the model of the upgraded gift
//@symbol_custom_emoji_id Custom emoji identifier of the symbol of the upgraded gift
//@backdrop_colors Colors of the backdrop of the upgraded gift
emojiStatusTypeUpgradedGift upgraded_gift_id:int64 gift_title:string gift_name:string model_custom_emoji_id:int64 symbol_custom_emoji_id:int64 backdrop_colors:upgradedGiftBackdropColors = EmojiStatusType;


//@description Describes an emoji to be shown instead of the Telegram Premium badge
//@type Type of the emoji status
//@expiration_date Point in time (Unix timestamp) when the status will expire; 0 if never
emojiStatus type:EmojiStatusType expiration_date:int32 = EmojiStatus;

//@description Contains a list of emoji statuses @emoji_statuses The list of emoji status identifiers
emojiStatuses emoji_statuses:vector<emojiStatus> = EmojiStatuses;

//@description Contains a list of custom emoji identifiers for emoji statuses @custom_emoji_ids The list of custom emoji identifiers
emojiStatusCustomEmojis custom_emoji_ids:vector<int64> = EmojiStatusCustomEmojis;


//@description Describes usernames assigned to a user, a supergroup, or a channel
//@active_usernames List of active usernames; the first one must be shown as the primary username.
//-The order of active usernames can be changed with reorderActiveUsernames, reorderBotActiveUsernames, or reorderSupergroupActiveUsernames
//@disabled_usernames List of currently disabled usernames; the username can be activated with toggleUsernameIsActive, toggleBotUsernameIsActive, or toggleSupergroupUsernameIsActive
//@editable_username Active or disabled username, which may be changed with setUsername or setSupergroupUsername
//@collectible_usernames Collectible usernames that were purchased at https://fragment.com and can be passed to getCollectibleItemInfo for more details
//@secondary_username Secondary non-collectible username. Currently, must be non-empty only for bot accounts. Can't be used in toggleBotUsernameIsActive;
//-use addBotSecondaryUsername or deleteBotSecondaryUsername to edit it. If the username is disabled, then a Telegram Premium subscription is required to re-enable it
usernames active_usernames:vector<string> disabled_usernames:vector<string> editable_username:string collectible_usernames:vector<string> secondary_username:string = Usernames;


//@description Represents a user
//@id User identifier
//@first_name First name of the user
//@last_name Last name of the user
//@usernames Usernames of the user; may be null
//@phone_number Phone number of the user
//@status Current online status of the user
//@profile_photo Profile photo of the user; may be null
//@accent_color_id Identifier of the accent color for name, and backgrounds of profile photo, reply header, and link preview
//@background_custom_emoji_id Identifier of a custom emoji to be shown on the reply header and link preview background; 0 if none
//@upgraded_gift_colors Color scheme based on an upgraded gift to be used for the user instead of accent_color_id and background_custom_emoji_id; may be null if none
//@profile_accent_color_id Identifier of the accent color for the user's profile; -1 if none
//@profile_background_custom_emoji_id Identifier of a custom emoji to be shown on the background of the user's profile; 0 if none
//@emoji_status Emoji status to be shown instead of the default Telegram Premium badge; may be null
//@is_contact The user is a contact of the current user
//@is_mutual_contact The user is a contact of the current user and the current user is a contact of the user
//@is_close_friend The user is a close friend of the current user; implies that the user is a contact
//@verification_status Information about the verification status of the user; may be null if none
//@is_premium True, if the user is a Telegram Premium user
//@is_support True, if the user is a Telegram support account
//@restriction_info Information about restrictions that must be applied to the corresponding private chat; may be null if none
//@active_story_state State of active stories of the user; may be null if the user has no active stories
//@restricts_new_chats True, if the user may restrict new chats with non-contacts. Use canSendMessageToUser to check whether the current user can message the user or try to create a chat with them
//@paid_message_star_count Number of Telegram Stars that must be paid by a general user for each sent message to the user.
//-If positive and userFullInfo is unknown, use canSendMessageToUser to check whether the current user must pay
//@have_access If false, the user is inaccessible, and the only information known about the user is inside this class. The identifier of the user can't be passed to any method
//@type Type of the user
//@language_code IETF language tag of the user's language; only available to bots
//@added_to_attachment_menu True, if the user added the current bot to the attachment menu; only available to bots
user id:int53 first_name:string last_name:string usernames:usernames phone_number:string status:UserStatus profile_photo:profilePhoto accent_color_id:int32 background_custom_emoji_id:int64 upgraded_gift_colors:upgradedGiftColors profile_accent_color_id:int32 profile_background_custom_emoji_id:int64 emoji_status:emojiStatus is_contact:Bool is_mutual_contact:Bool is_close_friend:Bool verification_status:verificationStatus is_premium:Bool is_support:Bool restriction_info:restrictionInfo active_story_state:ActiveStoryState restricts_new_chats:Bool paid_message_star_count:int53 have_access:Bool type:UserType language_code:string added_to_attachment_menu:Bool = User;


//@description Describes a widget that must be shown instead of the bot's profile
//@html HTML code of the widget
//@public_data Public data of the widget
//@chat_data Data of the widget that is specific to the current user
//@is_bot_started True, if the current user has started the bot. If false, then the widget must be initialized
//-without information about the current user and their TON wallet, and can_send_queries is always false
//@can_send_queries True, if the widget can send queries to the bot
//@can_send_background_queries True, if the widget can send queries to the bot in the background
botProfileWidget html:string public_data:string chat_data:string is_bot_started:Bool can_send_queries:Bool can_send_background_queries:Bool = BotProfileWidget;

//@description Contains information about a bot
//@short_description The text that is shown on the bot's profile page and is sent together with the link when users share the bot
//@param_description The text shown in the chat with the bot if the chat is empty
//@photo Photo shown in the chat with the bot if the chat is empty; may be null
//@animation Animation shown in the chat with the bot if the chat is empty; may be null
//@manager_bot_user_id Identifier of the bot that manages the bot; 0 if none or unknown; for the owner of the bot only
//@menu_button Information about a button to show instead of the bot commands menu button; may be null if the ordinary bot commands menu must be shown
//@commands List of the bot commands
//@privacy_policy_url The HTTP link to the privacy policy of the bot. If empty, then the /privacy command must be used if supported by the bot.
//-If the command isn't supported, then https://telegram.org/privacy-tpa must be opened
//@default_group_administrator_rights Default administrator rights for adding the bot to basic group and supergroup chats; may be null
//@default_channel_administrator_rights Default administrator rights for adding the bot to channels; may be null
//@affiliate_program Information about the affiliate program of the bot; may be null if none
//@web_app_background_light_color Default light background color for bot Web Apps; -1 if not specified
//@web_app_background_dark_color Default dark background color for bot Web Apps; -1 if not specified
//@web_app_header_light_color Default light header color for bot Web Apps; -1 if not specified
//@web_app_header_dark_color Default dark header color for bot Web Apps; -1 if not specified
//@verification_parameters Parameters of the verification that can be provided by the bot; may be null if none or the current user isn't the owner of the bot
//@can_get_revenue_statistics True, if the bot's revenue statistics are available to the current user
//@can_manage_emoji_status True, if the bot can manage the emoji status of the current user
//@has_media_previews True, if the bot has media previews
//@profile_widget Widget that must be shown instead of the bot's profile; may be null if none
//@edit_commands_link The internal link that can be used to edit bot commands; may be null
//@edit_description_link The internal link that can be used to edit the bot description; may be null
//@edit_description_media_link The internal link that can be used to edit the photo or animation shown in the chat with the bot if the chat is empty; may be null
//@edit_settings_link The internal link that can be used to edit bot settings; may be null
botInfo short_description:string description:string photo:photo animation:animation manager_bot_user_id:int53 menu_button:botMenuButton commands:vector<botCommand> privacy_policy_url:string default_group_administrator_rights:chatAdministratorRights default_channel_administrator_rights:chatAdministratorRights affiliate_program:affiliateProgramInfo web_app_background_light_color:int32 web_app_background_dark_color:int32 web_app_header_light_color:int32 web_app_header_dark_color:int32 verification_parameters:botVerificationParameters can_get_revenue_statistics:Bool can_manage_emoji_status:Bool has_media_previews:Bool profile_widget:botProfileWidget edit_commands_link:InternalLinkType edit_description_link:InternalLinkType edit_description_media_link:InternalLinkType edit_settings_link:InternalLinkType = BotInfo;

//@description Contains full information about a user
//@personal_photo User profile photo set by the current user for the contact; may be null. If null and user.profile_photo is null, then the photo is empty; otherwise, it is unknown.
//-If non-null, then it is the same photo as in user.profile_photo and chat.photo. This photo isn't returned in the list of user photos
//@photo User profile photo; may be null. If null and user.profile_photo is null, then the photo is empty; otherwise, it is unknown.
//-If non-null and personal_photo is null, then it is the same photo as in user.profile_photo and chat.photo
//@public_photo User profile photo visible if the main photo is hidden by privacy settings; may be null. If null and user.profile_photo is null, then the photo is empty; otherwise, it is unknown.
//-If non-null and both photo and personal_photo are null, then it is the same photo as in user.profile_photo and chat.photo. This photo isn't returned in the list of user photos
//@community_id Identifier of the community to which the bot was added; 0 if none
//@block_list Block list to which the user is added; may be null if none
//@can_be_called True, if the user can be called
//@supports_video_calls True, if a video call can be created with the user
//@has_private_calls True, if the user can't be called due to their privacy settings
//@has_private_forwards True, if the user can't be linked in forwarded messages due to their privacy settings
//@has_restricted_voice_and_video_note_messages True, if voice and video notes can't be sent or forwarded to the user
//@has_posted_to_profile_stories True, if the user has posted to profile stories
//@has_sponsored_messages_enabled True, if the user always enabled sponsored messages; known only for the current user
//@need_phone_number_privacy_exception True, if the current user needs to explicitly allow sharing their phone number with the user when the method addContact is used
//@set_chat_background True, if the user set the chat background for both chat users and it hasn't been reverted yet
//@uses_unofficial_app True, if the user uses an unofficial application that poses a security risk
//@bio A short user bio; may be null for bots
//@birthdate Birthdate of the user; may be null if unknown
//@personal_chat_id Identifier of the personal chat of the user; 0 if none
//@gift_count Number of gifts saved to the profile for other users or the total number of received gifts for the current user
//@group_in_common_count Number of group chats where both the other user and the current user are members; 0 for the current user
//@incoming_paid_message_star_count Number of Telegram Stars that must be paid by the user for each sent message to the current user
//@outgoing_paid_message_star_count Number of Telegram Stars that must be paid by the current user for each sent message to the user
//@gift_settings Settings for gift receiving for the user
//@bot_verification Information about the verification status of the user provided by a bot; may be null if none or unknown
//@main_profile_tab The main tab chosen by the user; may be null if not chosen manually
//@first_profile_audio The first audio file added to the user's profile; may be null if none
//@rating The current rating of the user; may be null if none
//@pending_rating The rating of the user after the next change; may be null if the user isn't the current user or there are no pending rating changes
//@pending_rating_date Unix timestamp when the rating of the user will change to pending_rating; 0 if the user isn't the current user or there are no pending rating changes
//@note Note added to the user's contact; may be null if none
//@ton_wallet_card TON wallet card of the user; may be null if none
//@share_theme Theme of the screen for sharing a link to the user; may be null if the default theme is used
//@business_info Information about business settings for Telegram Business accounts; may be null if none
//@bot_info For bots, information about the bot; may be null if the user isn't a bot
userFullInfo personal_photo:chatPhoto photo:chatPhoto public_photo:chatPhoto community_id:int53 block_list:BlockList can_be_called:Bool supports_video_calls:Bool has_private_calls:Bool has_private_forwards:Bool has_restricted_voice_and_video_note_messages:Bool has_posted_to_profile_stories:Bool has_sponsored_messages_enabled:Bool need_phone_number_privacy_exception:Bool set_chat_background:Bool uses_unofficial_app:Bool bio:formattedText birthdate:birthdate personal_chat_id:int53 gift_count:int32 group_in_common_count:int32 incoming_paid_message_star_count:int53 outgoing_paid_message_star_count:int53 gift_settings:giftSettings bot_verification:botVerification main_profile_tab:ProfileTab first_profile_audio:audio rating:userRating pending_rating:userRating pending_rating_date:int32 note:formattedText ton_wallet_card:tonWalletCard share_theme:ProfileShareTheme business_info:businessInfo bot_info:botInfo = UserFullInfo;

//@description Represents a list of users @total_count Approximate total number of users found @user_ids A list of user identifiers
users total_count:int32 user_ids:vector<int53> = Users;

//@description Represents a list of found users @user_ids Identifiers of the found users @next_offset The offset for the next request. If empty, then there are no more results
foundUsers user_ids:vector<int53> next_offset:string = FoundUsers;


//@description Contains information about a chat administrator
//@user_id User identifier of the administrator
//@custom_title Custom title of the administrator
//@is_owner True, if the user is the owner of the chat
//@can_be_edited True, if the current user can edit the administrator privileges for the administrator
chatAdministrator user_id:int53 custom_title:string is_owner:Bool can_be_edited:Bool = ChatAdministrator;

//@description Represents a list of chat administrators @administrators A list of chat administrators
chatAdministrators administrators:vector<chatAdministrator> = ChatAdministrators;


//@class ChatMemberStatus @description Provides information about the status of a member in a chat

//@description The user is the owner of the chat and has all the administrator privileges
//@is_anonymous True, if the creator isn't shown in the chat member list and sends messages anonymously; applicable to supergroups only
//@is_member True, if the user is a member of the chat
chatMemberStatusCreator is_anonymous:Bool is_member:Bool = ChatMemberStatus;

//@description The user is a member of the chat and has some additional privileges. In basic groups, administrators have all applicable rights.
//-In supergroups and channels, any subset of the rights can be chosen for an administrator
//@can_be_edited True, if the current user can edit the administrator privileges for the called user
//@rights Rights of the administrator
chatMemberStatusAdministrator can_be_edited:Bool rights:chatAdministratorRights = ChatMemberStatus;

//@description The user is a member of the chat, without any additional privileges or restrictions
//@member_until_date Point in time (Unix timestamp) when the user will be removed from the chat because of the expired subscription; 0 if never. Ignored in setChatMemberStatus
chatMemberStatusMember member_until_date:int32 = ChatMemberStatus;

//@description The user is under certain restrictions in the chat. Not supported in basic groups and channels
//@is_member True, if the user is a member of the chat
//@restricted_until_date Point in time (Unix timestamp) when restrictions will be lifted from the user; 0 if never.
//-If the user is restricted for more than 366 days or for less than 30 seconds from the current time, the user is considered to be restricted forever
//@permissions User permissions in the chat
chatMemberStatusRestricted is_member:Bool restricted_until_date:int32 permissions:chatPermissions = ChatMemberStatus;

//@description The user or the chat is not a chat member
chatMemberStatusLeft = ChatMemberStatus;

//@description The user or the chat was banned (and hence is not a member of the chat).
//-Implies the user can't return to the chat, view messages, or be used as a participant identifier to join a video chat of the chat
//@banned_until_date Point in time (Unix timestamp) when the user will be unbanned; 0 if never. If the user is banned for more than 366 days
//-or for less than 30 seconds from the current time, the user is considered to be banned forever. Always 0 in basic groups
chatMemberStatusBanned banned_until_date:int32 = ChatMemberStatus;


//@description Describes a user or a chat as a member of another chat
//@member_id Identifier of the chat member. Currently, other chats can only be Left or Banned.
//-Only supergroups and channels can have other chats as Left or Banned members and these chats must be supergroups or channels
//@tag Tag of the chat member or its custom title if the member is an administrator of the chat; 0-16 characters without emoji; applicable to basic groups and supergroups only
//@inviter_user_id Identifier of a user who invited/promoted/banned this member in the chat; 0 if unknown
//@joined_chat_date Point in time (Unix timestamp) when the user joined/was promoted/was banned in the chat
//@status Status of the member in the chat
chatMember member_id:MessageSender tag:string inviter_user_id:int53 joined_chat_date:int32 status:ChatMemberStatus = ChatMember;

//@description Contains a list of chat members @total_count Approximate total number of chat members found @members A list of chat members
chatMembers total_count:int32 members:vector<chatMember> = ChatMembers;


//@class ChatMembersFilter @description Specifies the kind of chat members to return in searchChatMembers

//@description Returns contacts of the user
chatMembersFilterContacts = ChatMembersFilter;

//@description Returns the owner and administrators
chatMembersFilterAdministrators = ChatMembersFilter;

//@description Returns all chat members, including restricted chat members
chatMembersFilterMembers = ChatMembersFilter;

//@description Returns users who can be mentioned in the chat @topic_id Identifier of the topic in which the users will be mentioned; pass null if none
chatMembersFilterMention topic_id:MessageTopic = ChatMembersFilter;

//@description Returns users under certain restrictions in the chat; can be used only by administrators in a supergroup
chatMembersFilterRestricted = ChatMembersFilter;

//@description Returns users banned from the chat; can be used only by administrators in a supergroup or in a channel
chatMembersFilterBanned = ChatMembersFilter;

//@description Returns bot members of the chat
chatMembersFilterBots = ChatMembersFilter;


//@class SupergroupMembersFilter @description Specifies the kind of chat members to return in getSupergroupMembers

//@description Returns recently active users in reverse chronological order
supergroupMembersFilterRecent = SupergroupMembersFilter;

//@description Returns contacts of the current user who are members of the supergroup or channel @query Query to search for
supergroupMembersFilterContacts query:string = SupergroupMembersFilter;

//@description Returns the owner and administrators
supergroupMembersFilterAdministrators = SupergroupMembersFilter;

//@description Used to search for supergroup or channel members via a (string) query @query Query to search for
supergroupMembersFilterSearch query:string = SupergroupMembersFilter;

//@description Returns restricted supergroup members; can be used only by administrators @query Query to search for
supergroupMembersFilterRestricted query:string = SupergroupMembersFilter;

//@description Returns users banned from the supergroup or channel; can be used only by administrators @query Query to search for
supergroupMembersFilterBanned query:string = SupergroupMembersFilter;

//@description Returns users who can be mentioned in the supergroup
//@query Query to search for
//@topic_id Identifier of the topic in which the users will be mentioned; pass null if none
supergroupMembersFilterMention query:string topic_id:MessageTopic = SupergroupMembersFilter;

//@description Returns bot members of the supergroup or channel
supergroupMembersFilterBots = SupergroupMembersFilter;


//@class ChatJoinResult @description Describes result of join of a chat by the current user

//@description The chat was joined successfully @chat_id Identifier of the chat
chatJoinResultSuccess chat_id:int53 = ChatJoinResult;

//@description The join request was sent and has to be approved by administrators of the chat
chatJoinResultRequestSent = ChatJoinResult;

//@description An approval from a guard bot through a Web App is required to join the chat
//@bot_user_id Identifier of the guard bot
//@query_id Unique identifier of the join request, which will be used in getGuardBotWebAppUrl and updateChatJoinResult
chatJoinResultGuardBotApprovalRequired bot_user_id:int53 query_id:int64 = ChatJoinResult;

//@description The join was declined by the guard bot
chatJoinResultDeclined = ChatJoinResult;


//@class ChatJoinRequestResult @description Describes result of a chat join request

//@description The request was approved
chatJoinRequestResultApproved = ChatJoinRequestResult;

//@description The request was declined
chatJoinRequestResultDeclined = ChatJoinRequestResult;

//@description The request was postponed without a decision
chatJoinRequestResultQueued = ChatJoinRequestResult;


//@description Contains a chat invite link
//@invite_link Chat invite link
//@name Name of the link
//@creator_user_id User identifier of an administrator who created the link
//@date Point in time (Unix timestamp) when the link was created
//@edit_date Point in time (Unix timestamp) when the link was last edited; 0 if never or unknown
//@expiration_date Point in time (Unix timestamp) when the link will expire; 0 if never
//@subscription_pricing Information about the subscription plan that is applied to the users joining the chat by the link; may be null if the link doesn't require a subscription
//@member_limit The maximum number of members who can join the chat using the link simultaneously; 0 if not limited. Always 0 if the link requires approval
//@member_count Number of chat members who joined the chat using the link
//@expired_member_count Number of chat members who joined the chat using the link, but have already left because of an expired subscription; for subscription links only
//@pending_join_request_count Number of pending join requests created using this link
//@creates_join_request True, if the link only creates a join request. If true, the total number of joining members will be unlimited
//@is_primary True, if the link is primary. A primary invite link can't have a name, expiration date, or usage limit.
//-A primary link can create join requests only if this is set up using toggleSupergroupJoinByRequest.
//-There is exactly one primary invite link for each administrator with can_invite_users right at a given time
//@is_revoked True, if the link was revoked
chatInviteLink invite_link:string name:string creator_user_id:int53 date:int32 edit_date:int32 expiration_date:int32 subscription_pricing:starSubscriptionPricing member_limit:int32 member_count:int32 expired_member_count:int32 pending_join_request_count:int32 creates_join_request:Bool is_primary:Bool is_revoked:Bool = ChatInviteLink;

//@description Contains a list of chat invite links @total_count Approximate total number of chat invite links found @invite_links List of invite links
chatInviteLinks total_count:int32 invite_links:vector<chatInviteLink> = ChatInviteLinks;

//@description Describes a chat administrator with a number of active and revoked chat invite links
//@user_id Administrator's user identifier
//@invite_link_count Number of active invite links
//@revoked_invite_link_count Number of revoked invite links
chatInviteLinkCount user_id:int53 invite_link_count:int32 revoked_invite_link_count:int32 = ChatInviteLinkCount;

//@description Contains a list of chat invite link counts @invite_link_counts List of invite link counts
chatInviteLinkCounts invite_link_counts:vector<chatInviteLinkCount> = ChatInviteLinkCounts;

//@description Describes a chat member who joined a chat via an invite link
//@user_id User identifier
//@joined_chat_date Point in time (Unix timestamp) when the user joined the chat
//@via_chat_folder_invite_link True, if the user has joined the chat using an invite link for a chat folder
//@approver_user_id User identifier of the chat administrator who approved the user join request
chatInviteLinkMember user_id:int53 joined_chat_date:int32 via_chat_folder_invite_link:Bool approver_user_id:int53 = ChatInviteLinkMember;

//@description Contains a list of chat members who joined a chat via an invite link
//@total_count Approximate total number of chat members found
//@members List of chat members who joined a chat via an invite link
chatInviteLinkMembers total_count:int32 members:vector<chatInviteLinkMember> = ChatInviteLinkMembers;


//@class InviteLinkChatType @description Describes the type of chat to which an invite link points

//@description The link is an invite link for a basic group
inviteLinkChatTypeBasicGroup = InviteLinkChatType;

//@description The link is an invite link for a supergroup
inviteLinkChatTypeSupergroup = InviteLinkChatType;

//@description The link is an invite link for a channel
inviteLinkChatTypeChannel = InviteLinkChatType;


//@description Contains information about the subscription plan that must be paid for by the user to use a chat invite link
//@pricing Information about the subscription plan that must be paid for by the user to use the link
//@can_reuse True, if the user has already paid for the subscription and can use joinChatByInviteLink to join the subscribed chat again
//@form_id Identifier of the payment form to use for subscription payment; 0 if the subscription can't be paid for
chatInviteLinkSubscriptionInfo pricing:starSubscriptionPricing can_reuse:Bool form_id:int64 = ChatInviteLinkSubscriptionInfo;

//@description Contains information about a chat invite link
//@chat_id Chat identifier of the invite link; 0 if the user has no access to the chat before joining
//@accessible_for If non-zero, the amount of time for which read access to the chat will remain available, in seconds
//@type Type of the chat
//@title Title of the chat
//@photo Chat photo; may be null
//@accent_color_id Identifier of the accent color for chat title and background of chat photo
//@param_description Chat description
//@member_count Number of members in the chat
//@member_user_ids User identifiers of some chat members who may be known to the current user
//@subscription_info Information about the subscription plan that must be paid for by the user to use the link; may be null if the link doesn't require a subscription
//@creates_join_request True, if the link only creates a join request
//@is_public True, if the chat is a public supergroup or channel, i.e., it has a username or it is a location-based supergroup
//@verification_status Information about the verification status of the chat; may be null if none
chatInviteLinkInfo chat_id:int53 accessible_for:int32 type:InviteLinkChatType title:string photo:chatPhotoInfo accent_color_id:int32 description:string member_count:int32 member_user_ids:vector<int53> subscription_info:chatInviteLinkSubscriptionInfo creates_join_request:Bool is_public:Bool verification_status:verificationStatus = ChatInviteLinkInfo;


//@description Describes a user who sent a join request and waits for administrator approval
//@user_id User identifier
//@date Point in time (Unix timestamp) when the user sent the join request
//@bio A short bio of the user
chatJoinRequest user_id:int53 date:int32 bio:string = ChatJoinRequest;

//@description Contains a list of requests to join a chat @total_count Approximate total number of requests found @requests List of the requests
chatJoinRequests total_count:int32 requests:vector<chatJoinRequest> = ChatJoinRequests;

//@description Contains information about pending join requests for a chat
//@total_count Total number of pending join requests
//@user_ids Identifiers of at most 3 users who sent the newest pending join requests
chatJoinRequestsInfo total_count:int32 user_ids:vector<int53> = ChatJoinRequestsInfo;


//@description Represents a basic group of 0-200 users (must be upgraded to a supergroup to accommodate more than 200 users)
//@id Group identifier
//@member_count Number of members in the group
//@status Status of the current user in the group
//@is_active True, if the group is active
//@upgraded_to_supergroup_id Identifier of the supergroup to which this group was upgraded; 0 if none
basicGroup id:int53 member_count:int32 status:ChatMemberStatus is_active:Bool upgraded_to_supergroup_id:int53 = BasicGroup;

//@description Contains full information about a basic group
//@photo Chat photo; may be null if empty or unknown. If non-null, then it is the same photo as in chat.photo
//@param_description Group description. Updated only after the basic group is opened
//@creator_user_id User identifier of the creator of the group; 0 if unknown
//@members Group members
//@can_hide_members True, if non-administrators and non-bots can be hidden in responses to getSupergroupMembers and searchChatMembers for non-administrators
//-after upgrading the basic group to a supergroup
//@can_toggle_aggressive_anti_spam True, if aggressive anti-spam checks can be enabled or disabled in the supergroup after upgrading the basic group to a supergroup
//@invite_link Primary invite link for this group; may be null. For chat administrators with can_invite_users right only. Updated only after the basic group is opened
//@bot_commands List of commands of bots in the group
basicGroupFullInfo photo:chatPhoto description:string creator_user_id:int53 members:vector<chatMember> can_hide_members:Bool can_toggle_aggressive_anti_spam:Bool invite_link:chatInviteLink bot_commands:vector<botCommands> = BasicGroupFullInfo;


//@description Represents a supergroup or channel with zero or more members (subscribers in the case of channels)
//@id Supergroup or channel identifier
//@usernames Usernames of the supergroup or channel; may be null
//@date Point in time (Unix timestamp) when the current user joined, or the point in time when the supergroup or channel was created, in case the user is not a member
//@status Status of the current user in the supergroup or channel
//@member_count Number of members in the supergroup or channel; 0 if unknown. Currently, it is guaranteed to be known only if the supergroup or channel was received through
//-getChatSimilarChats, getChatsToPostStories, getCreatedPublicChats, getGroupsInCommon, getInactiveSupergroupChats, getRecommendedChats, getSuitableDiscussionChats,
//-getUserPrivacySettingRules, getVideoChatAvailableParticipants, searchPublicChats, or in chatFolderInviteLinkInfo.missing_chat_ids, or in userFullInfo.personal_chat_id,
//-or for chats with messages or stories from publicForwards and foundStories
//@boost_level Approximate boost level for the chat
//@has_automatic_translation True, if automatic translation of messages is enabled in the channel
//@has_linked_chat True, if the channel has a discussion group, or the supergroup is the designated discussion group for a channel
//@has_location True, if the supergroup is connected to a location, i.e., the supergroup is a location-based supergroup
//@sign_messages True, if messages sent to the channel contain the name of the sender. This field is only applicable to channels
//@show_message_sender True, if messages sent to the channel have information about the sender user. This field is only applicable to channels
//@is_hidden_from_chat_lists True, if the channel isn't shown in chat lists because the current user joined it only for the newsfeed. This field is only applicable to channels
//@join_to_send_messages True, if users need to join the supergroup before they can send messages. May be false only for discussion supergroups and channel direct messages groups
//@join_by_request True, if all users directly joining the supergroup need to be approved by supergroup administrators
//@is_slow_mode_enabled True, if the slow mode is enabled in the supergroup
//@is_channel True, if the supergroup is a channel, which can have an unlimited number of subscribers, but only administrators can post there and see the list of subscribers
//@is_broadcast_group True, if the supergroup is a broadcast group, i.e., only administrators can send messages and there is no limit on the number of members
//@is_forum True, if the supergroup is a forum with topics
//@is_direct_messages_group True, if the supergroup is a direct messages group for a channel chat
//@is_administered_direct_messages_group True, if the supergroup is a direct messages group for a channel chat that is administered by the current user
//@verification_status Information about the verification status of the supergroup or channel; may be null if none
//@has_direct_messages_group True, if the channel has a direct messages group
//@has_forum_tabs True, if the supergroup is a forum whose topics are shown in the same way as in channel direct messages groups
//@has_forum_sidebar True, if the supergroup is a forum whose topics are shown in a sidebar. If true, then has_forum_tabs is false
//@restriction_info Information about the restrictions that must be applied to the corresponding supergroup or channel chat; may be null if none
//@paid_message_star_count Number of Telegram Stars that must be paid by non-administrator users of the supergroup chat for each sent message
//@active_story_state State of active stories of the supergroup or channel; may be null if there are no active stories
supergroup id:int53 usernames:usernames date:int32 status:ChatMemberStatus member_count:int32 boost_level:int32 has_automatic_translation:Bool has_linked_chat:Bool has_location:Bool sign_messages:Bool show_message_sender:Bool is_hidden_from_chat_lists:Bool join_to_send_messages:Bool join_by_request:Bool is_slow_mode_enabled:Bool is_channel:Bool is_broadcast_group:Bool is_forum:Bool is_direct_messages_group:Bool is_administered_direct_messages_group:Bool verification_status:verificationStatus has_direct_messages_group:Bool has_forum_tabs:Bool has_forum_sidebar:Bool restriction_info:restrictionInfo paid_message_star_count:int53 active_story_state:ActiveStoryState = Supergroup;

//@description Contains full information about a supergroup or channel
//@photo Chat photo; may be null if empty or unknown. If non-null, then it is the same photo as in chat.photo
//@community_id Identifier of the community to which the corresponding chat was added
//@param_description Supergroup or channel description
//@member_count Number of members in the supergroup or channel; 0 if unknown
//@administrator_count Number of privileged users in the supergroup or channel; 0 if unknown
//@restricted_count Number of restricted users in the supergroup; 0 if unknown
//@banned_count Number of users banned from the chat; 0 if unknown
//@linked_chat_id Chat identifier of a discussion group for the channel, or a channel, for which the supergroup is the designated discussion group; 0 if none or unknown
//@direct_messages_chat_id Chat identifier of a direct messages group for the channel, or a channel, for which the supergroup is the designated direct messages group; 0 if none
//@slow_mode_delay Delay between consecutive sent messages for non-administrator supergroup members, in seconds
//@slow_mode_delay_expires_in Time left before the next message can be sent in the supergroup, in seconds.
//-An updateSupergroupFullInfo update is not triggered when the value of this field changes, but both new and old values are non-zero
//@can_enable_paid_messages True, if paid messages can be enabled in the supergroup chat; for supergroups only
//@can_enable_paid_reaction True, if the paid reaction can be enabled in the channel chat; for channels only
//@can_get_members True, if members of the chat can be retrieved via getSupergroupMembers or searchChatMembers
//@has_hidden_members True, if non-administrators can receive only administrators and bots using getSupergroupMembers or searchChatMembers
//@can_hide_members True, if non-administrators and non-bots can be hidden in responses to getSupergroupMembers and searchChatMembers for non-administrators
//@can_set_sticker_set True, if the supergroup sticker set can be changed
//@can_set_location True, if the supergroup location can be changed
//@can_get_statistics True, if the supergroup or channel statistics are available
//@can_get_revenue_statistics True, if the supergroup or channel revenue statistics are available
//@can_get_star_revenue_statistics True, if the supergroup or channel Telegram Star revenue statistics are available
//@can_send_gift True, if the user can send a gift to the supergroup or channel using sendGift or transferGift
//@can_toggle_aggressive_anti_spam True, if aggressive anti-spam checks can be enabled or disabled in the supergroup
//@is_all_history_available True, if new chat members will have access to old messages. In public, discussion, or forum groups and all channels, old messages are always available,
//-so this option affects only private non-forum supergroups without a linked chat. The value of this field is only available to chat administrators
//@can_have_sponsored_messages True, if the chat can have sponsored messages. The value of this field is only available to the owner of the chat
//@has_aggressive_anti_spam_enabled True, if aggressive anti-spam checks are enabled in the supergroup. The value of this field is only available to chat administrators
//@has_paid_media_allowed True, if paid media can be sent and forwarded to the channel chat; for channels only
//@has_pinned_stories True, if the supergroup or channel has pinned stories
//@gift_count Number of gifts saved to the profile for channels without can_post_messages administrator right; otherwise, the total number of received gifts
//@my_boost_count Number of times the current user boosted the supergroup or channel
//@unrestrict_boost_count Number of times the supergroup must be boosted by a user to ignore slow mode and chat permission restrictions; 0 if unspecified
//@outgoing_paid_message_star_count Number of Telegram Stars that must be paid by the current user for each sent message to the supergroup
//@sticker_set_id Identifier of the supergroup sticker set that must be shown before user sticker sets; 0 if none
//@custom_emoji_sticker_set_id Identifier of the custom emoji sticker set that can be used in the supergroup without a Telegram Premium subscription; 0 if none
//@location Location to which the supergroup is connected; may be null if none
//@invite_link Primary invite link for the chat; may be null. For chat administrators with can_invite_users right only
//@guard_bot_user_id User identifier of the guard bot in the group; for chat administrators only
//@bot_commands List of commands of bots in the group
//@bot_verification Information about the verification status of the supergroup or the channel provided by a bot; may be null if none or unknown
//@main_profile_tab The main tab chosen by the administrators of the channel; may be null if not chosen manually
//@share_theme Theme of the screen for sharing a link to the supergroup or the channel; may be null if the default theme is used
//@upgraded_from_basic_group_id Identifier of the basic group from which the supergroup was upgraded; 0 if none
//@upgraded_from_max_message_id Identifier of the last message in the basic group from which the supergroup was upgraded; 0 if none
supergroupFullInfo photo:chatPhoto community_id:int53 description:string member_count:int32 administrator_count:int32 restricted_count:int32 banned_count:int32 linked_chat_id:int53 direct_messages_chat_id:int53 slow_mode_delay:int32 slow_mode_delay_expires_in:double can_enable_paid_messages:Bool can_enable_paid_reaction:Bool can_get_members:Bool has_hidden_members:Bool can_hide_members:Bool can_set_sticker_set:Bool can_set_location:Bool can_get_statistics:Bool can_get_revenue_statistics:Bool can_get_star_revenue_statistics:Bool can_send_gift:Bool can_toggle_aggressive_anti_spam:Bool is_all_history_available:Bool can_have_sponsored_messages:Bool has_aggressive_anti_spam_enabled:Bool has_paid_media_allowed:Bool has_pinned_stories:Bool gift_count:int32 my_boost_count:int32 unrestrict_boost_count:int32 outgoing_paid_message_star_count:int53 sticker_set_id:int64 custom_emoji_sticker_set_id:int64 location:chatLocation invite_link:chatInviteLink guard_bot_user_id:int53 bot_commands:vector<botCommands> bot_verification:botVerification main_profile_tab:ProfileTab share_theme:ProfileShareTheme upgraded_from_basic_group_id:int53 upgraded_from_max_message_id:int53 = SupergroupFullInfo;


//@class SecretChatState @description Describes the current secret chat state

//@description The secret chat is not yet created; waiting for the other user to get online
secretChatStatePending = SecretChatState;

//@description The secret chat is ready to use
secretChatStateReady = SecretChatState;

//@description The secret chat is closed
secretChatStateClosed = SecretChatState;


//@description Represents a secret chat
//@id Secret chat identifier
//@user_id Identifier of the chat partner
//@state State of the secret chat
//@is_outbound True, if the chat was created by the current user; false otherwise
//@key_hash Hash of the currently used key for comparison with the hash of the chat partner's key. This is a string of 36 little-endian bytes,
//-which must be split into groups of 2 bits, each denoting a pixel of one of 4 colors FFFFFF, D5E6F3, 2D5775, and 2F99C9.
//-The pixels must be used to make a 12x12 square image filled from left to right, top to bottom.
//-Alternatively, the first 32 bytes of the hash can be converted to the hexadecimal format and printed as 32 2-digit hex numbers
//@layer Secret chat layer; determines features supported by the chat partner's application. Nested text entities and underline and strikethrough entities are supported if the layer >= 101;
//-files larger than 2000 MB are supported if the layer >= 143; spoiler and custom emoji text entities are supported if the layer >= 144
secretChat id:int32 user_id:int53 state:SecretChatState is_outbound:Bool key_hash:bytes layer:int32 = SecretChat;


//@description Contains information about public post search limits
//@daily_free_query_count Number of queries that can be sent daily for free
//@remaining_free_query_count Number of remaining free queries today
//@next_free_query_in Amount of time till the next free query can be sent; 0 if it can be sent now
//@star_count Number of Telegram Stars that must be paid for each non-free query
//@is_current_query_free True, if the search for the specified query isn't charged
publicPostSearchLimits daily_free_query_count:int32 remaining_free_query_count:int32 next_free_query_in:int32 star_count:int53 is_current_query_free:Bool = PublicPostSearchLimits;


//@class MessageSender @description Contains information about the sender of a message

//@description The message was sent by a known user @user_id Identifier of the user who sent the message
messageSenderUser user_id:int53 = MessageSender;

//@description The message was sent on behalf of a chat @chat_id Identifier of the chat that sent the message
messageSenderChat chat_id:int53 = MessageSender;


//@description Represents a list of message senders @total_count Approximate total number of message senders found @senders List of message senders
messageSenders total_count:int32 senders:vector<MessageSender> = MessageSenders;


//@description Represents a message sender that can be used to send messages in a chat
//@sender The message sender
//@needs_premium True, if Telegram Premium is needed to use the message sender
chatMessageSender sender:MessageSender needs_premium:Bool = ChatMessageSender;

//@description Represents a list of message senders that can be used to send messages in a chat @senders List of available message senders
chatMessageSenders senders:vector<chatMessageSender> = ChatMessageSenders;


//@description Represents a poll voter
//@voter_id The voter identifier
//@date Point in time (Unix timestamp) when the vote was added
pollVoter voter_id:MessageSender date:int32 = PollVoter;

//@description Represents a list of poll voters @total_count Approximate total number of poll voters found @voters List of poll voters
pollVoters total_count:int32 voters:vector<pollVoter> = PollVoters;


//@class MessageReadDate @description Describes read date of a recent outgoing message in a private chat

//@description Contains read date of the message @read_date Point in time (Unix timestamp) when the message was read by the other user
messageReadDateRead read_date:int32 = MessageReadDate;

//@description The message is still unread
messageReadDateUnread = MessageReadDate;

//@description The message is too old to get the read date
messageReadDateTooOld = MessageReadDate;

//@description The read date is unknown due to the privacy settings of the other user
messageReadDateUserPrivacyRestricted = MessageReadDate;

//@description The read date is unknown due to the privacy settings of the current user, but will be known if the user subscribes to Telegram Premium
messageReadDateMyPrivacyRestricted = MessageReadDate;


//@description Represents a viewer of a message @user_id User identifier of the viewer @view_date Approximate point in time (Unix timestamp) when the message was viewed
messageViewer user_id:int53 view_date:int32 = MessageViewer;

//@description Represents a list of message viewers @viewers List of message viewers
messageViewers viewers:vector<messageViewer> = MessageViewers;


//@class MessageOrigin @description Contains information about the origin of a message

//@description The message was originally sent by a known user @sender_user_id Identifier of the user who originally sent the message
messageOriginUser sender_user_id:int53 = MessageOrigin;

//@description The message was originally sent by a user who is hidden by their privacy settings @sender_name Name of the sender
messageOriginHiddenUser sender_name:string = MessageOrigin;

//@description The message was originally sent on behalf of a chat
//@sender_chat_id Identifier of the chat that originally sent the message
//@author_signature For messages originally sent by an anonymous chat administrator, original message author signature
messageOriginChat sender_chat_id:int53 author_signature:string = MessageOrigin;

//@description The message was originally a post in a channel
//@chat_id Identifier of the channel chat to which the message was originally sent
//@message_id Message identifier of the original message
//@author_signature Original post author signature
messageOriginChannel chat_id:int53 message_id:int53 author_signature:string = MessageOrigin;


//@description Contains information about the last message from which a new message was last forwarded
//@chat_id Identifier of the chat to which the message that was forwarded belonged; may be 0 if unknown
//@message_id Identifier of the message; may be 0 if unknown
//@sender_id Identifier of the sender of the message; may be null if unknown or the new message wasn't forwarded to Saved Messages
//@sender_name Name of the sender of the message if the sender is hidden by their privacy settings
//@date Point in time (Unix timestamp) when the message was sent; 0 if unknown
//@is_outgoing True, if the message that was forwarded is outgoing; always false if the sender is unknown
forwardSource chat_id:int53 message_id:int53 sender_id:MessageSender sender_name:string date:int32 is_outgoing:Bool = ForwardSource;


//@class ReactionType @description Describes type of message reaction

//@description A reaction with an emoji @emoji Text representation of the reaction
reactionTypeEmoji emoji:string = ReactionType;

//@description A reaction with a custom emoji @custom_emoji_id Unique identifier of the custom emoji
reactionTypeCustomEmoji custom_emoji_id:int64 = ReactionType;

//@description The paid reaction in a channel chat
reactionTypePaid = ReactionType;


//@class PaidReactionType @description Describes type of paid message reaction

//@description A paid reaction on behalf of the current user
paidReactionTypeRegular = PaidReactionType;

//@description An anonymous paid reaction
paidReactionTypeAnonymous = PaidReactionType;

//@description A paid reaction on behalf of an owned chat @chat_id Identifier of the chat
paidReactionTypeChat chat_id:int53 = PaidReactionType;


//@description Contains information about a user who added paid reactions
//@sender_id Identifier of the user or chat that added the reactions; may be null for anonymous reactors that aren't the current user
//@star_count Number of Telegram Stars added
//@is_top True, if the reactor is one of the most active reactors; may be false if the reactor is the current user
//@is_me True, if the paid reaction was added by the current user
//@is_anonymous True, if the reactor is anonymous
paidReactor sender_id:MessageSender star_count:int53 is_top:Bool is_me:Bool is_anonymous:Bool = PaidReactor;

//@description Contains a list of users and chats that spend the most money on paid messages and reactions in a live story
//@total_star_count Total amount of spent Telegram Stars
//@top_donors List of top donors in the live story
liveStoryDonors total_star_count:int53 top_donors:vector<paidReactor> = LiveStoryDonors;

//@description Contains information about a forwarded message
//@origin Origin of the forwarded message
//@date Point in time (Unix timestamp) when the message was originally sent
//@source For messages forwarded to the chat with the current user (Saved Messages), to the Replies bot chat, or to the channel's discussion group,
//-information about the source message from which the message was last forwarded; may be null for other forwards or if unknown
//@public_service_announcement_type The type of public service announcement for the forwarded message
messageForwardInfo origin:MessageOrigin date:int32 source:forwardSource public_service_announcement_type:string = MessageForwardInfo;

//@description Contains information about a message created with importMessages
//@sender_name Name of the original sender
//@date Point in time (Unix timestamp) when the message was originally sent
messageImportInfo sender_name:string date:int32 = MessageImportInfo;

//@description Contains information about replies to a message
//@reply_count Number of times the message was directly or indirectly replied to
//@recent_replier_ids Identifiers of at most 3 recent repliers to the message; available in channels with a discussion supergroup.
//-The users and chats are expected to be inaccessible: only their photo and name will be available
//@last_read_inbox_message_id Identifier of the last read incoming reply to the message
//@last_read_outbox_message_id Identifier of the last read outgoing reply to the message
//@last_message_id Identifier of the last reply to the message
messageReplyInfo reply_count:int32 recent_replier_ids:vector<MessageSender> last_read_inbox_message_id:int53 last_read_outbox_message_id:int53 last_message_id:int53 = MessageReplyInfo;

//@description Contains information about a reaction to a message
//@type Type of the reaction
//@total_count Number of times the reaction was added
//@is_chosen True, if the reaction is chosen by the current user
//@used_sender_id Identifier of the message sender used by the current user to add the reaction; may be null if unknown or the reaction isn't chosen
//@recent_sender_ids Identifiers of at most 3 recent message senders who added the reaction; available in private, basic group and supergroup chats
messageReaction type:ReactionType total_count:int32 is_chosen:Bool used_sender_id:MessageSender recent_sender_ids:vector<MessageSender> = MessageReaction;

//@description Contains a list of reactions added to a message
//@reactions List of added reactions
//@are_tags True, if the reactions are tags and Telegram Premium users can filter messages by them
//@paid_reactors Information about top users who added the paid reaction
//@can_get_added_reactions True, if the list of added reactions is available using getMessageAddedReactions
messageReactions reactions:vector<messageReaction> are_tags:Bool paid_reactors:vector<paidReactor> can_get_added_reactions:Bool = MessageReactions;

//@description Contains information about interactions with a message
//@view_count Number of times the message was viewed
//@forward_count Number of times the message was forwarded
//@reply_info Information about direct or indirect replies to the message; may be null.
//-Currently, available only in channels with a discussion supergroup and discussion supergroups for messages that are not replies themselves
//@reactions The list of reactions or tags added to the message; may be null
messageInteractionInfo view_count:int32 forward_count:int32 reply_info:messageReplyInfo reactions:messageReactions = MessageInteractionInfo;

//@description Contains information about an unread reaction to a message
//@type Type of the reaction
//@sender_id Identifier of the sender who added the reaction
//@is_big True, if the reaction was added with a big animation
unreadReaction type:ReactionType sender_id:MessageSender is_big:Bool = UnreadReaction;


//@class MessageTopic @description Describes a topic of messages in a chat

//@description A topic in a non-forum supergroup chat @message_thread_id Unique identifier of the message thread
messageTopicThread message_thread_id:int53 = MessageTopic;

//@description A topic in a forum supergroup chat or a chat with a bot @forum_topic_id Unique identifier of the forum topic
messageTopicForum forum_topic_id:int32 = MessageTopic;

//@description A topic in a channel direct messages chat administered by the current user @direct_messages_chat_topic_id Unique identifier of the topic
messageTopicDirectMessages direct_messages_chat_topic_id:int53 = MessageTopic;

//@description A topic in the Saved Messages chat @saved_messages_topic_id Unique identifier of the Saved Messages topic
messageTopicSavedMessages saved_messages_topic_id:int53 = MessageTopic;


//@class MessageEffectType @description Describes type of emoji effect

//@description An effect from an emoji reaction @select_animation Select animation for the effect in TGS format @effect_animation Effect animation for the effect in TGS format
messageEffectTypeEmojiReaction select_animation:sticker effect_animation:sticker = MessageEffectType;

//@description An effect from a premium sticker @sticker The premium sticker. The effect can be found at sticker.full_type.premium_animation
messageEffectTypePremiumSticker sticker:sticker = MessageEffectType;


//@description Contains information about an effect added to a message
//@id Unique identifier of the effect
//@static_icon Static icon for the effect in WEBP format; may be null if none
//@emoji Emoji corresponding to the effect that can be used if the static icon isn't available
//@is_premium True, if a Telegram Premium subscription is required to use the effect
//@type Type of the effect
messageEffect id:int64 static_icon:sticker emoji:string is_premium:Bool type:MessageEffectType = MessageEffect;


//@class MessageSendingState @description Contains information about the sending state of the message

//@description The message is being sent now, but has not yet been delivered to the server @sending_id Non-persistent message sending identifier, specified by the application
messageSendingStatePending sending_id:int32 = MessageSendingState;

//@description The message failed to be sent
//@error The cause of the message sending failure
//@can_retry True, if the message can be re-sent using resendMessages or readdQuickReplyShortcutMessages
//@need_another_sender True, if the message can be re-sent only on behalf of a different sender
//@need_another_reply_quote True, if the message can be re-sent only if another quote is chosen in the message that is replied to by the given message
//@need_drop_reply True, if the message can be re-sent only if the message to be replied to is removed. This will be done automatically by resendMessages
//@required_paid_message_star_count The number of Telegram Stars that must be paid to send the message; 0 if the current amount is correct
//@retry_after Time left before the message can be re-sent, in seconds. No update is sent when this field changes
messageSendingStateFailed error:error can_retry:Bool need_another_sender:Bool need_another_reply_quote:Bool need_drop_reply:Bool required_paid_message_star_count:int53 retry_after:double = MessageSendingState;


//@description Describes manually or automatically chosen quote from another message
//@text Text of the quote. Only Bold, Italic, Underline, Strikethrough, Spoiler, CustomEmoji, and DateTime entities can be present in the text.
//-May be empty if the quote was chosen from a rich message
//@rich_texts Rich text of the quote if it was chosen from a rich message; empty if the quote wasn't chosen from a rich message.
//-Only richTextPlain, richTextBold, richTextItalic, richTextUnderline, richTextStrikethrough, richTextSpoiler, richTextSubscript, richTextSuperscript,
//-richTextDateTime, richTextCustomEmoji, richTextMathematicalExpression, and richTexts can be present in the texts
//@position Approximate quote position in the original message in UTF-16 code units as specified by the message sender. For quotes from rich messages,
//-it is the position in the text formed by joining plain texts of all quotable texts of the message, separated by line feeds
//@is_manual True, if the quote was manually chosen by the message sender
textQuote text:formattedText rich_texts:vector<RichText> position:int32 is_manual:Bool = TextQuote;

//@description Describes manually chosen quote from another message
//@text Text of the quote; 0-getOption("message_reply_quote_length_max") characters.
//-Only Bold, Italic, Underline, Strikethrough, Spoiler, CustomEmoji, and DateTime entities are allowed to be kept and must be kept in the quote.
//-Ignored if rich_texts are non-empty
//@rich_texts Quote from a rich message; pass an empty array if the quote isn't chosen from a rich message.
//-Must contain one element for each quoted text of the message in the order of their appearance.
//-The first and the last elements can contain only a part of the corresponding text; all other elements must contain the whole text. Formatting of the quoted parts must be kept.
//-Mathematical expressions must be quoted entirely. Buttons in pageBlockButtonRow, anchors and dividers can't be quoted.
//-There can be up to 32 quoted texts with total length up to getOption("message_reply_quote_length_max") characters
//@position Quote position in the original message in UTF-16 code units. For quotes from rich messages, it is the position in the text formed by joining plain texts
//-of all quotable texts of the message, separated by line feeds
inputTextQuote text:formattedText rich_texts:vector<RichText> position:int32 = InputTextQuote;


//@class MessageReplyTo @description Contains information about the message or the story a message is replying to

//@description Describes a message replied to by a given message
//@chat_id The identifier of the chat to which the message belongs; may be 0 if the replied-to message is in an unknown chat
//@message_id The identifier of the message; may be 0 if the replied-to message is in an unknown chat
//@quote Chosen quote from the replied-to message; may be null if none
//@checklist_task_id Identifier of the checklist task in the original message that was replied to; 0 if none
//@poll_option_id Identifier of the poll option in the original message that was replied to; empty if none
//@origin Information about the origin of the message if the message was from another chat or topic; may be null for messages from the same chat
//@origin_send_date Point in time (Unix timestamp) when the message was sent if the message was from another chat or topic; 0 for messages from the same chat
//@content Media content of the message if the message was from another chat or topic; may be null for messages from the same chat and messages without media.
//-Can only be one of the following types: messageAnimation, messageAudio, messageChecklist, messageContact, messageDice, messageDocument, messageGame,
//-messageGiveaway, messageGiveawayWinners, messageInvoice, messageLocation, messagePaidMedia, messagePhoto, messagePoll, messageStakeDice,
//-messageSticker, messageStory, messageText (for link preview), messageVenue, messageVideo, messageVideoNote, messageVoiceNote, or messageWidget
messageReplyToMessage chat_id:int53 message_id:int53 quote:textQuote checklist_task_id:int32 poll_option_id:string origin:MessageOrigin origin_send_date:int32 content:MessageContent = MessageReplyTo;

//@description Describes a story replied to by a given message @story_poster_chat_id The identifier of the poster of the story @story_id The identifier of the story
messageReplyToStory story_poster_chat_id:int53 story_id:int32 = MessageReplyTo;


//@class InputMessageReplyTo @description Contains information about the message or the story to be replied to

//@description Describes a message to be replied to in the same chat and forum topic
//@message_id The identifier of the message to be replied to in the same chat and forum topic. A message can be replied to in the same chat and forum topic only if messageProperties.can_be_replied
//@quote Quote from the message to be replied to; pass null if none. Must always be null for replies in secret chats
//@checklist_task_id Identifier of the checklist task in the message to be replied to; pass 0 to reply to the whole message
//@poll_option_id Identifier of the poll option in the message to be replied to; pass an empty string if none
inputMessageReplyToMessage message_id:int53 quote:inputTextQuote checklist_task_id:int32 poll_option_id:string = InputMessageReplyTo;

//@description Describes a message to be replied to that is from a different chat or a forum topic; not supported in secret chats
//@chat_id The identifier of the chat to which the message to be replied to belongs
//@message_id The identifier of the message to be replied to in the specified chat. A message can be replied to in another chat or forum topic only if messageProperties.can_be_replied_in_another_chat
//@quote Quote from the message to be replied to; pass null if none
//@checklist_task_id Identifier of the checklist task in the message to be replied to; pass 0 to reply to the whole message
//@poll_option_id Identifier of the poll option in the message to be replied to; pass an empty string if none
inputMessageReplyToExternalMessage chat_id:int53 message_id:int53 quote:inputTextQuote checklist_task_id:int32 poll_option_id:string = InputMessageReplyTo;

//@description Describes a story to be replied to
//@story_poster_chat_id The identifier of the poster of the story. Currently, stories can be replied to only in the chat that posted the story; channel stories can't be replied to
//@story_id The identifier of the story
inputMessageReplyToStory story_poster_chat_id:int53 story_id:int32 = InputMessageReplyTo;

//@description Describes an ephemeral message to be replied to; for bots only @ephemeral_message_id The identifier of the ephemeral message to be replied to
inputMessageReplyToEphemeralMessage ephemeral_message_id:int32 = InputMessageReplyTo;


//@description Describes a fact-check added to the message by an independent checker
//@text Text of the fact-check
//@country_code A two-letter ISO 3166-1 alpha-2 country code of the country for which the fact-check is shown
factCheck text:formattedText country_code:string = FactCheck;

//@description Describes ephemeral content of a regular message, which must be shown instead of the regular content
//@can_be_saved True, if the content of the message can be saved locally
//@has_timestamped_media True, if media timestamp entities refer to media in this message as opposed to media in the replied-to message
//@content Content of the message
//@reply_markup Reply markup for the message; may be null if none
ephemeralMessageContent can_be_saved:Bool has_timestamped_media:Bool content:MessageContent reply_markup:ReplyMarkup = EphemeralMessageContent;


//@description Describes a message
//@id Message identifier; unique for the chat to which the message belongs
//@sender_id Identifier of the sender of the message
//@receiver_id Identifier of the user or the chat that received the ephemeral message; may be null. Always null for non-ephemeral messages
//@chat_id Chat identifier
//@sending_state The sending state of the message; may be null if the message isn't being sent and didn't fail to be sent
//@scheduling_state The scheduling state of the message; may be null if the message isn't scheduled
//@is_outgoing True, if the message is outgoing
//@is_pinned True, if the message is pinned
//@is_from_offline True, if the message was sent because of a scheduled action by the message sender, for example, as an away or greeting service message
//@can_be_saved True, if the content of the message can be saved locally
//@has_timestamped_media True, if media timestamp entities refer to media in this message as opposed to media in the replied-to message
//@is_channel_post True, if the message is a channel post. All messages to channels are channel posts; all other messages are not channel posts
//@is_paid_star_suggested_post True, if the message is a suggested channel post that was paid for in Telegram Stars;
//-a warning must be shown if the message is deleted in less than getOption("suggested_post_lifetime_min") seconds after sending
//@is_paid_gram_suggested_post True, if the message is a suggested channel post that was paid for in TON Grams;
//-a warning must be shown if the message is deleted in less than getOption("suggested_post_lifetime_min") seconds after sending
//@contains_unread_mention True, if the message contains an unread mention for the current user
//@contains_unread_poll_votes True, if the message is a poll message with unread votes
//@date Point in time (Unix timestamp) when the message was sent; 0 for scheduled messages
//@edit_date Point in time (Unix timestamp) when the message was last edited; 0 for scheduled messages. If getOption("show_message_edit_date_by_default") is true,
//-then the date must be shown along with the message instead of the date when the message was sent
//@forward_info Information about the initial message sender; may be null if none or unknown
//@import_info Information about the initial message for messages created with importMessages; may be null if the message isn't imported
//@interaction_info Information about interactions with the message; may be null if none
//@unread_reactions Information about unread reactions added to the message
//@fact_check Information about the fact-check added to the message; may be null if none
//@suggested_post_info Information about the suggested post; may be null if the message isn't a suggested post
//@reply_to Information about the message or the story this message is replying to; may be null if none
//@topic_id Identifier of the topic within the chat to which the message belongs; may be null if none; may change when the chat is converted to a forum or back
//@self_destruct_type The message's self-destruct type; may be null if none
//@self_destruct_in Time left before the message self-destruct timer expires, in seconds; 0 if self-destruction isn't scheduled yet
//@auto_delete_in Time left before the message will be automatically deleted by the message_auto_delete_time setting of the chat, in seconds; 0 if never
//@via_bot_user_id If non-zero, the user identifier of the inline bot through which this message was sent
//@guest_bot_caller_id The identifier of the user or chat that used a guest bot to send the message; may be null if none
//@sender_business_bot_user_id If non-zero, the user identifier of the business bot that sent this message
//@sender_boost_count Number of times the sender of the message boosted the supergroup at the time the message was sent; 0 if none or unknown.
//-For messages sent by the current user, supergroupFullInfo.my_boost_count must be used instead
//@sender_tag Tag of the sender of the message in the supergroup at the time the message was sent; may be empty if none or unknown.
//-For messages sent in basic groups or by supergroup administrators, the current custom title or tag must be used instead
//@paid_message_star_count The number of Telegram Stars the sender paid to send the message
//@author_signature For channel posts and anonymous group messages, optional author signature
//@media_album_id Unique identifier of an album this message belongs to; 0 if none. Only audios, documents, photos and videos can be grouped together in albums
//@effect_id Unique identifier of the effect added to the message; 0 if none
//@restriction_info Information about the restrictions that must be applied to the message content; may be null if none
//@summary_language_code IETF language tag of the message language in which it can be summarized; empty if a summary isn't available for the message
//@content Content of the message
//@ephemeral_content Content of the message, which is visible only to the current user and must be shown instead of the regular content; may be null if none
//@reply_markup Reply markup for the message; may be null if none
//@ephemeral_message_id Unique identifier of the ephemeral message if the message is ephemeral; for bots only
//@chat_instance Identifier that uniquely corresponds to the chat to which the message was sent; for bots only
message id:int53 sender_id:MessageSender receiver_id:MessageSender chat_id:int53 sending_state:MessageSendingState scheduling_state:MessageSchedulingState is_outgoing:Bool is_pinned:Bool is_from_offline:Bool can_be_saved:Bool has_timestamped_media:Bool is_channel_post:Bool is_paid_star_suggested_post:Bool is_paid_gram_suggested_post:Bool contains_unread_mention:Bool contains_unread_poll_votes:Bool date:int32 edit_date:int32 forward_info:messageForwardInfo import_info:messageImportInfo interaction_info:messageInteractionInfo unread_reactions:vector<unreadReaction> fact_check:factCheck suggested_post_info:suggestedPostInfo reply_to:MessageReplyTo topic_id:MessageTopic self_destruct_type:MessageSelfDestructType self_destruct_in:double auto_delete_in:double via_bot_user_id:int53 guest_bot_caller_id:MessageSender sender_business_bot_user_id:int53 sender_boost_count:int32 sender_tag:string paid_message_star_count:int53 author_signature:string media_album_id:int64 effect_id:int64 restriction_info:restrictionInfo summary_language_code:string content:MessageContent ephemeral_content:ephemeralMessageContent reply_markup:ReplyMarkup ephemeral_message_id:int32 chat_instance:int64 = Message;


//@description Contains a list of messages @total_count Approximate total number of messages found @messages List of messages; messages may be null
messages total_count:int32 messages:vector<message> = Messages;

//@description Contains a list of messages found by a search
//@total_count Approximate total number of messages found; -1 if unknown
//@messages List of messages
//@next_offset The offset for the next request. If empty, then there are no more results
foundMessages total_count:int32 messages:vector<message> next_offset:string = FoundMessages;

//@description Contains a list of messages found by a search in a given chat
//@total_count Approximate total number of messages found; -1 if unknown
//@messages List of messages
//@next_from_message_id The offset for the next request. If 0, there are no more results
foundChatMessages total_count:int32 messages:vector<message> next_from_message_id:int53 = FoundChatMessages;

//@description Contains a list of messages found by a public post search
//@messages List of found public posts
//@next_offset The offset for the next request. If empty, then there are no more results
//@search_limits Updated public post search limits after the query; repeated requests with the same query will be free; may be null if they didn't change
//@are_limits_exceeded True, if the query has failed because search limits are exceeded. In this case, search_limits.daily_free_query_count will be equal to 0
foundPublicPosts messages:vector<message> next_offset:string search_limits:publicPostSearchLimits are_limits_exceeded:Bool = FoundPublicPosts;

//@description Contains information about a message in a specific position
//@position 0-based message position in the full list of suitable messages
//@message_id Message identifier
//@date Point in time (Unix timestamp) when the message was sent
messagePosition position:int32 message_id:int53 date:int32 = MessagePosition;

//@description Contains a list of message positions @total_count Total number of messages found @positions List of message positions
messagePositions total_count:int32 positions:vector<messagePosition> = MessagePositions;

//@description Contains information about found messages sent on a specific day @total_count Total number of found messages sent on the day @message First message sent on the day
messageCalendarDay total_count:int32 message:message = MessageCalendarDay;

//@description Contains information about found messages, split by days according to the option "utc_time_offset"
//@total_count Total number of found messages
//@days Information about messages sent
messageCalendar total_count:int32 days:vector<messageCalendarDay> = MessageCalendar;

//@description Contains approximate numbers of messages in a chat
//@counts Approximate number of messages for each of the requested filters in the same order; -1 for the numbers of messages, which are unknown locally, if only local data was requested
chatMessageCounts counts:vector<int32> = ChatMessageCounts;

//@description Describes a position in the newsfeed
//@date Point in time (Unix timestamp) when the message was sent
//@chat_id Identifier of the channel chat that sent the message
//@message_id Identifier of the message
newsfeedPosition date:int32 chat_id:int53 message_id:int53 = NewsfeedPosition;


//@class NewsfeedItem @description Describes an item in the list of recommended messages from the newsfeed

//@description A message
//@message The message
//@recommendation_rank 1-based rank of the message in the list of recommended messages
newsfeedItemMessage message:message recommendation_rank:int32 = NewsfeedItem;

//@description An album of messages
//@messages The messages in the album in the order of increasing message identifiers
//@first_recommendation_rank 1-based rank of the first message of the album in the list of recommended messages; the other messages of the album have consecutive ranks
newsfeedItemMessageAlbum messages:vector<message> first_recommendation_rank:int32 = NewsfeedItem;

//@description A block for choosing interest categories of the user. Use getNewsfeedInterestCategories to get the list of available interest categories
newsfeedItemInterestCategories = NewsfeedItem;


//@description Contains a list of recommended messages from the newsfeed
//@recommendation_id Unique identifier of the list of recommendations
//@items The list of recommended items
newsfeedRecommendations recommendation_id:int64 items:vector<NewsfeedItem> = NewsfeedRecommendations;

//@description Describes a message recommendation from the newsfeed
//@recommendation_id Identifier of the list of recommendations
//@rank Rank of the recommended message in the list of recommendations
newsfeedRecommendation recommendation_id:int64 rank:int32 = NewsfeedRecommendation;

//@description Describes an interest category used to recommend messages for the newsfeed
//@id Unique identifier of the category
//@title Title of the category
//@emoji Emoji corresponding to the category; may be empty
//@custom_emoji_id Identifier of the custom emoji corresponding to the category; 0 if none
newsfeedInterestCategory id:int32 title:string emoji:string custom_emoji_id:int64 = NewsfeedInterestCategory;

//@description Contains a list of interest categories
//@categories List of available interest categories
//@selected_category_ids Identifiers of the interest categories chosen by the current user
newsfeedInterestCategories categories:vector<newsfeedInterestCategory> selected_category_ids:vector<int32> = NewsfeedInterestCategories;


//@class NewsfeedAction @description Describes an action with a message or a chat from the newsfeed that can't be observed by the server

//@description The message was shared outside of the app
newsfeedActionShareMessage = NewsfeedAction;

//@description A link to the message was copied
newsfeedActionCopyMessageLink = NewsfeedAction;

//@description A link from the message was opened
//@is_in_app Pass true if the link was opened in the in-app browser; pass false if the link was opened in an external browser
newsfeedActionOpenLink is_in_app:Bool = NewsfeedAction;

//@description A media file from the message was opened
//@file_type Type of the opened file; must be one of fileTypeAnimation, fileTypeAudio, fileTypeDocument, fileTypePhoto, fileTypeVideo, fileTypeVideoNote, or fileTypeVoiceNote
newsfeedActionOpenMedia file_type:FileType = NewsfeedAction;

//@description The chat was hidden in the newsfeed
newsfeedActionHideChat = NewsfeedAction;

//@description The chat was opened from the newsfeed
newsfeedActionOpenChat = NewsfeedAction;

//@description The message was opened in the chat
newsfeedActionOpenMessage = NewsfeedAction;

//@description An Instant View of a link from the message was opened
newsfeedActionOpenInstantView = NewsfeedAction;


//@description Describes a message from a business account as received by a bot
//@message The message
//@reply_to_message Message that is replied to by the message in the same chat; may be null if none
businessMessage message:message reply_to_message:message = BusinessMessage;

//@description Contains a list of messages from a business account as received by a bot @messages List of business messages
businessMessages messages:vector<businessMessage> = BusinessMessages;


//@class MessageSource @description Describes source of a message

//@description The message is from a chat history
messageSourceChatHistory = MessageSource;

//@description The message is from the history of a message thread
messageSourceMessageThreadHistory = MessageSource;

//@description The message is from the history of a forum topic
messageSourceForumTopicHistory = MessageSource;

//@description The message is from the history of a topic in a channel direct messages chat administered by the current user
messageSourceDirectMessagesChatTopicHistory = MessageSource;

//@description The message is from a chat, message thread or forum topic history preview
messageSourceHistoryPreview = MessageSource;

//@description The message is from a chat list or a forum topic list
messageSourceChatList = MessageSource;

//@description The message is from search results, including file downloads, local file list, outgoing document messages, calendar
messageSourceSearch = MessageSource;

//@description The message is from a chat event log
messageSourceChatEventLog = MessageSource;

//@description The message is from a notification
messageSourceNotification = MessageSource;

//@description The message was screenshotted; the source must be used only if the message content was visible during the screenshot
messageSourceScreenshot = MessageSource;

//@description The message is from the newsfeed, including recommended messages
messageSourceNewsfeed = MessageSource;

//@description The message is from a story; for example, the message was reposted to a story
messageSourceStory = MessageSource;

//@description The message is from some other source
messageSourceOther = MessageSource;


//@description Information about the sponsor of an advertisement
//@url URL of the sponsor to be opened when the advertisement is clicked
//@photo Photo of the sponsor; may be null if it must not be shown
//@info Additional optional information about the sponsor to be shown along with the advertisement
advertisementSponsor url:string photo:photo info:string = AdvertisementSponsor;

//@description Describes a sponsored message
//@message_id Message identifier; unique for the chat to which the sponsored message belongs among both ordinary and sponsored messages,
//-or unique among all sponsored messages from the newsfeed
//@is_recommended True, if the message needs to be labeled as "recommended" instead of "sponsored"
//@can_be_reported True, if the message can be reported to Telegram moderators through reportChatSponsoredMessage or reportNewsfeedSponsoredMessage
//@content Content of the message. Currently, can only be of the types messageText, messageAnimation, messagePhoto, or messageVideo. Video messages can be viewed fullscreen.
//-The content must be fully downloaded before the message is shown
//@sponsor Information about the sponsor of the message
//@title Title of the sponsored message
//@button_text Text for the message action button
//@accent_color_id Identifier of the accent color for title, button text and message background
//@background_custom_emoji_id Identifier of a custom emoji to be shown on the message background; 0 if none
//@additional_info If non-empty, additional information about the sponsored message to be shown along with the message
sponsoredMessage message_id:int53 is_recommended:Bool can_be_reported:Bool content:MessageContent sponsor:advertisementSponsor title:string button_text:string accent_color_id:int32 background_custom_emoji_id:int64 additional_info:string = SponsoredMessage;

//@description Contains a list of sponsored messages
//@messages List of sponsored messages
//@messages_between The minimum number of messages between shown sponsored messages, or 0 if only one sponsored message must be shown after all ordinary messages
sponsoredMessages messages:vector<sponsoredMessage> messages_between:int32 = SponsoredMessages;

//@description Contains a list of sponsored messages to be shown in the newsfeed
//@messages List of sponsored messages
//@messages_before_first The minimum number of messages from the newsfeed to be shown before the first sponsored message
//@messages_between The minimum number of messages from the newsfeed to be shown between sponsored messages. Sponsored messages must be shown at least two screens apart
newsfeedSponsoredMessages messages:vector<sponsoredMessage> messages_before_first:int32 messages_between:int32 = NewsfeedSponsoredMessages;

//@description Describes a sponsored chat
//@unique_id Unique identifier of this result
//@chat_id Chat identifier
//@sponsor_info Additional optional information about the sponsor to be shown along with the chat
//@additional_info If non-empty, additional information about the sponsored chat to be shown along with the chat
sponsoredChat unique_id:int53 chat_id:int53 sponsor_info:string additional_info:string = SponsoredChat;

//@description Contains a list of sponsored chats @chats List of sponsored chats
sponsoredChats chats:vector<sponsoredChat> = SponsoredChats;

//@description Describes an advertisement to be shown while a video from a message is watched
//@unique_id Unique identifier of this result
//@text Text of the advertisement
//@min_display_duration The minimum amount of time the advertisement must be displayed before it can be hidden by the user, in seconds
//@max_display_duration The maximum amount of time the advertisement must be displayed before it must be automatically hidden, in seconds
//@can_be_reported True, if the advertisement can be reported to Telegram moderators through reportVideoMessageAdvertisement
//@sponsor Information about the sponsor of the advertisement
//@title Title of the sponsored message
//@additional_info If non-empty, additional information about the sponsored message to be shown along with the message
videoMessageAdvertisement unique_id:int53 text:string min_display_duration:int32 max_display_duration:int32 can_be_reported:Bool sponsor:advertisementSponsor title:string additional_info:string = VideoMessageAdvertisement;

//@description Contains a list of advertisements to be shown while a video from a message is watched
//@advertisements List of advertisements
//@start_delay Delay before the first advertisement is shown, in seconds
//@between_delay Delay between consecutive advertisements, in seconds
videoMessageAdvertisements advertisements:vector<videoMessageAdvertisement> start_delay:int32 between_delay:int32 = VideoMessageAdvertisements;


//@description Describes an option to report an entity to Telegram @id Unique identifier of the option @text Text of the option
reportOption id:bytes text:string = ReportOption;


//@class ReportSponsoredResult @description Describes result of sponsored message or chat report

//@description The message was reported successfully
reportSponsoredResultOk = ReportSponsoredResult;

//@description The sponsored message is too old or not found
reportSponsoredResultFailed = ReportSponsoredResult;

//@description The user must choose an option to report the message and repeat the request with the chosen option @title Title for the option choice @options List of available options
reportSponsoredResultOptionRequired title:string options:vector<reportOption> = ReportSponsoredResult;

//@description Sponsored messages were hidden for the user in all chats
reportSponsoredResultAdsHidden = ReportSponsoredResult;

//@description The user asked to hide sponsored messages, but Telegram Premium is required for this
reportSponsoredResultPremiumRequired = ReportSponsoredResult;


//@description Describes a file added to the file download list
//@file_id File identifier
//@message The message with the file
//@add_date Point in time (Unix timestamp) when the file was added to the download list
//@complete_date Point in time (Unix timestamp) when the file downloading was completed; 0 if the file downloading isn't completed
//@is_paused True, if downloading of the file is paused
fileDownload file_id:int32 message:message add_date:int32 complete_date:int32 is_paused:Bool = FileDownload;

//@description Contains the number of files being downloaded and recently downloaded files found
//@active_count Number of active file downloads found, including paused
//@paused_count Number of paused file downloads found
//@completed_count Number of completed file downloads found
downloadedFileCounts active_count:int32 paused_count:int32 completed_count:int32 = DownloadedFileCounts;

//@description Contains a list of downloaded files found by a search
//@total_counts Total number of suitable files, ignoring offset
//@files The list of files
//@next_offset The offset for the next request. If empty, then there are no more results
foundFileDownloads total_counts:downloadedFileCounts files:vector<fileDownload> next_offset:string = FoundFileDownloads;


//@class DraftMessageContent @description Content of the message draft

//@description A text message draft
//@text Formatted text to be saved as a draft; 0-getOption("message_text_length_max") characters
//@link_preview_options Options to be used for generation of a link preview; may be null if none; pass null to use default link preview options
draftMessageContentText text:formattedText link_preview_options:linkPreviewOptions = DraftMessageContent;

//@description A rich message draft; not supported in setChatDraftMessage @message The rich message
draftMessageContentRichMessage message:richMessage = DraftMessageContent;

//@description A rich message draft; only for setChatDraftMessage @message The rich message
draftMessageContentInputRichMessage message:inputRichMessage = DraftMessageContent;

//@description A video note message draft
//@file_path Path to the file with the video note
//@duration Duration of the video, in seconds; 0-60
//@length Video width and height; must be positive and not greater than 640
//@self_destruct_type Video note self-destruct type; may be null if none; pass null if none; private chats only
draftMessageContentVideoNote file_path:string duration:int32 length:int32 self_destruct_type:MessageSelfDestructType = DraftMessageContent;

//@description A voice note message draft
//@file_path Path to the file with the voice note
//@duration Duration of the voice note, in seconds
//@waveform Waveform representation of the voice note in 5-bit format
//@self_destruct_type Voice note self-destruct type; may be null if none; pass null if none; private chats only
draftMessageContentVoiceNote file_path:string duration:int32 waveform:bytes self_destruct_type:MessageSelfDestructType = DraftMessageContent;


//@description Contains information about a message draft
//@reply_to Information about the message to be replied to; inputMessageReplyToStory is unsupported; may be null if none
//@date Point in time (Unix timestamp) when the draft was created
//@content Content of the message draft
//@effect_id Identifier of the effect to apply to the message when it is sent; 0 if none
//@suggested_post_info Information about the suggested post; may be null if none
draftMessage reply_to:InputMessageReplyTo date:int32 content:DraftMessageContent effect_id:int64 suggested_post_info:inputSuggestedPostInfo = DraftMessage;


//@class ChatType @description Describes the type of chat

//@description An ordinary chat with a user @user_id User identifier
chatTypePrivate user_id:int53 = ChatType;

//@description A basic group (a chat with 0-200 other users) @basic_group_id Basic group identifier
chatTypeBasicGroup basic_group_id:int53 = ChatType;

//@description A supergroup or channel (with unlimited members) @supergroup_id Supergroup or channel identifier @is_channel True, if the supergroup is a channel
chatTypeSupergroup supergroup_id:int53 is_channel:Bool = ChatType;

//@description A secret chat with a user @secret_chat_id Secret chat identifier @user_id User identifier of the other user in the secret chat
chatTypeSecret secret_chat_id:int32 user_id:int53 = ChatType;


//@description Represents an icon for a chat folder
//@name The chosen icon name for short folder representation; one of "All", "Unread", "Unmuted", "Bots", "Channels", "Groups", "Private", "Custom", "Setup", "Cat", "Crown",
//-"Favorite", "Flower", "Game", "Home", "Love", "Mask", "Party", "Sport", "Study", "Trade", "Travel", "Work", "Airplane", "Book", "Light", "Like", "Money", "Note", "Palette"
chatFolderIcon name:string = ChatFolderIcon;

//@description Describes name of a chat folder
//@text The text of the chat folder name; 1-12 characters without line feeds. May contain only CustomEmoji entities
//@animate_custom_emoji True, if custom emoji in the name must be animated
chatFolderName text:formattedText animate_custom_emoji:Bool = ChatFolderName;

//@description Represents a folder for user chats
//@name The name of the folder
//@icon The chosen icon for the chat folder; may be null. If null, use getChatFolderDefaultIconName to get the default icon name for the folder
//@color_id The identifier of the chosen color for the chat folder icon; from -1 to 6. If -1, then the color is disabled.
//-Can't be changed if folder tags are disabled or the current user doesn't have a Telegram Premium subscription
//@is_shareable True, if at least one link has been created for the folder
//@pinned_chat_ids The chat identifiers of pinned chats in the folder. There can be up to getOption("chat_folder_chosen_chat_count_max") pinned
//-and always included non-secret chats and the same number of secret chats, but the limit can be increased with Telegram Premium
//@included_chat_ids The chat identifiers of always included chats in the folder. There can be up to getOption("chat_folder_chosen_chat_count_max") pinned
//-and always included non-secret chats and the same number of secret chats, but the limit can be increased with Telegram Premium
//@excluded_chat_ids The chat identifiers of always excluded chats in the folder. There can be up to getOption("chat_folder_chosen_chat_count_max") always excluded non-secret chats
//-and the same number of secret chats, but the limit can be increased with Telegram Premium
//@exclude_muted True, if muted chats need to be excluded
//@exclude_read True, if read chats need to be excluded
//@exclude_archived True, if archived chats need to be excluded
//@include_contacts True, if contacts need to be included
//@include_non_contacts True, if non-contact users need to be included
//@include_bots True, if bots need to be included
//@include_groups True, if basic groups and supergroups need to be included
//@include_channels True, if channels need to be included
chatFolder name:chatFolderName icon:chatFolderIcon color_id:int32 is_shareable:Bool pinned_chat_ids:vector<int53> included_chat_ids:vector<int53> excluded_chat_ids:vector<int53> exclude_muted:Bool exclude_read:Bool exclude_archived:Bool include_contacts:Bool include_non_contacts:Bool include_bots:Bool include_groups:Bool include_channels:Bool = ChatFolder;

//@description Contains basic information about a chat folder
//@id Unique chat folder identifier
//@name The name of the folder
//@icon The chosen or default icon for the chat folder
//@color_id The identifier of the chosen color for the chat folder icon; from -1 to 6. If -1, then the color is disabled
//@is_shareable True, if at least one link has been created for the folder
//@has_my_invite_links True, if the chat folder has invite links created by the current user
chatFolderInfo id:int32 name:chatFolderName icon:chatFolderIcon color_id:int32 is_shareable:Bool has_my_invite_links:Bool = ChatFolderInfo;

//@description Contains a chat folder invite link
//@invite_link The chat folder invite link
//@name Name of the link
//@chat_ids Identifiers of chats included in the link
chatFolderInviteLink invite_link:string name:string chat_ids:vector<int53> = ChatFolderInviteLink;

//@description Represents a list of chat folder invite links @invite_links List of the invite links
chatFolderInviteLinks invite_links:vector<chatFolderInviteLink> = ChatFolderInviteLinks;

//@description Contains information about an invite link to a chat folder
//@chat_folder_info Basic information about the chat folder; the chat folder identifier will be 0 if the user doesn't have the chat folder yet
//@missing_chat_ids Identifiers of the chats from the link that aren't added to the folder yet
//@added_chat_ids Identifiers of the chats from the link that are added to the folder already
chatFolderInviteLinkInfo chat_folder_info:chatFolderInfo missing_chat_ids:vector<int53> added_chat_ids:vector<int53> = ChatFolderInviteLinkInfo;

//@description Describes a recommended chat folder @folder The chat folder @param_description Chat folder description
recommendedChatFolder folder:chatFolder description:string = RecommendedChatFolder;

//@description Contains a list of recommended chat folders @chat_folders List of recommended chat folders
recommendedChatFolders chat_folders:vector<recommendedChatFolder> = RecommendedChatFolders;

//@description Contains settings for automatic moving of chats to and from the Archive chat list
//@archive_and_mute_new_chats_from_unknown_users True, if new chats from non-contacts will be automatically archived and muted.
//-Can be set to true only if the option "can_archive_and_mute_new_chats_from_unknown_users" is true
//@keep_unmuted_chats_archived True, if unmuted chats will be kept in the Archive chat list when they get a new message
//@keep_chats_from_folders_archived True, if unmuted chats that are always included or pinned in a folder will be kept in the Archive chat list when they get a new message.
//-Ignored if keep_unmuted_chats_archived == true
archiveChatListSettings archive_and_mute_new_chats_from_unknown_users:Bool keep_unmuted_chats_archived:Bool keep_chats_from_folders_archived:Bool = ArchiveChatListSettings;


//@class ChatList @description Describes a list of chats

//@description A main list of chats
chatListMain = ChatList;

//@description A list of chats usually located at the top of the main chat list. Unmuted chats are automatically moved from the Archive to the Main chat list when a new message arrives
chatListArchive = ChatList;

//@description A list of chats added to a chat folder @chat_folder_id Chat folder identifier
chatListFolder chat_folder_id:int32 = ChatList;

//@description Contains a list of chat lists @chat_lists List of chat lists
chatLists chat_lists:vector<ChatList> = ChatLists;


//@class ChatSource @description Describes a reason why an external chat is shown in a chat list

//@description The chat is sponsored by the user's MTProxy server
chatSourceMtprotoProxy = ChatSource;

//@description The chat contains a public service announcement @type The type of the announcement @text The text of the announcement
chatSourcePublicServiceAnnouncement type:string text:string = ChatSource;


//@description Describes a position of a chat in a chat list
//@list The chat list
//@order A parameter used to determine the order of the chat in the chat list. Chats must be sorted by the pair (order, chat.id) in descending order
//@is_pinned True, if the chat is pinned in the chat list
//@source Source of the chat in the chat list; may be null
chatPosition list:ChatList order:int64 is_pinned:Bool source:ChatSource = ChatPosition;


//@class ChatAvailableReactions @description Describes reactions available in the chat

//@description All reactions are available in the chat, excluding the paid reaction and custom reactions in channel chats
//@max_reaction_count The maximum allowed number of reactions per message; 1-11
chatAvailableReactionsAll max_reaction_count:int32 = ChatAvailableReactions;

//@description Only specific reactions are available in the chat @reactions The list of reactions @max_reaction_count The maximum allowed number of reactions per message; 1-11
chatAvailableReactionsSome reactions:vector<ReactionType> max_reaction_count:int32 = ChatAvailableReactions;


//@description Represents a tag used in Saved Messages or a Saved Messages topic
//@tag The tag
//@label Label of the tag; 0-12 characters. Always empty if the tag is returned for a Saved Messages topic
//@count Number of times the tag was used; may be 0 if the tag has a non-empty label
savedMessagesTag tag:ReactionType label:string count:int32 = SavedMessagesTag;

//@description Contains a list of tags used in Saved Messages @tags List of tags
savedMessagesTags tags:vector<savedMessagesTag> = SavedMessagesTags;


//@description Contains information about a business bot that manages the chat
//@bot_user_id User identifier of the bot
//@manage_url URL to be opened to manage the bot
//@is_bot_paused True, if the bot is paused. Use toggleBusinessConnectedBotChatIsPaused to change the value of the field
//@can_bot_reply True, if the bot can reply
businessBotManageBar bot_user_id:int53 manage_url:string is_bot_paused:Bool can_bot_reply:Bool = BusinessBotManageBar;


//@description Describes a video chat, i.e., a group call bound to a chat
//@group_call_id Group call identifier of an active video chat; 0 if none. Full information about the video chat can be received through the method getGroupCall
//@has_participants True, if the video chat has participants
//@default_participant_id Default group call participant identifier to join the video chat; may be null
videoChat group_call_id:int32 has_participants:Bool default_participant_id:MessageSender = VideoChat;


//@description A chat; can be a private chat, basic group, supergroup, or secret chat
//@id Chat unique identifier
//@type Type of the chat
//@title Chat title
//@photo Chat photo; may be null
//@accent_color_id Identifier of the accent color for message sender name, and backgrounds of chat photo, reply header, and link preview
//@background_custom_emoji_id Identifier of a custom emoji to be shown on the reply header and link preview background for messages sent by the chat; 0 if none
//@upgraded_gift_colors Color scheme based on an upgraded gift to be used for the chat instead of accent_color_id and background_custom_emoji_id; may be null if none
//@profile_accent_color_id Identifier of the profile accent color for the chat's profile; -1 if none
//@profile_background_custom_emoji_id Identifier of a custom emoji to be shown on the background of the chat's profile; 0 if none
//@permissions Actions that non-administrator chat members are allowed to take in the chat
//@last_message Last message in the chat; may be null if none or unknown
//@positions Positions of the chat in chat lists
//@chat_lists Chat lists to which the chat belongs.
//-A chat can have a non-zero position in a chat list even if it doesn't belong to the chat list and have no position in a chat list even if it belongs to the chat list
//@message_sender_id Identifier of a user or chat that is selected to send messages in the chat; may be null if the user can't change the message sender
//@block_list Block list to which the chat is added; may be null if none
//@has_protected_content True, if chat content can't be saved locally, forwarded, or copied
//@is_translatable True, if translation of all messages in the chat must be suggested to the user
//@is_marked_as_unread True, if the chat is marked as unread
//@is_marked_as_spam True, if the chat was automatically marked as spam. The mark can be removed using markChatAsNotSpam
//@view_as_topics True, if the chat is a forum supergroup that must be shown in the "View as topics" mode, or the Saved Messages chat that must be shown in the "View as chats" mode
//@has_scheduled_messages True, if the chat has scheduled messages
//@has_welcome_messages True, if the chat has welcome messages; for chat administrators with can_change_info administrator right only
//@can_be_deleted_only_for_self True, if the chat messages can be deleted only for the current user while other users will continue to see the messages
//@can_be_deleted_for_all_users True, if the chat messages can be deleted for all users
//@can_be_reported True, if the chat can be reported to Telegram moderators through reportChat or reportChatPhoto
//@default_disable_notification Default value of the disable_notification parameter, used when a message is sent to the chat
//@unread_count Number of unread messages in the chat
//@last_read_inbox_message_id Identifier of the last read incoming message
//@last_read_outbox_message_id Identifier of the last read outgoing message
//@unread_mention_count Number of unread messages with a mention/reply in the chat
//@unread_reaction_count Number of messages with unread reactions in the chat
//@unread_poll_vote_count Number of messages with unread poll votes in the chat
//@notification_settings Notification settings for the chat
//@available_reactions Types of reaction available in the chat
//@message_auto_delete_time Current message auto-delete or self-destruct timer setting for the chat, in seconds; 0 if disabled.
//-The self-destruct timer in secret chats starts after the message or its content is viewed. The auto-delete timer in other chats starts from the send date
//@emoji_status Emoji status to be shown along with the chat title; may be null
//@background Background set for the chat; may be null if none
//@theme Theme set for the chat; may be null if none
//@action_bar Information about actions that must be possible to do through the chat action bar; may be null if none
//@business_bot_manage_bar Information about the bar for managing a business bot in the chat; may be null if none
//@video_chat Information about the video chat of the chat
//@pending_join_requests Information about pending join requests; may be null if none
//@reply_markup_message_id Identifier of the message from which the reply markup needs to be used; 0 if there is no reply markup in the chat
//@draft_message A draft of a message in the chat; may be null if none
//@text_composition_parameters Default parameters for text composition with AI in the chat; may be null if none
//@client_data Application-specific data associated with the chat, for example, the chat scroll position or local chat notification settings. Persistent if the message database is used
chat id:int53 type:ChatType title:string photo:chatPhotoInfo accent_color_id:int32 background_custom_emoji_id:int64 upgraded_gift_colors:upgradedGiftColors profile_accent_color_id:int32 profile_background_custom_emoji_id:int64 permissions:chatPermissions last_message:message positions:vector<chatPosition> chat_lists:vector<ChatList> message_sender_id:MessageSender block_list:BlockList has_protected_content:Bool is_translatable:Bool is_marked_as_unread:Bool is_marked_as_spam:Bool view_as_topics:Bool has_scheduled_messages:Bool has_welcome_messages:Bool can_be_deleted_only_for_self:Bool can_be_deleted_for_all_users:Bool can_be_reported:Bool default_disable_notification:Bool unread_count:int32 last_read_inbox_message_id:int53 last_read_outbox_message_id:int53 unread_mention_count:int32 unread_reaction_count:int32 unread_poll_vote_count:int32 notification_settings:chatNotificationSettings available_reactions:ChatAvailableReactions message_auto_delete_time:int32 emoji_status:emojiStatus background:chatBackground theme:ChatTheme action_bar:ChatActionBar business_bot_manage_bar:businessBotManageBar video_chat:videoChat pending_join_requests:chatJoinRequestsInfo reply_markup_message_id:int53 draft_message:draftMessage text_composition_parameters:textCompositionParameters client_data:string = Chat;

//@description Represents a list of chats @total_count Approximate total number of chats found @chat_ids List of chat identifiers
chats total_count:int32 chat_ids:vector<int53> = Chats;


//@description Contains information about a user who has failed to be added to a chat
//@user_id User identifier
//@premium_would_allow_invite True, if a subscription to Telegram Premium would have allowed adding the user to the chat
//@premium_required_to_send_messages True, if a subscription to Telegram Premium is required to send the user a chat invite link
failedToAddMember user_id:int53 premium_would_allow_invite:Bool premium_required_to_send_messages:Bool = FailedToAddMember;

//@description Represents a list of users who have failed to be added to a chat @failed_to_add_members Information about users who weren't added to the chat
failedToAddMembers failed_to_add_members:vector<failedToAddMember> = FailedToAddMembers;


//@description Contains information about a newly created basic group chat @chat_id Chat identifier @failed_to_add_members Information about members who failed to be added
createdBasicGroupChat chat_id:int53 failed_to_add_members:failedToAddMembers = CreatedBasicGroupChat;


//@class PublicChatType @description Describes type of public chat

//@description The chat is public because it has an active username
publicChatTypeHasUsername = PublicChatType;

//@description The chat is public because it is a location-based supergroup
publicChatTypeIsLocationBased = PublicChatType;


//@description Contains basic information about another user who started a chat with the current user
//@registration_month Month when the user was registered in Telegram; 0-12; may be 0 if unknown
//@registration_year Year when the user was registered in Telegram; 0-9999; may be 0 if unknown
//@phone_number_country_code A two-letter ISO 3166-1 alpha-2 country code based on the phone number of the user; may be empty if unknown
//@last_name_change_date Point in time (Unix timestamp) when the user last changed their name; 0 if unknown
//@last_photo_change_date Point in time (Unix timestamp) when the user last changed their photo; 0 if unknown
accountInfo registration_month:int32 registration_year:int32 phone_number_country_code:string last_name_change_date:int32 last_photo_change_date:int32 = AccountInfo;


//@class ChatActionBar @description Describes actions that must be possible to do through a chat action bar

//@description The chat can be reported as spam using the method reportChat with an empty option_id and message_ids.
//-If the chat is a private chat with a user with an emoji status, then a notice about emoji status usage must be shown
//@can_unarchive If true, the chat was automatically archived
//-and can be moved back to the main chat list using addChatToList simultaneously with setting chat notification settings to default using setChatNotificationSettings
chatActionBarReportSpam can_unarchive:Bool = ChatActionBar;

//@description The chat is a recently created group chat to which new members can be invited
chatActionBarInviteMembers = ChatActionBar;

//@description The chat is a private or secret chat, which can be reported using the method reportChat, or the other user can be blocked using the method setMessageSenderBlockList,
//-or the other user can be added to the contact list using the method addContact. If the chat is a private chat with a user with an emoji status, then a notice about emoji status usage must be shown
//@can_unarchive If true, the chat was automatically archived
//-and can be moved back to the main chat list using addChatToList simultaneously with setting chat notification settings to default using setChatNotificationSettings
//@account_info Basic information about the other user in the chat; may be null if unknown
chatActionBarReportAddBlock can_unarchive:Bool account_info:accountInfo = ChatActionBar;

//@description The chat is a private or secret chat and the other user can be added to the contact list using the method addContact
chatActionBarAddContact = ChatActionBar;

//@description The chat is a private or secret chat with a mutual contact and the user's phone number can be shared with the other user using the method sharePhoneNumber
chatActionBarSharePhoneNumber = ChatActionBar;

//@description The chat is a private chat with an administrator of a chat to which the user sent a join request
//@title Title of the chat to which the join request was sent
//@is_channel True, if the join request was sent to a channel chat
//@request_date Point in time (Unix timestamp) when the join request was sent
chatActionBarJoinRequest title:string is_channel:Bool request_date:int32 = ChatActionBar;

//@description The chat is a private chat with a bot to which the current user was invited by another user. The chat can be reported as spam using the method reportChat
//-with an empty option_id and message_ids; the user who sent the invitation will be reported. The bot can be blocked using the method setMessageSenderBlockList
//@can_unarchive If true, the chat was automatically archived
//-and can be moved back to the main chat list using addChatToList simultaneously with setting chat notification settings to default using setChatNotificationSettings
//@inviter_user_id Identifier of the user who invited the current user to the bot
//@owner_user_id Identifier of the current owner of the bot; 0 if unknown
chatActionBarBotInvite can_unarchive:Bool inviter_user_id:int53 owner_user_id:int53 = ChatActionBar;


//@class ButtonStyle @description Describes style of a button

//@description The button has the default style
buttonStyleDefault = ButtonStyle;

//@description The button has a dark blue color
buttonStylePrimary = ButtonStyle;

//@description The button has a red color
buttonStyleDanger = ButtonStyle;

//@description The button has a green color
buttonStyleSuccess = ButtonStyle;

//@description The button must be shown as a link. The style is allowed only for callback buttons in inlineButton
buttonStyleLink = ButtonStyle;


//@class KeyboardButtonType @description Describes a keyboard button type

//@description A simple button, with text that must be sent when the button is pressed
keyboardButtonTypeText = KeyboardButtonType;

//@description A button that sends the user's phone number when pressed; available only in private chats
keyboardButtonTypeRequestPhoneNumber = KeyboardButtonType;

//@description A button that sends the user's location when pressed; available only in private chats
keyboardButtonTypeRequestLocation = KeyboardButtonType;

//@description A button that allows the user to create and send a poll when pressed; available only in private chats
//@force_regular If true, only regular polls must be allowed to be created
//@force_quiz If true, only polls in quiz mode must be allowed to be created
keyboardButtonTypeRequestPoll force_regular:Bool force_quiz:Bool = KeyboardButtonType;

//@description A button that requests users to be shared by the current user; available only in private chats. Use the method shareUsersWithBot to complete the request
//@id Unique button identifier
//@restrict_user_is_bot True, if the shared users must or must not be bots
//@user_is_bot True, if the shared users must be bots; otherwise, the shared users must not be bots. Ignored if restrict_user_is_bot is false
//@restrict_user_is_premium True, if the shared users must or must not be Telegram Premium users
//@user_is_premium True, if the shared users must be Telegram Premium users; otherwise, the shared users must not be Telegram Premium users. Ignored if restrict_user_is_premium is false
//@max_quantity The maximum number of users to share
//@request_name Pass true to request the names of the users; bots only
//@request_username Pass true to request the usernames of the users; bots only
//@request_photo Pass true to request the photos of the users; bots only
keyboardButtonTypeRequestUsers id:int32 restrict_user_is_bot:Bool user_is_bot:Bool restrict_user_is_premium:Bool user_is_premium:Bool max_quantity:int32 request_name:Bool request_username:Bool request_photo:Bool = KeyboardButtonType;

//@description A button that requests a chat to be shared by the current user; available only in private chats. Use the method shareChatWithBot to complete the request
//@id Unique button identifier
//@chat_is_channel True, if the chat must be a channel; otherwise, a basic group or a supergroup chat is shared
//@restrict_chat_is_forum True, if the chat must or must not be a forum supergroup
//@chat_is_forum True, if the chat must be a forum supergroup; otherwise, the chat must not be a forum supergroup. Ignored if restrict_chat_is_forum is false
//@restrict_chat_has_username True, if the chat must or must not have a username
//@chat_has_username True, if the chat must have a username; otherwise, the chat must not have a username. Ignored if restrict_chat_has_username is false
//@chat_is_created True, if the chat must be created by the current user
//@user_administrator_rights Expected user administrator rights in the chat; may be null if they aren't restricted
//@bot_administrator_rights Expected bot administrator rights in the chat; may be null if they aren't restricted
//@bot_is_member True, if the bot must be a member of the chat; for basic group and supergroup chats only
//@request_title Pass true to request the title of the chat; bots only
//@request_username Pass true to request the username of the chat; bots only
//@request_photo Pass true to request the photo of the chat; bots only
keyboardButtonTypeRequestChat id:int32 chat_is_channel:Bool restrict_chat_is_forum:Bool chat_is_forum:Bool restrict_chat_has_username:Bool chat_has_username:Bool chat_is_created:Bool user_administrator_rights:chatAdministratorRights bot_administrator_rights:chatAdministratorRights bot_is_member:Bool request_title:Bool request_username:Bool request_photo:Bool = KeyboardButtonType;

//@description A button that requests creation of a managed bot by the current user; available only in private chats. Use the method createBot to complete the request
//@id Unique button identifier
//@suggested_name Suggested name for the bot; may be empty if not specified
//@suggested_username Suggested username for the bot; may be empty if not specified
keyboardButtonTypeRequestManagedBot id:int32 suggested_name:string suggested_username:string = KeyboardButtonType;

//@description A button that opens a Web App by calling getWebAppUrl @url An HTTP URL to pass to getWebAppUrl
keyboardButtonTypeWebApp url:string = KeyboardButtonType;


//@description Represents a single button in a bot keyboard
//@text Text of the button
//@icon_custom_emoji_id Identifier of the custom emoji that must be shown on the button; 0 if none
//@style Style of the button
//@type Type of the button
keyboardButton text:string icon_custom_emoji_id:int64 style:ButtonStyle type:KeyboardButtonType = KeyboardButton;


//@class InlineKeyboardButtonType @description Describes the type of inline keyboard button

//@description A button that opens a specified URL
//@url HTTP or tg:// URL to open. If the link is of the type internalLinkTypeWebApp, then the button must be marked as a Web App button
inlineKeyboardButtonTypeUrl url:string = InlineKeyboardButtonType;

//@description A button that opens a specified URL and automatically authorizes the current user by calling getLoginUrlInfo; not supported in ephemeral messages
//@url An HTTP URL to pass to getLoginUrlInfo
//@id Unique button identifier
//@forward_text If non-empty, new text of the button in forwarded messages
inlineKeyboardButtonTypeLoginUrl url:string id:int53 forward_text:string = InlineKeyboardButtonType;

//@description A button that opens a Web App by calling openWebApp @url An HTTP URL to pass to openWebApp
inlineKeyboardButtonTypeWebApp url:string = InlineKeyboardButtonType;

//@description A button that sends a callback query to a bot @data Data to be sent to the bot via a callback query
inlineKeyboardButtonTypeCallback data:bytes = InlineKeyboardButtonType;

//@description A button that asks for the 2-step verification password of the current user and then sends a callback query to a bot
//@data Data to be sent to the bot via a callback query
inlineKeyboardButtonTypeCallbackWithPassword data:bytes = InlineKeyboardButtonType;

//@description A button with a game that sends a callback query to a bot.
//-This button must be in the first column and row of the keyboard and can be attached only to a message with content of the type messageGame
inlineKeyboardButtonTypeCallbackGame = InlineKeyboardButtonType;

//@description A button that forces an inline query to the bot to be inserted in the input field
//@query Inline query to be sent to the bot
//@target_chat Target chat from which to send the inline query
inlineKeyboardButtonTypeSwitchInline query:string target_chat:TargetChat = InlineKeyboardButtonType;

//@description A button to buy something. This button must be in the first column and row of the keyboard and can be attached only to a message with content of the type messageInvoice
inlineKeyboardButtonTypeBuy = InlineKeyboardButtonType;

//@description A button with a user reference to be handled in the same way as textEntityTypeMentionName entities @user_id User identifier
inlineKeyboardButtonTypeUser user_id:int53 = InlineKeyboardButtonType;

//@description A button that copies the specified text to the clipboard @text The text to copy to the clipboard
inlineKeyboardButtonTypeCopyText text:string = InlineKeyboardButtonType;

//@description A disabled button
inlineKeyboardButtonTypeDisabled = InlineKeyboardButtonType;


//@class KeyboardButtonSource @description Describes source of a keyboard button

//@description The button is from a bot's message
//@chat_id Identifier of the chat with the message
//@message_id Identifier of the message with the button
keyboardButtonSourceMessage chat_id:int53 message_id:int53 = KeyboardButtonSource;

//@description The button is a prepared keyboard button from a Mini App received via getPreparedKeyboardButton
//@bot_user_id Identifier of the bot that created the button
//@prepared_button_id Identifier of the prepared button
keyboardButtonSourceWebApp bot_user_id:int53 prepared_button_id:string = KeyboardButtonSource;


//@description Represents a single button in an inline keyboard
//@text Text of the button
//@icon_custom_emoji_id Identifier of the custom emoji that must be shown on the button; 0 if none
//@style Style of the button
//@type Type of the button
inlineKeyboardButton text:string icon_custom_emoji_id:int64 style:ButtonStyle type:InlineKeyboardButtonType = InlineKeyboardButton;


//@class ReplyMarkup @description Contains a description of a custom keyboard and actions that can be done with it to quickly reply to bots

//@description Instructs the application to remove the keyboard once this message has been received.
//-This kind of keyboard can't be received in an incoming message; instead, updateChatReplyMarkup with reply_markup_message == null will be sent
//@is_personal True, if the keyboard is removed only for the mentioned users or the target user of a reply
replyMarkupRemoveKeyboard is_personal:Bool = ReplyMarkup;

//@description Instructs the application to force a reply to this message
//@is_personal True, if a forced reply must automatically be shown to the current user.
//-For outgoing messages, specify true to show the forced reply only for the mentioned users and for the target user of a reply
//@input_field_placeholder If non-empty, the placeholder to be shown in the input field when the reply is active; 0-64 characters
replyMarkupForceReply is_personal:Bool input_field_placeholder:string = ReplyMarkup;

//@description Contains a custom keyboard layout to quickly reply to bots
//@rows A list of rows of bot keyboard buttons
//@is_persistent True, if the keyboard is expected to always be shown when the ordinary keyboard is hidden
//@resize_keyboard True, if the application needs to resize the keyboard vertically
//@one_time True, if the application needs to hide the keyboard after use
//@is_personal True, if the keyboard must automatically be shown to the current user.
//-For outgoing messages, specify true to show the keyboard only for the mentioned users and for the target user of a reply
//@force_reply True, if the keyboard must force a reply to the message with the keyboard
//@input_field_placeholder If non-empty, the placeholder to be shown in the input field when the keyboard is active; 0-64 characters
replyMarkupShowKeyboard rows:vector<vector<keyboardButton>> is_persistent:Bool resize_keyboard:Bool one_time:Bool is_personal:Bool force_reply:Bool input_field_placeholder:string = ReplyMarkup;

//@description Contains an inline keyboard layout
//@rows A list of rows of inline keyboard buttons
//@force_reply True, if a reply to the message must be forced when the message is received
replyMarkupInlineKeyboard rows:vector<vector<inlineKeyboardButton>> force_reply:Bool = ReplyMarkup;


//@class LoginUrlInfo @description Contains information about an inline button of the type inlineKeyboardButtonTypeLoginUrl or an external link

//@description An HTTP URL needs to be opened @url The URL to open @skip_confirmation True, if there is no need to show an ordinary open URL confirmation
loginUrlInfoOpen url:string skip_confirmation:Bool = LoginUrlInfo;

//@description An authorization confirmation dialog needs to be shown to the user
//@url An HTTP URL to be opened
//@domain A domain of the URL
//@bot_user_id User identifier of a bot linked with the website
//@request_write_access True, if the user must be asked for the permission for the bot to send them messages
loginUrlInfoRequestConfirmation url:string domain:string bot_user_id:int53 request_write_access:Bool = LoginUrlInfo;


//@description Information about the OAuth authorization
//@user_id Identifier of the user for whom the link was generated; may be 0 if unknown. The corresponding user may be unknown.
//-If the user is logged in to the application, then they must be chosen for authorization by default
//@url An HTTP URL where the user authorizes
//@domain A domain of the URL
//@from_app True, if the authorization originates from an application
//@verified_app_name Verified name of the application; if empty, then "Unverified App" must be shown instead
//@bot_user_id User identifier of a bot linked with the website
//@request_write_access True, if the user must be asked for the permission for the bot to send them messages
//@request_phone_number_access True, if the user must be asked for the permission to share their phone number
//@request_ton_wallet_access True, if access to the user's TON wallet is requested by the app. If true and the user agrees to give access, then use createTonConnectSession
//-with dapp_client_id and ton_connect_manifest_url to create the TON Connect session, then setTonConnectSessionWalletClientId, then create a tonWalletOwnershipProof
//-for the given domain with the payload ton_proof_payload, and then pass all data to acceptOauthRequest in the parameter ton_connect_connect_data
//@dapp_client_id Hex-encoded public X25519 key of the dApp; may be empty if TON wallet access wasn't requested
//@ton_connect_manifest_url URL of the TON Connect manifest of the dApp; may be empty if TON wallet access wasn't requested
//@ton_proof_payload Payload for TON wallet ownership proof; may be empty if TON wallet access wasn't requested
//@browser The version of a browser used for the authorization
//@platform Operating system the browser is running on
//@ip_address IP address from which the authorization is performed, in human-readable format
//@location Human-readable description of a country and a region from which the authorization is performed, based on the IP address
//@match_code_first True, if a code matching dialog must be shown first and checkOauthRequestMatchCode must be called before acceptOauthRequest.
//-Otherwise, checkOauthRequestMatchCode must not be called
//@match_codes The list of codes to match; may be empty if irrelevant
oauthLinkInfo user_id:int53 url:string domain:string from_app:Bool verified_app_name:string bot_user_id:int53 request_write_access:Bool request_phone_number_access:Bool request_ton_wallet_access:Bool dapp_client_id:string ton_connect_manifest_url:string ton_proof_payload:string browser:string platform:string ip_address:string location:string match_code_first:Bool match_codes:vector<string> = OauthLinkInfo;


//@description Contains information about a message thread
//@chat_id Identifier of the chat to which the message thread belongs
//@message_thread_id Message thread identifier, unique within the chat
//@reply_info Information about the message thread; may be null for forum topic threads
//@unread_message_count Approximate number of unread messages in the message thread
//@messages The messages from which the thread starts. The messages are returned in reverse chronological order (i.e., in order of decreasing message.id)
//@draft_message A draft of a message in the message thread; may be null if none
messageThreadInfo chat_id:int53 message_thread_id:int53 reply_info:messageReplyInfo unread_message_count:int32 messages:vector<message> draft_message:draftMessage = MessageThreadInfo;


//@class SavedMessagesTopicType @description Describes type of Saved Messages topic

//@description Topic containing messages sent by the current user or forwarded from an unknown chat
savedMessagesTopicTypeMyNotes = SavedMessagesTopicType;

//@description Topic containing messages forwarded from a user with hidden privacy
savedMessagesTopicTypeAuthorHidden = SavedMessagesTopicType;

//@description Topic containing messages forwarded from a specific chat @chat_id Identifier of the chat
savedMessagesTopicTypeSavedFromChat chat_id:int53 = SavedMessagesTopicType;


//@description Contains information about a Saved Messages topic
//@id Unique topic identifier
//@type Type of the topic
//@is_pinned True, if the topic is pinned
//@order A parameter used to determine the order of the topic in the topic list. Topics must be sorted by the order in descending order
//@last_message Last message in the topic; may be null if none or unknown
//@draft_message A draft of a message in the topic; may be null if none
savedMessagesTopic id:int53 type:SavedMessagesTopicType is_pinned:Bool order:int64 last_message:message draft_message:draftMessage = SavedMessagesTopic;


//@description Contains information about a topic in a channel direct messages chat administered by the current user
//@chat_id Identifier of the chat to which the topic belongs
//@id Unique topic identifier
//@sender_id Identifier of the user or chat that sends the messages to the topic
//@order A parameter used to determine the order of the topic in the topic list. Topics must be sorted by the order in descending order
//@can_send_unpaid_messages True, if the other party can send unpaid messages even if the chat has paid messages enabled
//@is_marked_as_unread True, if the topic is marked as unread
//@unread_count Number of unread messages in the chat
//@last_read_inbox_message_id Identifier of the last read incoming message
//@last_read_outbox_message_id Identifier of the last read outgoing message
//@unread_reaction_count Number of messages with unread reactions in the chat
//@last_message Last message in the topic; may be null if none or unknown
//@draft_message A draft of a message in the topic; may be null if none
directMessagesChatTopic chat_id:int53 id:int53 sender_id:MessageSender order:int64 can_send_unpaid_messages:Bool is_marked_as_unread:Bool unread_count:int53 last_read_inbox_message_id:int53 last_read_outbox_message_id:int53 unread_reaction_count:int53 last_message:message draft_message:draftMessage = DirectMessagesChatTopic;


//@description Describes a forum topic icon @color Color of the topic icon in RGB format @custom_emoji_id Unique identifier of the custom emoji shown on the topic icon; 0 if none
forumTopicIcon color:int32 custom_emoji_id:int64 = ForumTopicIcon;

//@description Contains basic information about a forum topic
//@chat_id Identifier of a forum supergroup chat or a chat with a bot to which the topic belongs
//@forum_topic_id Forum topic identifier of the topic
//@name Name of the topic
//@icon Icon of the topic
//@creation_date Point in time (Unix timestamp) when the topic was created
//@creator_id Identifier of the creator of the topic
//@is_general True, if the topic is the General topic
//@is_outgoing True, if the topic was created by the current user
//@is_closed True, if the topic is closed.
//-If the topic is closed, then the user must have can_manage_topics administrator right in the supergroup or must be the creator of the topic to send messages there
//@is_hidden True, if the topic is hidden above the topic list and closed; for the General topic only
//@is_name_implicit True, if the name of the topic wasn't added explicitly
forumTopicInfo chat_id:int53 forum_topic_id:int32 name:string icon:forumTopicIcon creation_date:int32 creator_id:MessageSender is_general:Bool is_outgoing:Bool is_closed:Bool is_hidden:Bool is_name_implicit:Bool = ForumTopicInfo;

//@description Describes a forum topic
//@info Basic information about the topic
//@last_message Last message in the topic; may be null if unknown
//@order A parameter used to determine the order of the topic in the topic list. Topics must be sorted by the order in descending order
//@is_pinned True, if the topic is pinned in the topic list
//@unread_count Number of unread messages in the topic
//@last_read_inbox_message_id Identifier of the last read incoming message
//@last_read_outbox_message_id Identifier of the last read outgoing message
//@unread_mention_count Number of unread messages with a mention/reply in the topic
//@unread_reaction_count Number of messages with unread reactions in the topic
//@unread_poll_vote_count Number of messages with unread poll votes in the topic
//@notification_settings Notification settings for the topic
//@draft_message A draft of a message in the topic; may be null if none
forumTopic info:forumTopicInfo last_message:message order:int64 is_pinned:Bool unread_count:int32 last_read_inbox_message_id:int53 last_read_outbox_message_id:int53 unread_mention_count:int32 unread_reaction_count:int32 unread_poll_vote_count:int32 notification_settings:chatNotificationSettings draft_message:draftMessage = ForumTopic;

//@description Describes a list of forum topics
//@total_count Approximate total number of forum topics found
//@topics List of forum topics
//@next_offset_date Offset date for the next getForumTopics request
//@next_offset_message_id Offset message identifier for the next getForumTopics request
//@next_offset_forum_topic_id Offset forum topic identifier for the next getForumTopics request
forumTopics total_count:int32 topics:vector<forumTopic> next_offset_date:int32 next_offset_message_id:int53 next_offset_forum_topic_id:int32 = ForumTopics;


//@description Contains information about a user shared with a bot
//@user_id User identifier
//@first_name First name of the user; for bots only
//@last_name Last name of the user; for bots only
//@username Username of the user; for bots only
//@photo Profile photo of the user; for bots only; may be null
sharedUser user_id:int53 first_name:string last_name:string username:string photo:photo = SharedUser;

//@description Contains information about a chat shared with a bot
//@chat_id Chat identifier
//@title Title of the chat; for bots only
//@username Username of the chat; for bots only
//@photo Photo of the chat; for bots only; may be null
sharedChat chat_id:int53 title:string username:string photo:photo = SharedChat;


//@class BuiltInTheme @description Describes a built-in theme of an official application

//@description Classic light theme
builtInThemeClassic = BuiltInTheme;

//@description Regular light theme
builtInThemeDay = BuiltInTheme;

//@description Regular dark theme
builtInThemeNight = BuiltInTheme;

//@description Tinted dark theme
builtInThemeTinted = BuiltInTheme;

//@description Arctic light theme
builtInThemeArctic = BuiltInTheme;


//@description Describes theme settings
//@base_theme Base theme for this theme
//@accent_color Theme accent color in ARGB format
//@background The background to be used in chats; may be null
//@outgoing_message_fill The fill to be used as a background for outgoing messages; may be null if the fill from the base theme must be used instead
//@animate_outgoing_message_fill If true, the freeform gradient fill needs to be animated on every sent message
//@has_outgoing_message_accent_color True, if there is a chosen accent color for outgoing messages; otherwise, the color must be deduced from other theme settings
//@outgoing_message_accent_color Accent color of outgoing messages in ARGB format; must be ignored if has_outgoing_message_accent_color is false
themeSettings base_theme:BuiltInTheme accent_color:int32 background:background outgoing_message_fill:BackgroundFill animate_outgoing_message_fill:Bool has_outgoing_message_accent_color:Bool outgoing_message_accent_color:int32 = ThemeSettings;


//@description Describes a backdrop that can be used as a background of a theme of the screen for sharing a link to a user or a chat
//@id Unique identifier of the backdrop
//@name Name of the backdrop
//@colors Colors of the backdrop
profileShareThemeBackdrop id:int32 name:string colors:upgradedGiftBackdropColors = ProfileShareThemeBackdrop;

//@description Contains a list of backdrops that can be used as a background of a theme of the screen for sharing a link to a user or a chat @backdrops The list of backdrops
profileShareThemeBackdrops backdrops:vector<profileShareThemeBackdrop> = ProfileShareThemeBackdrops;


//@class EmojiType @description Describes an emoji

//@description A regular emoji @emoji Text representation of the emoji
emojiTypeRegular emoji:string = EmojiType;

//@description A custom emoji @custom_emoji_id Identifier of the custom emoji
emojiTypeCustomEmoji custom_emoji_id:int64 = EmojiType;


//@class ProfileShareTheme @description Describes a theme of the screen for sharing a link to a user or a chat

//@description A theme with emoji placed on a background
//@emojis The emoji; 0-6 regular or custom emoji. If empty, then use_default_background is false
//@use_default_background True, if the default background is used; otherwise, the backdrop with identifier background_backdrop_id is used as background
//@background_backdrop_id Identifier of the backdrop used as background; must be ignored if use_default_background is true. Use getProfileShareThemeBackdrops to get details about the backdrop
profileShareThemeEmoji emojis:vector<EmojiType> use_default_background:Bool background_backdrop_id:int32 = ProfileShareTheme;

//@description A theme based on an upgraded gift owned by the user or the chat @gift The upgraded gift
profileShareThemeUpgradedGift gift:upgradedGift = ProfileShareTheme;


//@class InputProfileShareTheme @description Describes a theme of the screen for sharing a link to a user or a chat to be set

//@description A theme with emoji placed on a background
//@emojis The emoji; 0-6 regular or custom emoji. If empty, then use_default_background must be false
//@use_default_background Pass true to use the default background; otherwise, the backdrop with identifier background_backdrop_id will be used as background
//@background_backdrop_id Identifier of the backdrop to be used as background; ignored if use_default_background is true. Use getProfileShareThemeBackdrops to get the list of available backdrops
inputProfileShareThemeEmoji emojis:vector<EmojiType> use_default_background:Bool background_backdrop_id:int32 = InputProfileShareTheme;

//@description A theme based on an upgraded gift @received_gift_id Identifier of the upgraded gift, which is owned by the user or the chat, for which the theme is set
inputProfileShareThemeUpgradedGift received_gift_id:string = InputProfileShareTheme;


//@description Represents a button inside a rich message
//@text Text of the button; only richTexts, richTextPlain, and richTextCustomEmoji are allowed
//@style Style of the button
//@type Type of the button; must be one of inlineKeyboardButtonTypeUrl, inlineKeyboardButtonTypeLoginUrl, inlineKeyboardButtonTypeWebApp, inlineKeyboardButtonTypeCallback,
//-inlineKeyboardButtonTypeSwitchInline, inlineKeyboardButtonTypeUser, or inlineKeyboardButtonTypeCopyText. Additionally,
//-inlineKeyboardButtonTypeCallbackWithPassword and inlineKeyboardButtonTypeDisabled may be received in incoming messages. Regular users may use only inlineKeyboardButtonTypeUrl,
//-inlineKeyboardButtonTypeUser and inlineKeyboardButtonTypeCopyText
inlineButton text:RichText style:ButtonStyle type:InlineKeyboardButtonType = InlineButton;


//@class RichText @description Describes a formatted text object

//@description A plain text @text Text
richTextPlain text:string = RichText;

//@description A bold rich text @text Text
richTextBold text:RichText = RichText;

//@description An italicized rich text @text Text
richTextItalic text:RichText = RichText;

//@description An underlined rich text @text Text
richTextUnderline text:RichText = RichText;

//@description A strikethrough rich text @text Text
richTextStrikethrough text:RichText = RichText;

//@description A spoilered rich text @text Text
richTextSpoiler text:RichText = RichText;

//@description A subscript rich text @text Text
richTextSubscript text:RichText = RichText;

//@description A superscript rich text @text Text
richTextSuperscript text:RichText = RichText;

//@description A marked rich text @text Text
richTextMarked text:RichText = RichText;

//@description A date and time
//@text Original text
//@unix_time Point in time (Unix timestamp) representing the date and time
//@formatting_type Date and time formatting type; may be null if none and the original text must not be changed
richTextDateTime text:RichText unix_time:int32 formatting_type:DateTimeFormattingType = RichText;

//@description A mention of a Telegram user or chat by a username @text Text @username The username
richTextMention text:RichText username:string = RichText;

//@description A hashtag @text Text @hashtag The hashtag
richTextHashtag text:RichText hashtag:string = RichText;

//@description A cashtag @text Text @cashtag The cashtag
richTextCashtag text:RichText cashtag:string = RichText;

//@description A bank card number @text Text @bank_card_number The number of the bank card
richTextBankCardNumber text:RichText bank_card_number:string = RichText;

//@description An address on the TON blockchain @text Text @address The address
richTextTonAddress text:RichText address:string = RichText;

//@description A bot command @text Text @bot_command The bot command
richTextBotCommand text:RichText bot_command:string = RichText;

//@description A fixed-width rich text @text Text
richTextFixed text:RichText = RichText;

//@description A rich text that serves as a mention of a user @text Text @user_id Identifier of the mentioned user
richTextMentionName text:RichText user_id:int53 = RichText;

//@description A rich text URL link @text Text @url URL @is_cached True, if the URL has a cached instant view server-side; instant view only
richTextUrl text:RichText url:string is_cached:Bool = RichText;

//@description A rich text email address @text Text @email_address Email address
richTextEmailAddress text:RichText email_address:string = RichText;

//@description A rich text phone number @text Text @phone_number Phone number
richTextPhoneNumber text:RichText phone_number:string = RichText;

//@description A custom emoji @custom_emoji_id Unique identifier of the custom emoji @alternative_text Alternative text for the custom emoji
richTextCustomEmoji custom_emoji_id:int64 alternative_text:string = RichText;

//@description A small image inside the text; instant view only
//@document The image represented as a document. The image can be in GIF, JPEG, or PNG format
//@width Width of a bounding box in which the image must be shown; 0 if unknown
//@height Height of a bounding box in which the image must be shown; 0 if unknown
richTextIcon document:document width:int32 height:int32 = RichText;

//@description A mathematical expression @expression The expression in LaTeX format
richTextMathematicalExpression expression:string = RichText;

//@description A button @button The button
richTextButton button:inlineButton = RichText;

//@description A rich text replacing another rich text; not supported in inputRichMessage @text Text @old_text The old text
richTextDiff text:RichText old_text:RichText = RichText;

//@description A reference @name Reference name @text Text of the reference
richTextReference name:string text:RichText = RichText;

//@description A link to a reference on the same page @text The link text @reference_name The reference name @url An HTTP URL that opens the reference
richTextReferenceLink text:RichText reference_name:string url:string = RichText;

//@description An anchor @name Anchor name
richTextAnchor name:string = RichText;

//@description A link to an anchor on the same page
//@text The link text
//@anchor_name The anchor name. If the name is empty, the link must bring back to the top
//@url An HTTP URL that opens the anchor
richTextAnchorLink text:RichText anchor_name:string url:string = RichText;

//@description A concatenation of rich texts @texts Texts
richTexts texts:vector<RichText> = RichText;


//@description Contains a caption of another block @text Content of the caption @credit Block credit (like HTML tag <cite>); may be null if none
pageBlockCaption text:RichText credit:RichText = PageBlockCaption;

//@description Describes an item of a list page block
//@label Item label
//@blocks Item blocks
//@has_checkbox True, if the item has a checkbox
//@is_checked True, if the item is checked
//@value Value of the item; 0 for unordered lists
//@type Type of item numbering; must be one of "a" for lowercase letters, "A" for uppercase letters, "i" for lowercase Roman numerals, "I" for uppercase Roman numerals,
//-"1" for decimal numbers, or an empty string for unordered lists
pageBlockListItem label:string blocks:vector<PageBlock> has_checkbox:Bool is_checked:Bool value:int32 type:string = PageBlockListItem;

//@description Describes an item of a list page block to be sent
//@blocks Item blocks
//@has_checkbox True, if the item has a checkbox
//@is_checked True, if the item is checked
//@value Value of the item; pass 0 for unordered lists
//@type Type of item numbering; pass "a" for lowercase letters, "A" for uppercase letters, "i" for lowercase Roman numerals, "I" for uppercase Roman numerals,
//-"1" for decimal numbers, or an empty string for unordered lists
inputPageBlockListItem blocks:vector<InputPageBlock> has_checkbox:Bool is_checked:Bool value:int32 type:string = InputPageBlockListItem;

//@class PageBlockHorizontalAlignment @description Describes a horizontal alignment of a table cell content

//@description The content must be left-aligned
pageBlockHorizontalAlignmentLeft = PageBlockHorizontalAlignment;

//@description The content must be center-aligned
pageBlockHorizontalAlignmentCenter = PageBlockHorizontalAlignment;

//@description The content must be right-aligned
pageBlockHorizontalAlignmentRight = PageBlockHorizontalAlignment;

//@class PageBlockVerticalAlignment @description Describes a vertical alignment of a table cell content

//@description The content must be top-aligned
pageBlockVerticalAlignmentTop = PageBlockVerticalAlignment;

//@description The content must be middle-aligned
pageBlockVerticalAlignmentMiddle = PageBlockVerticalAlignment;

//@description The content must be bottom-aligned
pageBlockVerticalAlignmentBottom = PageBlockVerticalAlignment;

//@description Represents a cell of a table
//@text Cell text; may be null. If the text is null, then the cell must be invisible
//@is_header True, if it is a header cell
//@colspan The number of columns the cell spans
//@rowspan The number of rows the cell spans
//@align Horizontal cell content alignment
//@valign Vertical cell content alignment
pageBlockTableCell text:RichText is_header:Bool colspan:int32 rowspan:int32 align:PageBlockHorizontalAlignment valign:PageBlockVerticalAlignment = PageBlockTableCell;

//@description Contains information about a related article
//@url Related article URL
//@title Article title; may be empty
//@param_description Article description; may be empty
//@photo Article photo; may be null
//@author Article author; may be empty
//@publish_date Point in time (Unix timestamp) when the article was published; 0 if unknown
pageBlockRelatedArticle url:string title:string description:string photo:photo author:string publish_date:int32 = PageBlockRelatedArticle;


//@class PageBlock @description Describes a block of an instant view for a web page or a block of a rich message

//@description The title of a page; instant view only @title Title
pageBlockTitle title:RichText = PageBlock;

//@description The subtitle of a page; instant view only @subtitle Subtitle
pageBlockSubtitle subtitle:RichText = PageBlock;

//@description The author and publishing date of a page; instant view only @author Author @publish_date Point in time (Unix timestamp) when the article was published; 0 if unknown
pageBlockAuthorDate author:RichText publish_date:int32 = PageBlock;

//@description A header; instant view only @header Header
pageBlockHeader header:RichText = PageBlock;

//@description A subheader; instant view only @subheader Subheader
pageBlockSubheader subheader:RichText = PageBlock;

//@description A section heading @text Text of the section heading @size Relative size of the text font; 1-6; 1 is the largest, 6 is the smallest
pageBlockSectionHeading text:RichText size:int32 = PageBlock;

//@description A kicker; instant view only @kicker Kicker
pageBlockKicker kicker:RichText = PageBlock;

//@description A text paragraph @text Paragraph text
pageBlockParagraph text:RichText = PageBlock;

//@description A preformatted text paragraph @text Paragraph text @language Programming language for which the text needs to be formatted
pageBlockPreformatted text:RichText language:string = PageBlock;

//@description The footer of a page @footer Footer
pageBlockFooter footer:RichText = PageBlock;

//@description A "Thinking..." placeholder; for pending rich messages only @text Text of the placeholder
pageBlockThinking text:RichText = PageBlock;

//@description An empty block separating a page
pageBlockDivider = PageBlock;

//@description A mathematical expression @expression The expression in LaTeX format
pageBlockMathematicalExpression expression:string = PageBlock;

//@description An invisible anchor on a page, which can be used in a URL to open the page from the specified anchor @name Name of the anchor
pageBlockAnchor name:string = PageBlock;

//@description A list of data blocks @items The items of the list
pageBlockList items:vector<pageBlockListItem> = PageBlock;

//@description A block quote
//@blocks Quote blocks
//@credit Quote credit; may be null if none
pageBlockBlockQuote blocks:vector<PageBlock> credit:RichText = PageBlock;

//@description An expandable block quote
//@blocks Quote blocks
//@credit Quote credit; may be null if none
pageBlockExpandableBlockQuote blocks:vector<PageBlock> credit:RichText = PageBlock;

//@description A pull quote
//@text Quote text
//@credit Quote credit; may be null if none
pageBlockPullQuote text:RichText credit:RichText = PageBlock;

//@description An animation
//@animation Animation file; may be null
//@caption Animation caption; may be null if none
//@need_autoplay True, if the animation must be played automatically
//@has_spoiler True, if the animation preview must be covered by a spoiler animation
pageBlockAnimation animation:animation caption:pageBlockCaption need_autoplay:Bool has_spoiler:Bool = PageBlock;

//@description An audio file
//@audio Audio file
//@caption Audio file caption; may be null if none
pageBlockAudio audio:audio caption:pageBlockCaption = PageBlock;

//@description A general file
//@document The file
//@caption File caption; may be null if none
pageBlockDocument document:document caption:pageBlockCaption = PageBlock;

//@description A photo
//@photo Photo file; may be null
//@caption Photo caption; may be null if none
//@url URL that needs to be opened when the photo is clicked; instant view only
//@has_spoiler True, if the photo preview must be covered by a spoiler animation
pageBlockPhoto photo:photo caption:pageBlockCaption url:string has_spoiler:Bool = PageBlock;

//@description A video
//@video Video file; may be null
//@caption Video caption; may be null if none
//@need_autoplay True, if the video must be played automatically
//@is_looped True, if the video must be looped
//@has_spoiler True, if the video preview must be covered by a spoiler animation
pageBlockVideo video:video caption:pageBlockCaption need_autoplay:Bool is_looped:Bool has_spoiler:Bool = PageBlock;

//@description A voice note
//@voice_note Voice note
//@caption Voice note caption; may be null if none
pageBlockVoiceNote voice_note:voiceNote caption:pageBlockCaption = PageBlock;

//@description A page cover; instant view only @cover Cover
pageBlockCover cover:PageBlock = PageBlock;

//@description An embedded web page; instant view only
//@url URL of the embedded page, if available
//@html HTML markup of the embedded page
//@poster_photo Poster photo, if available; may be null
//@width Block width; 0 if unknown
//@height Block height; 0 if unknown
//@caption Block caption; may be null if none
//@is_full_width True, if the block must be full width
//@allow_scrolling True, if scrolling needs to be allowed
pageBlockEmbedded url:string html:string poster_photo:photo width:int32 height:int32 caption:pageBlockCaption is_full_width:Bool allow_scrolling:Bool = PageBlock;

//@description An embedded post; instant view only
//@url URL of the embedded post
//@author Post author
//@author_photo Post author photo; may be null
//@date Point in time (Unix timestamp) when the post was created; 0 if unknown
//@blocks Post content
//@caption Post caption; may be null if none
pageBlockEmbeddedPost url:string author:string author_photo:photo date:int32 blocks:vector<PageBlock> caption:pageBlockCaption = PageBlock;

//@description A collage
//@blocks Collage item contents
//@caption Block caption; may be null if none
pageBlockCollage blocks:vector<PageBlock> caption:pageBlockCaption = PageBlock;

//@description A slideshow
//@blocks Slideshow item contents
//@caption Block caption; may be null if none
pageBlockSlideshow blocks:vector<PageBlock> caption:pageBlockCaption = PageBlock;

//@description A link to a chat; instant view only
//@title Chat title
//@photo Chat photo; may be null
//@accent_color_id Identifier of the accent color for chat title and background of chat photo
//@username Chat username by which all other information about the chat can be resolved
pageBlockChatLink title:string photo:chatPhotoInfo accent_color_id:int32 username:string = PageBlock;

//@description A table
//@caption Table caption; may be null if none
//@cells Table cells
//@is_bordered True, if the table is bordered
//@is_striped True, if the table is striped
//@is_compact True, if table cells must have smaller indents
pageBlockTable caption:RichText cells:vector<vector<pageBlockTableCell>> is_bordered:Bool is_striped:Bool is_compact:Bool = PageBlock;

//@description A collapsible block
//@header Always visible heading for the block
//@blocks Block contents
//@is_open True, if the block is open by default
pageBlockDetails header:RichText blocks:vector<PageBlock> is_open:Bool = PageBlock;

//@description Related articles; instant view only
//@header Block header
//@articles List of related articles
pageBlockRelatedArticles header:RichText articles:vector<pageBlockRelatedArticle> = PageBlock;

//@description A map
//@location Location of the map center
//@zoom Map zoom level
//@width Map width
//@height Map height
//@caption Block caption; may be null if none
pageBlockMap location:location zoom:int32 width:int32 height:int32 caption:pageBlockCaption = PageBlock;

//@description A list of buttons shown in a row
//@buttons The buttons
//@align Horizontal alignment of the buttons; may be null if the buttons must be shown full-width
pageBlockButtonRow buttons:vector<inlineButton> align:PageBlockHorizontalAlignment = PageBlock;

//@description Represents a block unsupported by the current application version
pageBlockUnsupported = PageBlock;


//@description Describes an instant view page for a web page
//@blocks Content of the instant view page
//@view_count Number of the instant view views; 0 if unknown
//@version Version of the instant view; currently, can be 1 or 2
//@is_rtl True, if the instant view must be shown from right to left
//@is_full True, if the instant view contains the full page. A network request might be needed to get the full instant view
//@feedback_link An internal link to be opened to leave feedback about the instant view
webPageInstantView blocks:vector<PageBlock> view_count:int32 version:int32 is_rtl:Bool is_full:Bool feedback_link:InternalLinkType = WebPageInstantView;


//@class LinkPreviewAlbumMedia @description Describes media from a link preview album

//@description The media is a photo @photo Photo description
linkPreviewAlbumMediaPhoto photo:photo = LinkPreviewAlbumMedia;

//@description The media is a video @video Video description
linkPreviewAlbumMediaVideo video:video = LinkPreviewAlbumMedia;


//@class LinkPreviewType @description Describes type of link preview

//@description The link is a link to a media album consisting of photos and videos @media The list of album media @caption Album caption
linkPreviewTypeAlbum media:vector<LinkPreviewAlbumMedia> caption:string = LinkPreviewType;

//@description The link is a link to an animation @animation The animation
linkPreviewTypeAnimation animation:animation = LinkPreviewType;

//@description The link is a link to an app in the App Store or on Google Play
//@photo Photo for the app; may be null
linkPreviewTypeApp photo:photo = LinkPreviewType;

//@description The link is a link to a website @photo Article's main photo; may be null
linkPreviewTypeArticle photo:photo = LinkPreviewType;

//@description The link is a link to an audio @audio The audio description
linkPreviewTypeAudio audio:audio = LinkPreviewType;

//@description The link is a link to a background. Link preview title and description are available only for filled backgrounds
//@document Document with the background; may be null for filled backgrounds
//@background_type Type of the background; may be null if unknown
linkPreviewTypeBackground document:document background_type:BackgroundType = LinkPreviewType;

//@description The link is a link to invite users to private chats with a bot
linkPreviewTypeBotInvite = LinkPreviewType;

//@description The link is a link to boost a channel chat @photo Photo of the chat; may be null
linkPreviewTypeChannelBoost photo:chatPhoto = LinkPreviewType;

//@description The link is a link to a chat
//@type Type of the chat
//@photo Photo of the chat; may be null
//@creates_join_request True, if the link only creates a join request
linkPreviewTypeChat type:InviteLinkChatType photo:chatPhoto creates_join_request:Bool = LinkPreviewType;

//@description The link is a link to a direct messages chat of a channel
//@photo Photo of the channel chat; may be null
linkPreviewTypeDirectMessagesChat photo:chatPhoto = LinkPreviewType;

//@description The link is a link to a general file @document The document description
linkPreviewTypeDocument document:document = LinkPreviewType;

//@description The link is a link to an animation player
//@url URL of the external animation player
//@animation The cached animation; may be null if unknown
//@thumbnail Thumbnail of the animation; may be null if unknown
//@duration Duration of the animation, in seconds
//@width Expected width of the embedded player
//@height Expected height of the embedded player
linkPreviewTypeEmbeddedAnimationPlayer url:string animation:animation thumbnail:photo duration:int32 width:int32 height:int32 = LinkPreviewType;

//@description The link is a link to an audio player
//@url URL of the external audio player
//@audio The cached audio; may be null if unknown
//@thumbnail Thumbnail of the audio; may be null if unknown
//@duration Duration of the audio, in seconds
//@width Expected width of the embedded player
//@height Expected height of the embedded player
linkPreviewTypeEmbeddedAudioPlayer url:string audio:audio thumbnail:photo duration:int32 width:int32 height:int32 = LinkPreviewType;

//@description The link is a link to a video player
//@url URL of the external video player
//@video The cached video; may be null if unknown
//@thumbnail Thumbnail of the video; may be null if unknown
//@duration Duration of the video, in seconds
//@width Expected width of the embedded player
//@height Expected height of the embedded player
linkPreviewTypeEmbeddedVideoPlayer url:string video:video thumbnail:photo duration:int32 width:int32 height:int32 = LinkPreviewType;

//@description The link is a link to an audio file
//@url URL of the audio file
//@mime_type MIME type of the audio file
//@duration Duration of the audio, in seconds; 0 if unknown
linkPreviewTypeExternalAudio url:string mime_type:string duration:int32 = LinkPreviewType;

//@description The link is a link to a video file
//@url URL of the video file
//@mime_type MIME type of the video file
//@width Expected width of the video preview; 0 if unknown
//@height Expected height of the video preview; 0 if unknown
//@duration Duration of the video, in seconds; 0 if unknown
linkPreviewTypeExternalVideo url:string mime_type:string width:int32 height:int32 duration:int32 = LinkPreviewType;

//@description The link is a link to a gift auction
//@gift The gift
//@auction_end_date Point in time (Unix timestamp) when the auction will end
linkPreviewTypeGiftAuction gift:gift auction_end_date:int32 = LinkPreviewType;

//@description The link is a link to a gift collection @icons Icons for some gifts from the collection; may be empty
linkPreviewTypeGiftCollection icons:vector<sticker> = LinkPreviewType;

//@description The link is a link to a group call that isn't bound to a chat
linkPreviewTypeGroupCall = LinkPreviewType;

//@description The link is a link to an invoice
linkPreviewTypeInvoice = LinkPreviewType;

//@description The link is a link to a live story group call
//@story_poster_chat_id The identifier of the chat that posted the story
//@story_id Story identifier
linkPreviewTypeLiveStory story_poster_chat_id:int53 story_id:int32 = LinkPreviewType;

//@description The link is a link to a text or a poll Telegram message
linkPreviewTypeMessage = LinkPreviewType;

//@description The link is a link to a photo @photo The photo
linkPreviewTypePhoto photo:photo = LinkPreviewType;

//@description The link is a link to a Telegram Premium gift code
linkPreviewTypePremiumGiftCode = LinkPreviewType;

//@description The link is a link to create a managed bot
linkPreviewTypeRequestManagedBot = LinkPreviewType;

//@description The link is a link to a shareable chat folder
linkPreviewTypeShareableChatFolder = LinkPreviewType;

//@description The link is a link to a sticker @sticker The sticker. It can be an arbitrary WEBP image and can have dimensions larger than 512
linkPreviewTypeSticker sticker:sticker = LinkPreviewType;

//@description The link is a link to a sticker set @stickers Up to 4 stickers from the sticker set
linkPreviewTypeStickerSet stickers:vector<sticker> = LinkPreviewType;

//@description The link is a link to a story. The link preview description is unavailable
//@story_poster_chat_id The identifier of the chat that posted the story
//@story_id Story identifier
linkPreviewTypeStory story_poster_chat_id:int53 story_id:int32 = LinkPreviewType;

//@description The link is a link to an album of stories
//@photo_icon Icon of the album; may be null if none
//@video_icon Video icon of the album; may be null if none
linkPreviewTypeStoryAlbum photo_icon:photo video_icon:video = LinkPreviewType;

//@description The link is a link to boost a supergroup chat @photo Photo of the chat; may be null
linkPreviewTypeSupergroupBoost photo:chatPhoto = LinkPreviewType;

//@description The link is a link to a text composition style @custom_emoji_id Identifier of the custom emoji corresponding to the style; 0 if none
linkPreviewTypeTextCompositionStyle custom_emoji_id:int64 = LinkPreviewType;

//@description The link is a link to a cloud theme. TDLib has no theme support yet
//@documents The list of files with the theme description
//@settings Settings for the cloud theme; may be null if unknown
linkPreviewTypeTheme documents:vector<document> settings:themeSettings = LinkPreviewType;

//@description The link preview type isn't supported yet
linkPreviewTypeUnsupported = LinkPreviewType;

//@description The link is a link to an upgraded gift @gift The gift
linkPreviewTypeUpgradedGift gift:upgradedGift = LinkPreviewType;

//@description The link is a link to a user @photo Photo of the user; may be null if none @is_bot True, if the user is a bot
linkPreviewTypeUser photo:chatPhoto is_bot:Bool = LinkPreviewType;

//@description The link is a link to a video
//@video The video description
//@cover Cover of the video; may be null if none
//@start_timestamp Timestamp from which the video playing must start, in seconds
linkPreviewTypeVideo video:video cover:photo start_timestamp:int32 = LinkPreviewType;

//@description The link is a link to a video chat
//@photo Photo of the chat with the video chat; may be null if none
//@is_live_stream True, if the video chat is expected to be a live stream in a channel or a broadcast group
//@joins_as_speaker True, if the user can use the link to join the video chat without being muted by administrators
linkPreviewTypeVideoChat photo:chatPhoto is_live_stream:Bool joins_as_speaker:Bool = LinkPreviewType;

//@description The link is a link to a video note message @video_note The video note
linkPreviewTypeVideoNote video_note:videoNote = LinkPreviewType;

//@description The link is a link to a voice note message @voice_note The voice note
linkPreviewTypeVoiceNote voice_note:voiceNote = LinkPreviewType;

//@description The link is a link to a Web App @photo Web App photo; may be null if none
linkPreviewTypeWebApp photo:photo = LinkPreviewType;


//@description Describes a link preview
//@url Original URL of the link
//@display_url URL to display
//@site_name Short name of the website (e.g., Google Docs, App Store)
//@title Title of the content
//@param_description Description of the content
//@author Author of the content
//@type Type of the link preview
//@has_large_media True, if the size of media in the preview can be changed
//@show_large_media True, if a large media preview must be shown; otherwise, the media preview must be shown small and only the first frame must be shown for videos
//@show_media_above_description True, if media must be shown above the link preview description; otherwise, the media must be shown below the description
//@skip_confirmation True, if there is no need to show an ordinary open URL confirmation when opening the URL from the preview, because the URL is shown in the message text in clear
//@show_above_text True, if the link preview must be shown above the message text; otherwise, the link preview must be shown below the message text
//@instant_view_version Version of the instant view (currently, can be 1 or 2) for the web page; 0 if none
linkPreview url:string display_url:string site_name:string title:string description:formattedText author:string type:LinkPreviewType has_large_media:Bool show_large_media:Bool show_media_above_description:Bool skip_confirmation:Bool show_above_text:Bool instant_view_version:int32 = LinkPreview;


//@description Contains information about a country
//@country_code A two-letter ISO 3166-1 alpha-2 country code
//@name Native name of the country
//@english_name English name of the country
//@flag_emoji An emoji for the flag of the country; may be empty if unknown
//@is_hidden True, if the country must be hidden from the list of all countries
//@calling_codes List of country calling codes
countryInfo country_code:string name:string english_name:string flag_emoji:string is_hidden:Bool calling_codes:vector<string> = CountryInfo;

//@description Contains information about countries @countries The list of countries
countries countries:vector<countryInfo> = Countries;

//@description Contains information about a phone number
//@country Information about the country to which the phone number belongs; may be null
//@country_calling_code The part of the phone number denoting the country calling code or a part of it
//@formatted_phone_number The phone number without the country calling code formatted according to local rules. Expected digits are returned as '-', but even more digits might be entered by the user
//@is_anonymous True, if the phone number was bought at https://fragment.com and isn't tied to a SIM card. Information about the phone number can be received using getCollectibleItemInfo
phoneNumberInfo country:countryInfo country_calling_code:string formatted_phone_number:string is_anonymous:Bool = PhoneNumberInfo;


//@class CollectibleItemType @description Describes a collectible item that can be purchased at https://fragment.com

//@description A username @username The username
collectibleItemTypeUsername username:string = CollectibleItemType;

//@description A phone number @phone_number The phone number
collectibleItemTypePhoneNumber phone_number:string = CollectibleItemType;


//@description Contains information about a collectible item and its last purchase
//@purchase_date Point in time (Unix timestamp) when the item was purchased
//@currency Currency for the paid amount
//@amount The paid amount, in the smallest units of the currency
//@cryptocurrency Cryptocurrency used to pay for the item
//@cryptocurrency_amount The paid amount, in the smallest units of the cryptocurrency
//@url Individual URL for the item on https://fragment.com
collectibleItemInfo purchase_date:int32 currency:string amount:int53 cryptocurrency:string cryptocurrency_amount:int64 url:string = CollectibleItemInfo;


//@description Describes an action associated with a bank card number @text Action text @url The URL to be opened
bankCardActionOpenUrl text:string url:string = BankCardActionOpenUrl;

//@description Information about a bank card @title Title of the bank card description @actions Actions that can be done with the bank card number
bankCardInfo title:string actions:vector<bankCardActionOpenUrl> = BankCardInfo;


//@description Describes an address
//@country_code A two-letter ISO 3166-1 alpha-2 country code
//@state State, if applicable
//@city City
//@street_line1 First line of the address
//@street_line2 Second line of the address
//@postal_code Address postal code
address country_code:string state:string city:string street_line1:string street_line2:string postal_code:string = Address;

//@description Describes an address of a location
//@country_code A two-letter ISO 3166-1 alpha-2 country code
//@state State, if applicable; empty if unknown
//@city City; empty if unknown
//@street The address; empty if unknown
locationAddress country_code:string state:string city:string street:string = LocationAddress;


//@description Portion of the price of a product (e.g., "delivery cost", "tax amount")
//@label Label for this portion of the product price
//@amount Currency amount in the smallest units of the currency
labeledPricePart label:string amount:int53 = LabeledPricePart;

//@description Product invoice
//@currency ISO 4217 currency code
//@price_parts A list of objects used to calculate the total price of the product
//@subscription_period The number of seconds between consecutive Telegram Star debits for subscription invoices; 0 if the invoice doesn't create a subscription
//@max_tip_amount The maximum allowed amount of tip in the smallest units of the currency
//@suggested_tip_amounts Suggested amounts of tip in the smallest units of the currency
//@recurring_payment_terms_of_service_url An HTTP URL with terms of service for recurring payments.
//-If non-empty, the invoice payment will result in recurring payments and the user must accept the terms of service before being allowed to pay
//@terms_of_service_url An HTTP URL with terms of service for non-recurring payments. If non-empty, then the user must accept the terms of service before being allowed to pay
//@is_test True, if the payment is a test payment
//@need_name True, if the user's name is needed for payment
//@need_phone_number True, if the user's phone number is needed for payment
//@need_email_address True, if the user's email address is needed for payment
//@need_shipping_address True, if the user's shipping address is needed for payment
//@send_phone_number_to_provider True, if the user's phone number will be sent to the provider
//@send_email_address_to_provider True, if the user's email address will be sent to the provider
//@is_flexible True, if the total price depends on the shipping method
invoice currency:string price_parts:vector<labeledPricePart> subscription_period:int32 max_tip_amount:int53 suggested_tip_amounts:vector<int53> recurring_payment_terms_of_service_url:string terms_of_service_url:string is_test:Bool need_name:Bool need_phone_number:Bool need_email_address:Bool need_shipping_address:Bool send_phone_number_to_provider:Bool send_email_address_to_provider:Bool is_flexible:Bool = Invoice;

//@description Order information
//@name Name of the user
//@phone_number Phone number of the user
//@email_address Email address of the user
//@shipping_address Shipping address for this order; may be null
orderInfo name:string phone_number:string email_address:string shipping_address:address = OrderInfo;

//@description One shipping option
//@id Shipping option identifier
//@title Option title
//@price_parts A list of objects used to calculate the total shipping costs
shippingOption id:string title:string price_parts:vector<labeledPricePart> = ShippingOption;

//@description Contains information about saved payment credentials @id Unique identifier of the saved credentials @title Title of the saved credentials
savedCredentials id:string title:string = SavedCredentials;


//@class InputCredentials @description Contains information about the payment method chosen by the user

//@description Applies if a user chooses some previously saved payment credentials. To use their previously saved credentials, the user must have a valid temporary password
//@saved_credentials_id Identifier of the saved credentials
inputCredentialsSaved saved_credentials_id:string = InputCredentials;

//@description Applies if a user enters new credentials on a payment provider website
//@data JSON-encoded data with the credential identifier from the payment provider
//@allow_save True, if the credential identifier can be saved on the server side
inputCredentialsNew data:string allow_save:Bool = InputCredentials;

//@description Applies if a user enters new credentials using Apple Pay @data JSON-encoded data with the credential identifier
inputCredentialsApplePay data:string = InputCredentials;

//@description Applies if a user enters new credentials using Google Pay @data JSON-encoded data with the credential identifier
inputCredentialsGooglePay data:string = InputCredentials;


//@class PaymentProvider @description Contains information about a payment provider

//@description Smart Glocal payment provider @public_token Public payment token @tokenize_url URL for sending card tokenization requests
paymentProviderSmartGlocal public_token:string tokenize_url:string = PaymentProvider;

//@description Stripe payment provider
//@publishable_key Stripe API publishable key
//@need_country True, if the user's country must be provided
//@need_postal_code True, if the user's ZIP/postal code must be provided
//@need_cardholder_name True, if the cardholder name must be provided
paymentProviderStripe publishable_key:string need_country:Bool need_postal_code:Bool need_cardholder_name:Bool = PaymentProvider;

//@description Some other payment provider, for which a web payment form must be shown @url Payment form URL
paymentProviderOther url:string = PaymentProvider;


//@description Describes an additional payment option @title Title for the payment option @url Payment form URL to be opened in a web view
paymentOption title:string url:string = PaymentOption;


//@class PaymentFormType @description Describes type of payment form

//@description The payment form is for a regular payment
//@invoice Full information about the invoice
//@payment_provider_user_id User identifier of the payment provider bot
//@payment_provider Information about the payment provider
//@additional_payment_options The list of additional payment options
//@saved_order_info Saved server-side order information; may be null
//@saved_credentials The list of saved payment credentials
//@can_save_credentials True, if the user can choose to save credentials
//@need_password True, if the user will be able to save credentials if they set up a 2-step verification password
paymentFormTypeRegular invoice:invoice payment_provider_user_id:int53 payment_provider:PaymentProvider additional_payment_options:vector<paymentOption> saved_order_info:orderInfo saved_credentials:vector<savedCredentials> can_save_credentials:Bool need_password:Bool = PaymentFormType;

//@description The payment form is for a payment in Telegram Stars @star_count Number of Telegram Stars that will be paid
paymentFormTypeStars star_count:int53 = PaymentFormType;

//@description The payment form is for a payment in Telegram Stars for a subscription @pricing Information about the subscription plan
paymentFormTypeStarSubscription pricing:starSubscriptionPricing = PaymentFormType;


//@description Contains information about an invoice payment form
//@id The payment form identifier
//@type Type of the payment form
//@seller_bot_user_id User identifier of the seller bot
//@product_info Information about the product
paymentForm id:int64 type:PaymentFormType seller_bot_user_id:int53 product_info:productInfo = PaymentForm;

//@description Contains a temporary identifier of validated order information, which is stored for one hour, and the available shipping options
//@order_info_id Temporary identifier of the order information
//@shipping_options Available shipping options
validatedOrderInfo order_info_id:string shipping_options:vector<shippingOption> = ValidatedOrderInfo;

//@description Contains the result of a payment request
//@success True, if the payment request was successful; otherwise, the verification_url will be non-empty
//@verification_url URL for additional payment credentials verification
paymentResult success:Bool verification_url:string = PaymentResult;


//@class PaymentReceiptType @description Describes type of successful payment

//@description The payment was done using a third-party payment provider
//@payment_provider_user_id User identifier of the payment provider bot
//@invoice Information about the invoice
//@order_info Order information; may be null
//@shipping_option Chosen shipping option; may be null
//@credentials_title Title of the saved credentials chosen by the buyer
//@tip_amount The amount of tip chosen by the buyer in the smallest units of the currency
paymentReceiptTypeRegular payment_provider_user_id:int53 invoice:invoice order_info:orderInfo shipping_option:shippingOption credentials_title:string tip_amount:int53 = PaymentReceiptType;

//@description The payment was done using Telegram Stars
//@star_count Number of Telegram Stars that were paid
//@transaction_id Unique identifier of the transaction that can be used to dispute it
paymentReceiptTypeStars star_count:int53 transaction_id:string = PaymentReceiptType;


//@description Contains information about a successful payment
//@product_info Information about the product
//@date Point in time (Unix timestamp) when the payment was made
//@seller_bot_user_id User identifier of the seller bot
//@type Type of the payment receipt
paymentReceipt product_info:productInfo date:int32 seller_bot_user_id:int53 type:PaymentReceiptType = PaymentReceipt;


//@class InputInvoice @description Describes an invoice to process

//@description An invoice from a message of the type messageInvoice or paid media purchase from messagePaidMedia
//@chat_id Chat identifier of the message
//@message_id Message identifier. Use messageProperties.can_be_paid to check whether the message can be used in the method
inputInvoiceMessage chat_id:int53 message_id:int53 = InputInvoice;

//@description An invoice from a link of the type internalLinkTypeInvoice @name Name of the invoice
inputInvoiceName name:string = InputInvoice;

//@description An invoice for a payment toward Telegram; must not be used in the in-store apps @purpose Transaction purpose
inputInvoiceTelegram purpose:TelegramPaymentPurpose = InputInvoice;


//@class PaidMedia @description Describes paid media

//@description The media is hidden until the invoice is paid
//@width Media width; 0 if unknown
//@height Media height; 0 if unknown
//@duration Media duration, in seconds; 0 if unknown
//@minithumbnail Media minithumbnail; may be null
paidMediaPreview width:int32 height:int32 duration:int32 minithumbnail:minithumbnail = PaidMedia;

//@description The media is a photo
//@photo The photo
//@video The video representing the live photo; may be null if the photo is static
paidMediaPhoto photo:photo video:video = PaidMedia;

//@description The media is a video
//@video The video
//@cover Cover of the video; may be null if none
//@start_timestamp Timestamp from which the video playing must start, in seconds
paidMediaVideo video:video cover:photo start_timestamp:int32 = PaidMedia;

//@description The media is unsupported
paidMediaUnsupported = PaidMedia;


//@description Describes parameters of a giveaway
//@boosted_chat_id Identifier of the supergroup or channel chat that will be automatically boosted by the winners of the giveaway for the duration of the Telegram Premium subscription,
//-or for the specified time. If the chat is a channel, then can_post_messages administrator right is required in the channel; otherwise, the user must be an administrator in the supergroup
//@additional_chat_ids Identifiers of other supergroup or channel chats to which the users must be subscribed to be eligible for the giveaway.
//-There can be up to getOption("giveaway_additional_chat_count_max") additional chats
//@winners_selection_date Point in time (Unix timestamp) when the giveaway is expected to be performed; must be 60-getOption("giveaway_duration_max") seconds in the future in scheduled giveaways
//@only_new_members True, if only new members of the chats will be eligible for the giveaway
//@has_public_winners True, if the list of winners of the giveaway will be available to everyone
//@country_codes The list of two-letter ISO 3166-1 alpha-2 codes of countries whose users will be eligible for the giveaway. If empty, then all users can participate in the giveaway.
//-There can be up to getOption("giveaway_country_count_max") chosen countries.
//-Users with a phone number that was bought at https://fragment.com can participate in any giveaway and the country code "FT" must not be specified in the list
//@prize_description Additional description of the giveaway prize; 0-128 characters
giveawayParameters boosted_chat_id:int53 additional_chat_ids:vector<int53> winners_selection_date:int32 only_new_members:Bool has_public_winners:Bool country_codes:vector<string> prize_description:string = GiveawayParameters;


//@description File with the date it was uploaded @file The file @date Point in time (Unix timestamp) when the file was uploaded
datedFile file:file date:int32 = DatedFile;


//@class PassportElementType @description Contains the type of Telegram Passport element

//@description A Telegram Passport element containing the user's personal details
passportElementTypePersonalDetails = PassportElementType;

//@description A Telegram Passport element containing the user's passport
passportElementTypePassport = PassportElementType;

//@description A Telegram Passport element containing the user's driver license
passportElementTypeDriverLicense = PassportElementType;

//@description A Telegram Passport element containing the user's identity card
passportElementTypeIdentityCard = PassportElementType;

//@description A Telegram Passport element containing the user's internal passport
passportElementTypeInternalPassport = PassportElementType;

//@description A Telegram Passport element containing the user's address
passportElementTypeAddress = PassportElementType;

//@description A Telegram Passport element containing the user's utility bill
passportElementTypeUtilityBill = PassportElementType;

//@description A Telegram Passport element containing the user's bank statement
passportElementTypeBankStatement = PassportElementType;

//@description A Telegram Passport element containing the user's rental agreement
passportElementTypeRentalAgreement = PassportElementType;

//@description A Telegram Passport element containing the registration page of the user's passport
passportElementTypePassportRegistration = PassportElementType;

//@description A Telegram Passport element containing the user's temporary registration
passportElementTypeTemporaryRegistration = PassportElementType;

//@description A Telegram Passport element containing the user's phone number
passportElementTypePhoneNumber = PassportElementType;

//@description A Telegram Passport element containing the user's email address
passportElementTypeEmailAddress = PassportElementType;


//@description Represents a date according to the Gregorian calendar @day Day of the month; 1-31 @month Month; 1-12 @year Year; 1-9999
date day:int32 month:int32 year:int32 = Date;

//@description Contains the user's personal details
//@first_name First name of the user written in English; 1-255 characters
//@middle_name Middle name of the user written in English; 0-255 characters
//@last_name Last name of the user written in English; 1-255 characters
//@native_first_name Native first name of the user; 1-255 characters
//@native_middle_name Native middle name of the user; 0-255 characters
//@native_last_name Native last name of the user; 1-255 characters
//@birthdate Birthdate of the user
//@gender Gender of the user, "male" or "female"
//@country_code A two-letter ISO 3166-1 alpha-2 country code of the user's country
//@residence_country_code A two-letter ISO 3166-1 alpha-2 country code of the user's residence country
personalDetails first_name:string middle_name:string last_name:string native_first_name:string native_middle_name:string native_last_name:string birthdate:date gender:string country_code:string residence_country_code:string = PersonalDetails;

//@description An identity document
//@number Document number; 1-24 characters
//@expiration_date Document expiration date; may be null if not applicable
//@front_side Front side of the document
//@reverse_side Reverse side of the document; only for driver license and identity card; may be null
//@selfie Selfie with the document; may be null
//@translation List of files containing a certified English translation of the document
identityDocument number:string expiration_date:date front_side:datedFile reverse_side:datedFile selfie:datedFile translation:vector<datedFile> = IdentityDocument;

//@description An identity document to be saved to Telegram Passport
//@number Document number; 1-24 characters
//@expiration_date Document expiration date; pass null if not applicable
//@front_side Front side of the document
//@reverse_side Reverse side of the document; only for driver license and identity card; pass null otherwise
//@selfie Selfie with the document; pass null if unavailable
//@translation List of files containing a certified English translation of the document
inputIdentityDocument number:string expiration_date:date front_side:InputFile reverse_side:InputFile selfie:InputFile translation:vector<InputFile> = InputIdentityDocument;

//@description A personal document containing some information about a user
//@files List of files containing the pages of the document
//@translation List of files containing a certified English translation of the document
personalDocument files:vector<datedFile> translation:vector<datedFile> = PersonalDocument;

//@description A personal document to be saved to Telegram Passport
//@files List of files containing the pages of the document
//@translation List of files containing a certified English translation of the document
inputPersonalDocument files:vector<InputFile> translation:vector<InputFile> = InputPersonalDocument;


//@class PassportElement @description Contains information about a Telegram Passport element

//@description A Telegram Passport element containing the user's personal details @personal_details Personal details of the user
passportElementPersonalDetails personal_details:personalDetails = PassportElement;

//@description A Telegram Passport element containing the user's passport @passport Passport
passportElementPassport passport:identityDocument = PassportElement;

//@description A Telegram Passport element containing the user's driver license @driver_license Driver license
passportElementDriverLicense driver_license:identityDocument = PassportElement;

//@description A Telegram Passport element containing the user's identity card @identity_card Identity card
passportElementIdentityCard identity_card:identityDocument = PassportElement;

//@description A Telegram Passport element containing the user's internal passport @internal_passport Internal passport
passportElementInternalPassport internal_passport:identityDocument = PassportElement;

//@description A Telegram Passport element containing the user's address @address Address
passportElementAddress address:address = PassportElement;

//@description A Telegram Passport element containing the user's utility bill @utility_bill Utility bill
passportElementUtilityBill utility_bill:personalDocument = PassportElement;

//@description A Telegram Passport element containing the user's bank statement @bank_statement Bank statement
passportElementBankStatement bank_statement:personalDocument = PassportElement;

//@description A Telegram Passport element containing the user's rental agreement @rental_agreement Rental agreement
passportElementRentalAgreement rental_agreement:personalDocument = PassportElement;

//@description A Telegram Passport element containing the user's passport registration pages @passport_registration Passport registration pages
passportElementPassportRegistration passport_registration:personalDocument = PassportElement;

//@description A Telegram Passport element containing the user's temporary registration @temporary_registration Temporary registration
passportElementTemporaryRegistration temporary_registration:personalDocument = PassportElement;

//@description A Telegram Passport element containing the user's phone number @phone_number Phone number
passportElementPhoneNumber phone_number:string = PassportElement;

//@description A Telegram Passport element containing the user's email address @email_address Email address
passportElementEmailAddress email_address:string = PassportElement;


//@class InputPassportElement @description Contains information about a Telegram Passport element to be saved

//@description A Telegram Passport element to be saved containing the user's personal details @personal_details Personal details of the user
inputPassportElementPersonalDetails personal_details:personalDetails = InputPassportElement;

//@description A Telegram Passport element to be saved containing the user's passport @passport The passport to be saved
inputPassportElementPassport passport:inputIdentityDocument = InputPassportElement;

//@description A Telegram Passport element to be saved containing the user's driver license @driver_license The driver license to be saved
inputPassportElementDriverLicense driver_license:inputIdentityDocument = InputPassportElement;

//@description A Telegram Passport element to be saved containing the user's identity card @identity_card The identity card to be saved
inputPassportElementIdentityCard identity_card:inputIdentityDocument = InputPassportElement;

//@description A Telegram Passport element to be saved containing the user's internal passport @internal_passport The internal passport to be saved
inputPassportElementInternalPassport internal_passport:inputIdentityDocument = InputPassportElement;

//@description A Telegram Passport element to be saved containing the user's address @address The address to be saved
inputPassportElementAddress address:address = InputPassportElement;

//@description A Telegram Passport element to be saved containing the user's utility bill @utility_bill The utility bill to be saved
inputPassportElementUtilityBill utility_bill:inputPersonalDocument = InputPassportElement;

//@description A Telegram Passport element to be saved containing the user's bank statement @bank_statement The bank statement to be saved
inputPassportElementBankStatement bank_statement:inputPersonalDocument = InputPassportElement;

//@description A Telegram Passport element to be saved containing the user's rental agreement @rental_agreement The rental agreement to be saved
inputPassportElementRentalAgreement rental_agreement:inputPersonalDocument = InputPassportElement;

//@description A Telegram Passport element to be saved containing the user's passport registration @passport_registration The passport registration page to be saved
inputPassportElementPassportRegistration passport_registration:inputPersonalDocument = InputPassportElement;

//@description A Telegram Passport element to be saved containing the user's temporary registration @temporary_registration The temporary registration document to be saved
inputPassportElementTemporaryRegistration temporary_registration:inputPersonalDocument = InputPassportElement;

//@description A Telegram Passport element to be saved containing the user's phone number @phone_number The phone number to be saved
inputPassportElementPhoneNumber phone_number:string = InputPassportElement;

//@description A Telegram Passport element to be saved containing the user's email address @email_address The email address to be saved
inputPassportElementEmailAddress email_address:string = InputPassportElement;


//@description Contains information about saved Telegram Passport elements @elements Telegram Passport elements
passportElements elements:vector<PassportElement> = PassportElements;


//@class PassportElementErrorSource @description Contains the description of an error in a Telegram Passport element

//@description The element contains an error in an unspecified place. The error will be considered resolved when new data is added
passportElementErrorSourceUnspecified = PassportElementErrorSource;

//@description One of the data fields contains an error. The error will be considered resolved when the value of the field changes @field_name Field name
passportElementErrorSourceDataField field_name:string = PassportElementErrorSource;

//@description The front side of the document contains an error. The error will be considered resolved when the file with the front side changes
passportElementErrorSourceFrontSide = PassportElementErrorSource;

//@description The reverse side of the document contains an error. The error will be considered resolved when the file with the reverse side changes
passportElementErrorSourceReverseSide = PassportElementErrorSource;

//@description The selfie with the document contains an error. The error will be considered resolved when the file with the selfie changes
passportElementErrorSourceSelfie = PassportElementErrorSource;

//@description One of the files with the translation of the document contains an error. The error will be considered resolved when the file changes
//@file_index Index of a file with the error
passportElementErrorSourceTranslationFile file_index:int32 = PassportElementErrorSource;

//@description The translation of the document contains an error. The error will be considered resolved when the list of translation files changes
passportElementErrorSourceTranslationFiles = PassportElementErrorSource;

//@description The file contains an error. The error will be considered resolved when the file changes @file_index Index of a file with the error
passportElementErrorSourceFile file_index:int32 = PassportElementErrorSource;

//@description The list of attached files contains an error. The error will be considered resolved when the list of files changes
passportElementErrorSourceFiles = PassportElementErrorSource;


//@description Contains the description of an error in a Telegram Passport element
//@type Type of the Telegram Passport element that has the error
//@message Error message
//@source Error source
passportElementError type:PassportElementType message:string source:PassportElementErrorSource = PassportElementError;


//@description Contains information about a Telegram Passport element that was requested by a service
//@type Type of the element
//@is_selfie_required True, if a selfie is required with the identity document
//@is_translation_required True, if a certified English translation is required with the document
//@is_native_name_required True, if personal details must include the user's name in the language of their country of residence
passportSuitableElement type:PassportElementType is_selfie_required:Bool is_translation_required:Bool is_native_name_required:Bool = PassportSuitableElement;

//@description Contains a description of the required Telegram Passport element that was requested by a service
//@suitable_elements List of Telegram Passport elements any of which is enough to provide
passportRequiredElement suitable_elements:vector<passportSuitableElement> = PassportRequiredElement;

//@description Contains information about a Telegram Passport authorization form that was requested
//@id Unique identifier of the authorization form
//@required_elements Telegram Passport elements that must be provided to complete the form
//@privacy_policy_url URL for the privacy policy of the service; may be empty
passportAuthorizationForm id:int32 required_elements:vector<passportRequiredElement> privacy_policy_url:string = PassportAuthorizationForm;

//@description Contains information about Telegram Passport elements and corresponding errors
//@elements Telegram Passport elements
//@errors Errors in the elements that are already available
passportElementsWithErrors elements:vector<PassportElement> errors:vector<passportElementError> = PassportElementsWithErrors;


//@description Contains encrypted Telegram Passport data credentials
//@data The encrypted credentials
//@hash The decrypted data hash
//@secret Secret for data decryption, encrypted with the service's public key
encryptedCredentials data:bytes hash:bytes secret:bytes = EncryptedCredentials;


//@description Contains information about an encrypted Telegram Passport element; for bots only
//@type Type of Telegram Passport element
//@data Encrypted JSON-encoded data about the user
//@front_side The front side of an identity document; may be null if the element isn't an identity document
//@reverse_side The reverse side of an identity document; may be null
//@selfie Selfie with the document; may be null
//@translation List of files containing a certified English translation of the document
//@files List of attached files
//@value Unencrypted data, phone number or email address
//@hash Hash of the entire element
encryptedPassportElement type:PassportElementType data:bytes front_side:datedFile reverse_side:datedFile selfie:datedFile translation:vector<datedFile> files:vector<datedFile> value:string hash:string = EncryptedPassportElement;


//@class InputPassportElementErrorSource @description Contains the description of an error in a Telegram Passport element; for bots only

//@description The element contains an error in an unspecified place. The error will be considered resolved when new data is added @element_hash Current hash of the entire element
inputPassportElementErrorSourceUnspecified element_hash:bytes = InputPassportElementErrorSource;

//@description A data field contains an error. The error is considered resolved when the field's value changes @field_name Field name @data_hash Current data hash
inputPassportElementErrorSourceDataField field_name:string data_hash:bytes = InputPassportElementErrorSource;

//@description The front side of the document contains an error. The error is considered resolved when the file with the front side of the document changes
//@file_hash Current hash of the file containing the front side
inputPassportElementErrorSourceFrontSide file_hash:bytes = InputPassportElementErrorSource;

//@description The reverse side of the document contains an error. The error is considered resolved when the file with the reverse side of the document changes
//@file_hash Current hash of the file containing the reverse side
inputPassportElementErrorSourceReverseSide file_hash:bytes = InputPassportElementErrorSource;

//@description The selfie contains an error. The error is considered resolved when the file with the selfie changes @file_hash Current hash of the file containing the selfie
inputPassportElementErrorSourceSelfie file_hash:bytes = InputPassportElementErrorSource;

//@description One of the files containing the translation of the document contains an error. The error is considered resolved when the file with the translation changes
//@file_hash Current hash of the file containing the translation
inputPassportElementErrorSourceTranslationFile file_hash:bytes = InputPassportElementErrorSource;

//@description The translation of the document contains an error. The error is considered resolved when the list of files changes
//@file_hashes Current hashes of all files with the translation
inputPassportElementErrorSourceTranslationFiles file_hashes:vector<bytes> = InputPassportElementErrorSource;

//@description The file contains an error. The error is considered resolved when the file changes @file_hash Current hash of the file that has the error
inputPassportElementErrorSourceFile file_hash:bytes = InputPassportElementErrorSource;

//@description The list of attached files contains an error. The error is considered resolved when the file list changes @file_hashes Current hashes of all attached files
inputPassportElementErrorSourceFiles file_hashes:vector<bytes> = InputPassportElementErrorSource;


//@description Contains the description of an error in a Telegram Passport element; for bots only
//@type Type of Telegram Passport element that has the error
//@message Error message
//@source Error source
inputPassportElementError type:PassportElementType message:string source:InputPassportElementErrorSource = InputPassportElementError;


//@class PollMedia @description Contains the media in a poll

//@description An animation @animation The animation
pollMediaAnimation animation:animation = PollMedia;

//@description An audio @audio The audio
pollMediaAudio audio:audio = PollMedia;

//@description A document (general file) @document The document
pollMediaDocument document:document = PollMedia;

//@description A link @url URL of the link @link_preview Preview of the link; may be null if unknown
pollMediaLink url:string link_preview:linkPreview = PollMedia;

//@description A location @location The location
pollMediaLocation location:location = PollMedia;

//@description A photo @photo The photo @video The video representing the live photo; may be null if the photo is static
pollMediaPhoto photo:photo video:video = PollMedia;

//@description A sticker @sticker The sticker
pollMediaSticker sticker:sticker = PollMedia;

//@description A venue @venue The venue
pollMediaVenue venue:venue = PollMedia;

//@description A video
//@video The video description
//@alternative_videos Alternative qualities of the video
//@storyboards Available storyboards for the video
//@cover Cover of the video; may be null if none
//@start_timestamp Timestamp from which the video playing must start, in seconds
pollMediaVideo video:video alternative_videos:vector<alternativeVideo> storyboards:vector<videoStoryboard> cover:photo start_timestamp:int32 = PollMedia;


//@class MessageContent @description Contains the content of a message

//@description A text message
//@text Text of the message
//@link_preview A link preview attached to the message; may be null
//@link_preview_options Options that were used for generation of the link preview; may be null if default options were used
messageText text:formattedText link_preview:linkPreview link_preview_options:linkPreviewOptions = MessageContent;

//@description A rich message; the message can have multiple media of the same type, all of which must be shown in the corresponding profile tab @message The rich message
messageRichMessage message:richMessage = MessageContent;

//@description An animation message (GIF-style)
//@animation The animation description
//@caption Animation caption
//@show_caption_above_media True, if the caption must be shown above the animation; otherwise, the caption must be shown below the animation
//@has_spoiler True, if the animation preview must be covered by a spoiler animation
//@is_secret True, if the animation thumbnail must be blurred and the animation must be shown only while tapped
messageAnimation animation:animation caption:formattedText show_caption_above_media:Bool has_spoiler:Bool is_secret:Bool = MessageContent;

//@description An audio message @audio The audio description @caption Audio caption
messageAudio audio:audio caption:formattedText = MessageContent;

//@description A document message (general file) @document The document description @caption Document caption
messageDocument document:document caption:formattedText = MessageContent;

//@description A message with paid media
//@star_count Number of Telegram Stars needed to buy access to the media in the message
//@media Information about the media
//@caption Media caption
//@show_caption_above_media True, if the caption must be shown above the media; otherwise, the caption must be shown below the media
messagePaidMedia star_count:int53 media:vector<PaidMedia> caption:formattedText show_caption_above_media:Bool = MessageContent;

//@description A photo message
//@photo The photo
//@video The video representing the live photo; may be null if the photo is static
//@caption Photo caption
//@show_caption_above_media True, if the caption must be shown above the photo; otherwise, the caption must be shown below the photo
//@has_spoiler True, if the photo preview must be covered by a spoiler animation
//@is_secret True, if the photo must be blurred and must be shown only while tapped
messagePhoto photo:photo video:video caption:formattedText show_caption_above_media:Bool has_spoiler:Bool is_secret:Bool = MessageContent;

//@description A sticker message @sticker The sticker description @is_premium True, if the premium animation of the sticker must be played
messageSticker sticker:sticker is_premium:Bool = MessageContent;

//@description A video message
//@video The video description
//@alternative_videos Alternative qualities of the video
//@storyboards Available storyboards for the video
//@cover Cover of the video; may be null if none
//@start_timestamp Timestamp from which the video playing must start, in seconds
//@caption Video caption
//@show_caption_above_media True, if the caption must be shown above the video; otherwise, the caption must be shown below the video
//@has_spoiler True, if the video preview must be covered by a spoiler animation
//@is_secret True, if the video thumbnail must be blurred and the video must be shown only while tapped
messageVideo video:video alternative_videos:vector<alternativeVideo> storyboards:vector<videoStoryboard> cover:photo start_timestamp:int32 caption:formattedText show_caption_above_media:Bool has_spoiler:Bool is_secret:Bool = MessageContent;

//@description A video note message
//@video_note The video note description
//@is_viewed True, if at least one of the recipients has viewed the video note
//@is_secret True, if the video note thumbnail must be blurred and the video note must be shown only while tapped
messageVideoNote video_note:videoNote is_viewed:Bool is_secret:Bool = MessageContent;

//@description A voice note message
//@voice_note The voice note description
//@caption Voice note caption
//@is_listened True, if at least one of the recipients has listened to the voice note
messageVoiceNote voice_note:voiceNote caption:formattedText is_listened:Bool = MessageContent;

//@description A self-destructed photo message
messageExpiredPhoto = MessageContent;

//@description A self-destructed video message
messageExpiredVideo = MessageContent;

//@description A self-destructed video note message
messageExpiredVideoNote = MessageContent;

//@description A self-destructed voice note message
messageExpiredVoiceNote = MessageContent;

//@description A message with a live location
//@location The current location
//@expires_in Remaining time for which the location can be updated, in seconds. If 0, then the location can't be updated anymore. The update updateMessageContent is not sent when this field changes
messageLiveLocation location:liveLocation expires_in:int32 = MessageContent;

//@description A message with a location @location The location
messageLocation location:location = MessageContent;

//@description A message with information about a venue @venue The venue description
messageVenue venue:venue = MessageContent;

//@description A message with a user contact @contact The contact description
messageContact contact:contact = MessageContent;

//@description A message with an animated emoji @animated_emoji The animated emoji @emoji The corresponding emoji
messageAnimatedEmoji animated_emoji:animatedEmoji emoji:string = MessageContent;

//@description A dice message. The dice value is randomly generated by the server
//@initial_state The animated stickers with the initial dice animation; may be null if unknown. The update updateMessageContent will be sent when the sticker becomes known
//@final_state The animated stickers with the final dice animation; may be null if unknown. The update updateMessageContent will be sent when the sticker becomes known
//@emoji Emoji on which the dice throw animation is based
//@value The dice value. If the value is 0, then the dice don't have a final state yet
//@success_animation_frame_number Number of the frame after which a success animation like a shower of confetti needs to be shown on updateMessageSendSucceeded
messageDice initial_state:DiceStickers final_state:DiceStickers emoji:string value:int32 success_animation_frame_number:int32 = MessageContent;

//@description A message with a game @game The game description
messageGame game:game = MessageContent;

//@description A message with a poll
//@poll Information about the poll
//@param_description Description of the poll
//@media Media attached to the poll; may be null if none.
//-If present, currently, can only be of the types pollMediaAnimation, pollMediaAudio, pollMediaDocument, pollMediaLocation, pollMediaPhoto, pollMediaVenue, or pollMediaVideo
//@can_add_option True, if an option can be added to the poll using addPollOption
messagePoll poll:poll description:formattedText media:PollMedia can_add_option:Bool = MessageContent;

//@description A stake dice message. The dice value is randomly generated by the server
//@initial_state The animated stickers with the initial dice animation; may be null if unknown. The update updateMessageContent will be sent when the sticker becomes known
//@final_state The animated stickers with the final dice animation; may be null if unknown. The update updateMessageContent will be sent when the sticker becomes known
//@value The dice value. If the value is 0, then the dice don't have a final state yet
//@stake_gram_amount The TON Gram amount that was staked, in the smallest units of the currency
//@prize_gram_amount The TON Gram amount that was gained from the roll, in the smallest units of the currency; -1 if the dice don't have a final state yet
messageStakeDice initial_state:DiceStickers final_state:DiceStickers value:int32 stake_gram_amount:int53 prize_gram_amount:int53 = MessageContent;

//@description A message with a forwarded story
//@story_poster_chat_id Identifier of the chat that posted the story
//@story_id Story identifier
//@via_mention True, if the story was automatically forwarded because of a mention of the user
messageStory story_poster_chat_id:int53 story_id:int32 via_mention:Bool = MessageContent;

//@description A message with an HTML widget
//@width Width of the widget; 0 if the widget must occupy the whole width of the message bubble
//@height Height of the widget; 0 if the height of the widget isn't fixed
//@html HTML code of the widget
//@public_data Public data of the widget
//@chat_data Data of the widget that is specific to the chat
//@widget_id Identifier of the shared widget; 0 if the widget isn't shared
//@caption Widget caption
//@show_caption_above_media True, if the caption must be shown above the widget; otherwise, the caption must be shown below the widget
//@is_copy True, if the message is a copy of the widget
//@can_send_queries True, if the widget can send queries to the bot
//@can_send_background_queries True, if the widget can send queries to the bot in the background
messageWidget width:int32 height:int32 html:string public_data:string chat_data:string widget_id:int64 caption:formattedText show_caption_above_media:Bool is_copy:Bool can_send_queries:Bool can_send_background_queries:Bool = MessageContent;

//@description A message with a checklist @list The checklist description
messageChecklist list:checklist = MessageContent;

//@description A message with an invoice from a bot. Use getInternalLink with internalLinkTypeBotStart to share the invoice
//@product_info Information about the product
//@currency Currency for the product price
//@total_amount Product total price in the smallest units of the currency
//@start_parameter Unique invoice bot start_parameter to be passed to getInternalLink
//@is_test True, if the invoice is a test invoice
//@need_shipping_address True, if the shipping address must be specified
//@receipt_message_id The identifier of the message with the receipt, after the product has been purchased
//@paid_media Extended media attached to the invoice; may be null if none
//@paid_media_caption Extended media caption; may be null if none
messageInvoice product_info:productInfo currency:string total_amount:int53 start_parameter:string is_test:Bool need_shipping_address:Bool receipt_message_id:int53 paid_media:PaidMedia paid_media_caption:formattedText = MessageContent;

//@description A message with information about an ended call
//@unique_id Persistent unique call identifier; 0 for calls from other devices, which can't be passed as inputCallFromMessage
//@is_video True, if the call was a video call
//@discard_reason Reason why the call was discarded
//@duration Call duration, in seconds
messageCall unique_id:int64 is_video:Bool discard_reason:CallDiscardReason duration:int32 = MessageContent;

//@description A message with information about a group call not bound to a chat. If the message is incoming, the call isn't active, isn't missed, and has no duration,
//-and getOption("can_accept_calls") is true, then the incoming call screen must be shown to the user. Use getGroupCallParticipants to show current group call participants on the screen.
//-Use joinGroupCall to accept the call or declineGroupCallInvitation to decline it. If the call becomes active or missed, then the call screen must be hidden
//@unique_id Persistent unique group call identifier
//@is_active True, if the call is active, i.e., the called user joined the call
//@was_missed True, if the called user missed or declined the call
//@is_video True, if the call is a video call
//@duration Call duration, in seconds; for left calls only
//@other_participant_ids Identifiers of some other call participants
messageGroupCall unique_id:int64 is_active:Bool was_missed:Bool is_video:Bool duration:int32 other_participant_ids:vector<MessageSender> = MessageContent;

//@description A new video chat was scheduled
//@group_call_id Identifier of the video chat. The video chat can be received through the method getGroupCall
//@start_date Point in time (Unix timestamp) when the group call is expected to be started by an administrator
messageVideoChatScheduled group_call_id:int32 start_date:int32 = MessageContent;

//@description A newly created video chat @group_call_id Identifier of the video chat. The video chat can be received through the method getGroupCall
messageVideoChatStarted group_call_id:int32 = MessageContent;

//@description A message with information about an ended video chat @duration Call duration, in seconds
messageVideoChatEnded duration:int32 = MessageContent;

//@description A message with information about an invitation to a video chat
//@group_call_id Identifier of the video chat. The video chat can be received through the method getGroupCall
//@user_ids Invited user identifiers
messageInviteVideoChatParticipants group_call_id:int32 user_ids:vector<int53> = MessageContent;

//@description A message with information about an added poll option
//@poll_message_id Identifier of the message with the poll; can be an identifier of a deleted message or 0
//@option_id Identifier of the added option in the poll
//@text Text of the option; 1-100 characters; may contain only custom emoji entities
messagePollOptionAdded poll_message_id:int53 option_id:string text:formattedText = MessageContent;

//@description A message with information about a deleted poll option
//@poll_message_id Identifier of the message with the poll; can be an identifier of a deleted message or 0
//@option_id Identifier of the deleted option in the poll
//@text Text of the option; 1-100 characters; may contain only custom emoji entities
messagePollOptionDeleted poll_message_id:int53 option_id:string text:formattedText = MessageContent;

//@description A newly created basic group @title Title of the basic group @member_user_ids User identifiers of members in the basic group
messageBasicGroupChatCreate title:string member_user_ids:vector<int53> = MessageContent;

//@description A newly created supergroup or channel @title Title of the supergroup or channel
messageSupergroupChatCreate title:string = MessageContent;

//@description An updated chat title @title New chat title
messageChatChangeTitle title:string = MessageContent;

//@description An updated chat photo @photo New chat photo
messageChatChangePhoto photo:chatPhoto = MessageContent;

//@description A deleted chat photo
messageChatDeletePhoto = MessageContent;

//@description The owner of the chat has left @new_owner_user_id Identifier of the user who will become the new owner of the chat if the previous owner doesn't return; 0 if none
messageChatOwnerLeft new_owner_user_id:int53 = MessageContent;

//@description The owner of the chat has changed @new_owner_user_id Identifier of the user who is the new owner of the chat
messageChatOwnerChanged new_owner_user_id:int53 = MessageContent;

//@description The chat has_protected_content setting was changed or a request to change it was rejected
//@request_message_id Identifier of the message with the request to change the setting; can be an identifier of a deleted message or 0
//@old_has_protected_content Previous value of the setting
//@new_has_protected_content New value of the setting
messageChatHasProtectedContentToggled request_message_id:int53 old_has_protected_content:Bool new_has_protected_content:Bool = MessageContent;

//@description The chat has_protected_content setting was requested to be disabled @is_expired True, if the request has expired
messageChatHasProtectedContentDisableRequested is_expired:Bool = MessageContent;

//@description New chat members were added @member_user_ids User identifiers of the new members
messageChatAddMembers member_user_ids:vector<int53> = MessageContent;

//@description A new member joined the chat via an invite link
messageChatJoinByLink = MessageContent;

//@description A new member was accepted to the chat by an administrator
messageChatJoinByRequest = MessageContent;

//@description A new member joined the chat from a community @community_id Identifier of the community from which the user joined the chat
messageChatJoinFromCommunity community_id:int53 = MessageContent;

//@description A chat member was deleted @user_id User identifier of the deleted chat member
messageChatDeleteMember user_id:int53 = MessageContent;

//@description The chat was added to a community @community_id Identifier of the community to which the chat was added
messageChatAddedToCommunity community_id:int53 = MessageContent;

//@description The chat was removed from a community
messageChatRemovedFromCommunity = MessageContent;

//@description A basic group was upgraded to a supergroup and was deactivated as a result @supergroup_id Identifier of the supergroup to which the basic group was upgraded
messageChatUpgradeTo supergroup_id:int53 = MessageContent;

//@description A supergroup has been created from a basic group @title Title of the newly created supergroup @basic_group_id The identifier of the original basic group
messageChatUpgradeFrom title:string basic_group_id:int53 = MessageContent;

//@description A message has been pinned @message_id Identifier of the pinned message; can be an identifier of a deleted message or 0
messagePinMessage message_id:int53 = MessageContent;

//@description A screenshot of a message in the chat has been taken
messageScreenshotTaken = MessageContent;

//@description A new background was set in the chat
//@old_background_message_id Identifier of the message with a previously set same background; 0 if none. Can be an identifier of a deleted message
//@background The new background
//@only_for_self True, if the background was set only for self
messageChatSetBackground old_background_message_id:int53 background:chatBackground only_for_self:Bool = MessageContent;

//@description A theme in the chat has been changed @theme New theme for the chat; may be null if the chat theme was reset to the default one
messageChatSetTheme theme:ChatTheme = MessageContent;

//@description The auto-delete or self-destruct timer for messages in the chat has been changed
//@message_auto_delete_time New value of the auto-delete or self-destruct time, in seconds; 0 if disabled
//@from_user_id If not 0, the identifier of the user whose default setting was automatically applied
messageChatSetMessageAutoDeleteTime message_auto_delete_time:int32 from_user_id:int53 = MessageContent;

//@description The chat was boosted by the sender of the message @boost_count Number of times the chat was boosted
messageChatBoost boost_count:int32 = MessageContent;

//@description A forum topic has been created
//@name Name of the topic
//@is_name_implicit True, if the name of the topic wasn't added explicitly
//@icon Icon of the topic
messageForumTopicCreated name:string is_name_implicit:Bool icon:forumTopicIcon = MessageContent;

//@description A forum topic has been edited
//@name If non-empty, the new name of the topic
//@edit_icon_custom_emoji_id True, if icon's custom_emoji_id is changed
//@icon_custom_emoji_id New unique identifier of the custom emoji shown on the topic icon; 0 if none. Must be ignored if edit_icon_custom_emoji_id is false
messageForumTopicEdited name:string edit_icon_custom_emoji_id:Bool icon_custom_emoji_id:int64 = MessageContent;

//@description A forum topic has been closed or opened @is_closed True, if the topic was closed; otherwise, the topic was reopened
messageForumTopicIsClosedToggled is_closed:Bool = MessageContent;

//@description The General forum topic has been hidden or unhidden @is_hidden True, if the topic was hidden; otherwise, the topic was unhidden
messageForumTopicIsHiddenToggled is_hidden:Bool = MessageContent;

//@description A profile photo was suggested to a user in a private chat
//@photo The suggested chat photo. Use the method setProfilePhoto with inputChatPhotoPrevious to apply the photo
messageSuggestProfilePhoto photo:chatPhoto = MessageContent;

//@description A birthdate was suggested to be set @birthdate The suggested birthdate. Use the method setBirthdate to apply the birthdate
messageSuggestBirthdate birthdate:birthdate = MessageContent;

//@description A non-standard action has happened in the chat @text Message text to be shown in the chat
messageCustomServiceAction text:string = MessageContent;

//@description A new high score was achieved in a game
//@game_message_id Identifier of the message with the game; can be an identifier of a deleted message
//@game_id Identifier of the game; may be different from the games presented in the message with the game
//@score New score
messageGameScore game_message_id:int53 game_id:int64 score:int32 = MessageContent;

//@description A bot managed by another bot was created by the user
//@bot_user_id User identifier of the created bot
//@manager_bot_user_id Identifier of the bot that will manage the new bot
messageManagedBotCreated bot_user_id:int53 manager_bot_user_id:int53 = MessageContent;

//@description A user was invited to the private chat with a bot by the owner of the bot
//@inviter_user_id Identifier of the user who sent the invitation
messageBotInvite inviter_user_id:int53 = MessageContent;

//@description A payment has been sent to a bot or a business account
//@invoice_chat_id Identifier of the chat containing the corresponding invoice message
//@invoice_message_id Identifier of the message with the corresponding invoice; may be 0 or an identifier of a deleted message
//@currency Currency for the price of the product
//@total_amount Total price for the product, in the smallest units of the currency
//@subscription_until_date Point in time (Unix timestamp) when the subscription will expire; 0 if unknown or the payment isn't recurring
//@is_recurring True, if this is a recurring payment
//@is_first_recurring True, if this is the first recurring payment
//@invoice_name Name of the invoice; may be empty if unknown
messagePaymentSuccessful invoice_chat_id:int53 invoice_message_id:int53 currency:string total_amount:int53 subscription_until_date:int32 is_recurring:Bool is_first_recurring:Bool invoice_name:string = MessageContent;

//@description A payment has been received by the bot or the business account
//@currency Currency for the price of the product
//@total_amount Total price for the product, in the smallest units of the currency
//@subscription_until_date Point in time (Unix timestamp) when the subscription will expire; 0 if unknown or the payment isn't recurring
//@is_recurring True, if this is a recurring payment
//@is_first_recurring True, if this is the first recurring payment
//@invoice_payload Invoice payload
//@shipping_option_id Identifier of the shipping option chosen by the user; may be empty if not applicable; for bots only
//@order_info Information about the order; may be null; for bots only
//@telegram_payment_charge_id Telegram payment identifier
//@provider_payment_charge_id Provider payment identifier
messagePaymentSuccessfulBot currency:string total_amount:int53 subscription_until_date:int32 is_recurring:Bool is_first_recurring:Bool invoice_payload:bytes shipping_option_id:string order_info:orderInfo telegram_payment_charge_id:string provider_payment_charge_id:string = MessageContent;

//@description A payment has been refunded
//@owner_id Identifier of the previous owner of the Telegram Stars that refunds them
//@currency Currency for the price of the product
//@total_amount Total price for the product, in the smallest units of the currency
//@invoice_payload Invoice payload; only for bots
//@telegram_payment_charge_id Telegram payment identifier
//@provider_payment_charge_id Provider payment identifier
messagePaymentRefunded owner_id:MessageSender currency:string total_amount:int53 invoice_payload:bytes telegram_payment_charge_id:string provider_payment_charge_id:string = MessageContent;

//@description Telegram Premium was gifted to a user
//@gifter_user_id The identifier of a user who gifted Telegram Premium; 0 if the gift was anonymous or is outgoing
//@receiver_user_id The identifier of a user who received Telegram Premium; 0 if the gift is incoming
//@text Message added to the gifted Telegram Premium by the sender
//@currency Currency for the paid amount
//@amount The paid amount, in the smallest units of the currency
//@cryptocurrency Cryptocurrency used to pay for the gift; may be empty if none
//@cryptocurrency_amount The paid amount, in the smallest units of the cryptocurrency; 0 if none
//@month_count Number of months the Telegram Premium subscription will be active after code activation; 0 if the number of months isn't an integer
//@day_count Number of days the Telegram Premium subscription will be active
//@sticker A sticker to be shown in the message; may be null if unknown
messageGiftedPremium gifter_user_id:int53 receiver_user_id:int53 text:formattedText currency:string amount:int53 cryptocurrency:string cryptocurrency_amount:int64 month_count:int32 day_count:int32 sticker:sticker = MessageContent;

//@description A Telegram Premium gift code was created for the user
//@creator_id Identifier of a chat or a user who created the gift code; may be null if unknown
//@text Message added to the gift
//@is_from_giveaway True, if the gift code was created for a giveaway
//@is_unclaimed True, if the winner for the corresponding Telegram Premium subscription wasn't chosen
//@currency Currency for the paid amount; empty if unknown
//@amount The paid amount, in the smallest units of the currency; 0 if unknown
//@cryptocurrency Cryptocurrency used to pay for the gift; may be empty if none or unknown
//@cryptocurrency_amount The paid amount, in the smallest units of the cryptocurrency; 0 if unknown
//@month_count Number of months the Telegram Premium subscription will be active after code activation; 0 if the number of months isn't an integer
//@day_count Number of days the Telegram Premium subscription will be active after code activation
//@sticker A sticker to be shown in the message; may be null if unknown
//@code The gift code
messagePremiumGiftCode creator_id:MessageSender text:formattedText is_from_giveaway:Bool is_unclaimed:Bool currency:string amount:int53 cryptocurrency:string cryptocurrency_amount:int64 month_count:int32 day_count:int32 sticker:sticker code:string = MessageContent;

//@description A giveaway was created for the chat.
//-Use telegramPaymentPurposePremiumGiveaway, storePaymentPurposePremiumGiveaway, telegramPaymentPurposeStarGiveaway, or storePaymentPurposeStarGiveaway to create a giveaway
//@star_count Number of Telegram Stars that will be shared by winners of the giveaway; 0 for Telegram Premium giveaways
messageGiveawayCreated star_count:int53 = MessageContent;

//@description A giveaway
//@parameters Giveaway parameters
//@winner_count Number of users who will receive Telegram Premium subscription gift codes
//@prize Prize of the giveaway
//@sticker A sticker to be shown in the message; may be null if unknown
messageGiveaway parameters:giveawayParameters winner_count:int32 prize:GiveawayPrize sticker:sticker = MessageContent;

//@description A giveaway without public winners has been completed for the chat
//@giveaway_message_id Identifier of the message with the giveaway; may be 0 or an identifier of a deleted message
//@winner_count Number of winners in the giveaway
//@is_star_giveaway True, if the giveaway is a Telegram Star giveaway
//@unclaimed_prize_count Number of undistributed prizes; for Telegram Premium giveaways only
messageGiveawayCompleted giveaway_message_id:int53 winner_count:int32 is_star_giveaway:Bool unclaimed_prize_count:int32 = MessageContent;

//@description A giveaway with public winners has been completed for the chat
//@boosted_chat_id Identifier of the supergroup or channel chat that was automatically boosted by the winners of the giveaway
//@giveaway_message_id Identifier of the message with the giveaway in the boosted chat
//@additional_chat_count Number of other chats that participated in the giveaway
//@actual_winners_selection_date Point in time (Unix timestamp) when the winners were selected. May be later than the winners selection date specified in the parameters of the giveaway
//@only_new_members True, if only new members of the chats were eligible for the giveaway
//@was_refunded True, if the giveaway was canceled and was fully refunded
//@prize Prize of the giveaway
//@prize_description Additional description of the giveaway prize
//@winner_count Total number of winners in the giveaway
//@winner_user_ids Up to 100 user identifiers of the winners of the giveaway
//@unclaimed_prize_count Number of undistributed prizes; for Telegram Premium giveaways only
messageGiveawayWinners boosted_chat_id:int53 giveaway_message_id:int53 additional_chat_count:int32 actual_winners_selection_date:int32 only_new_members:Bool was_refunded:Bool prize:GiveawayPrize prize_description:string winner_count:int32 winner_user_ids:vector<int53> unclaimed_prize_count:int32 = MessageContent;

//@description Telegram Stars were gifted to a user
//@gifter_user_id The identifier of a user who gifted Telegram Stars; 0 if the gift was anonymous or is outgoing
//@receiver_user_id The identifier of a user who received Telegram Stars; 0 if the gift is incoming
//@currency Currency for the paid amount
//@amount The paid amount, in the smallest units of the currency
//@cryptocurrency Cryptocurrency used to pay for the gift; may be empty if none
//@cryptocurrency_amount The paid amount, in the smallest units of the cryptocurrency; 0 if none
//@star_count Number of Telegram Stars that were gifted
//@transaction_id Identifier of the transaction for Telegram Stars purchase; for the receiver only
//@sticker A sticker to be shown in the message; may be null if unknown
messageGiftedStars gifter_user_id:int53 receiver_user_id:int53 currency:string amount:int53 cryptocurrency:string cryptocurrency_amount:int64 star_count:int53 transaction_id:string sticker:sticker = MessageContent;

//@description TON Grams were gifted to a user
//@gifter_user_id The identifier of a user who gifted Grams; 0 if the gift was anonymous or is outgoing
//@receiver_user_id The identifier of a user who received Grams; 0 if the gift is incoming
//@gram_amount The received amount, in the smallest units of TON Grams
//@transaction_id Identifier of the transaction for Gram credit; for the receiver only
//@sticker A sticker to be shown in the message; may be null if unknown
messageGiftedGrams gifter_user_id:int53 receiver_user_id:int53 gram_amount:int53 transaction_id:string sticker:sticker = MessageContent;

//@description Telegram Stars were received by the current user from a giveaway
//@star_count Number of Telegram Stars that were received
//@transaction_id Identifier of the transaction for Telegram Stars credit
//@boosted_chat_id Identifier of the supergroup or channel chat that was automatically boosted by the winners of the giveaway
//@giveaway_message_id Identifier of the message with the giveaway in the boosted chat; may be 0 or an identifier of a deleted message
//@is_unclaimed True, if the corresponding winner wasn't chosen and the Telegram Stars were received by the owner of the boosted chat
//@sticker A sticker to be shown in the message; may be null if unknown
messageGiveawayPrizeStars star_count:int53 transaction_id:string boosted_chat_id:int53 giveaway_message_id:int53 is_unclaimed:Bool sticker:sticker = MessageContent;

//@description Represents a transfer with the TON wallet of the current user
//@sender_user_id Sender of the transfer; 0 if unknown
//@transaction_id Unique identifier of the transaction; may be empty if the transfer isn't sent yet. Use getTonWalletTransaction to get additional information about the transaction
//@peer_address Address on the TON blockchain of the transaction peer
//@amount The received amount, in the smallest units of TON Grams; negative for outgoing transactions
//@comment Comment added to the transaction
//@is_comment_encrypted True, if the comment is encrypted and must be decrypted using the receiver's or sender's private key
//@on_ramp_provider_name Name of the on-ramp provider if the transfer is an on-ramp deposit; empty otherwise
messageTonWalletTransfer sender_user_id:int53 transaction_id:string peer_address:string amount:int64 comment:string is_comment_encrypted:Bool on_ramp_provider_name:string = MessageContent;

//@description A request from a dApp was received through TON Connect
//@session_id Unique identifier of the TON Connect session
//@state State of the request
//@dapp_name Name of the dApp; may be empty if unknown
//@topic Topic of the request; may be empty if none
//@trace_id Identifier to trace the request; may be empty if none
messageTonConnectRequest session_id:int64 state:TonConnectRequestState dapp_name:string topic:string trace_id:string = MessageContent;

//@description A regular gift was received or sent by the current user, or the current user was notified about a channel gift
//@gift The gift
//@sender_id Sender of the gift; may be null for outgoing messages about prepaid upgrade of gifts from unknown users
//@receiver_id Receiver of the gift
//@received_gift_id Unique identifier of the received gift for the current user; only for the receiver of the gift
//@text Message added to the gift
//@unique_gift_number Unique number of the gift among gifts upgraded from the same gift after upgrade; 0 if yet unassigned
//@sell_star_count Number of Telegram Stars that can be claimed by the receiver instead of the regular gift within getOption("gift_sell_period") seconds from its sending;
//-0 if the gift can't be sold by the receiver
//@prepaid_upgrade_star_count Number of Telegram Stars that were paid by the sender for the ability to upgrade the gift
//@is_upgrade_separate True, if the upgrade was bought after the gift was sent. In this case, the prepaid upgrade cost must not be added to the gift cost
//@is_from_auction True, if the message is a notification about a gift won at an auction
//@is_private True, if the sender and gift text are shown only to the gift receiver; otherwise, everyone will be able to see them
//@is_saved True, if the gift is displayed on the user's or the channel's profile page; only for the receiver of the gift
//@is_prepaid_upgrade True, if the message is about prepaid upgrade of the gift by another user
//@can_be_upgraded True, if the gift can be upgraded to a unique gift; only for the receiver of the gift
//@can_be_deleted True, if the gift can be deleted using deleteGift; only for the receiver of the gift
//@was_converted True, if the gift was converted to Telegram Stars; only for the receiver of the gift
//@was_upgraded True, if the gift was upgraded to a unique gift
//@was_refunded True, if the gift was refunded and isn't available anymore
//@upgraded_received_gift_id Identifier of the corresponding upgraded gift; may be empty if unknown. Use getReceivedGift to get information about the gift
//@prepaid_upgrade_hash If non-empty, then the user can pay for an upgrade of the gift using buyGiftUpgrade
messageGift gift:gift sender_id:MessageSender receiver_id:MessageSender received_gift_id:string text:formattedText unique_gift_number:int32 sell_star_count:int53 prepaid_upgrade_star_count:int53 is_upgrade_separate:Bool is_from_auction:Bool is_private:Bool is_saved:Bool is_prepaid_upgrade:Bool can_be_upgraded:Bool can_be_deleted:Bool was_converted:Bool was_upgraded:Bool was_refunded:Bool upgraded_received_gift_id:string prepaid_upgrade_hash:string = MessageContent;

//@description An upgraded gift was received or sent by the current user, or the current user was notified about a channel gift
//@gift The gift
//@sender_id Sender of the gift; may be null for anonymous gifts
//@receiver_id Receiver of the gift
//@origin Origin of the upgraded gift
//@received_gift_id Unique identifier of the received gift for the current user; only for the receiver of the gift
//@text Message added to the gift
//@is_private True, if the sender and gift text are shown only to the gift receiver; otherwise, everyone will be able to see them
//@is_saved True, if the gift is displayed on the user's or the channel's profile page; only for the receiver of the gift
//@can_be_transferred True, if the gift can be transferred to another owner; only for the receiver of the gift
//@was_transferred True, if the gift has already been transferred to another owner; only for the receiver of the gift
//@transfer_star_count Number of Telegram Stars that must be paid to transfer the upgraded gift; only for the receiver of the gift
//@drop_original_details_star_count Number of Telegram Stars that must be paid to drop the original details of the upgraded gift; 0 if not available; only for the receiver of the gift
//@next_transfer_date Point in time (Unix timestamp) when the gift can be transferred to another owner; can be in the past;
//-0 if the gift can be transferred immediately or transfer isn't possible; only for the receiver of the gift
//@next_resale_date Point in time (Unix timestamp) when the gift can be resold to another user; can be in the past; 0 if the gift can't be resold; only for the receiver of the gift
//@mint_date Point in time (Unix timestamp) when the gift can be minted as an NFT; can be in the past; 0 if the gift can't be minted; only for the receiver of the gift
//@craft_date Point in time (Unix timestamp) when the gift can be used to craft another gift; can be in the past; only for the receiver of the gift
messageUpgradedGift gift:upgradedGift sender_id:MessageSender receiver_id:MessageSender origin:UpgradedGiftOrigin received_gift_id:string text:formattedText is_private:Bool is_saved:Bool can_be_transferred:Bool was_transferred:Bool transfer_star_count:int53 drop_original_details_star_count:int53 next_transfer_date:int32 next_resale_date:int32 mint_date:int32 craft_date:int32 = MessageContent;

//@description A gift whose purchase, upgrade, or transfer was refunded
//@gift The gift
//@sender_id Sender of the gift
//@receiver_id Receiver of the gift
//@origin Origin of the upgraded gift
messageRefundedUpgradedGift gift:gift sender_id:MessageSender receiver_id:MessageSender origin:UpgradedGiftOrigin = MessageContent;

//@description An offer to purchase an upgraded gift was sent or received
//@gift The gift
//@state State of the offer
//@price The proposed price
//@expiration_date Point in time (Unix timestamp) when the offer will expire or has expired
messageUpgradedGiftPurchaseOffer gift:upgradedGift state:GiftPurchaseOfferState price:GiftResalePrice expiration_date:int32 = MessageContent;

//@description An offer to purchase a gift was rejected or expired
//@gift The gift
//@price The proposed price
//@offer_message_id Identifier of the message with the purchase offer that was rejected or expired; may be 0 or an identifier of a deleted message
//@was_expired True, if the offer has expired; otherwise, the offer was explicitly rejected
messageUpgradedGiftPurchaseOfferRejected gift:upgradedGift price:GiftResalePrice offer_message_id:int53 was_expired:Bool = MessageContent;

//@description An on-chain offer to purchase an upgraded gift was sent or received
//@gift The gift
//@is_buyer True, if the offer was sent by the current user; otherwise, the offer was received by the current user as the owner of the gift
//@state State of the offer
//@offer_address Address of the smart contract of the offer on the TON blockchain; can be used to match TON wallet transactions related to the offer
//@gram_amount The price offered for the gift, in the smallest units of TON Grams; the owner of the gift receives the full price if the offer is accepted
//@fee_basis_points The fee paid by the buyer in addition to the price, in basis points; 1 basis point is 0.01%
//@expiration_date Point in time (Unix timestamp) when the offer will expire or has expired
//@offer_message_id Identifier of the message with the offer if this message was received after the offer has ended; otherwise, 0. May be an identifier of a deleted message
messageUpgradedGiftOnChainPurchaseOffer gift:upgradedGift is_buyer:Bool state:GiftOnChainPurchaseOfferState offer_address:string gram_amount:int64 fee_basis_points:int32 expiration_date:int32 offer_message_id:int53 = MessageContent;

//@description Paid messages were refunded @message_count The number of refunded messages @star_count The number of refunded Telegram Stars
messagePaidMessagesRefunded message_count:int32 star_count:int53 = MessageContent;

//@description A price for paid messages was changed in the supergroup chat
//@paid_message_star_count The new number of Telegram Stars that must be paid by non-administrator users of the supergroup chat for each sent message
messagePaidMessagePriceChanged paid_message_star_count:int53 = MessageContent;

//@description A price for direct messages was changed in the channel chat
//@is_enabled True, if the direct messages group was enabled for the channel; false otherwise
//@paid_message_star_count The new number of Telegram Stars that must be paid by non-administrator users of the channel chat for each message sent to the direct messages group;
//-0 if the direct messages group was disabled or the messages are free
messageDirectMessagePriceChanged is_enabled:Bool paid_message_star_count:int53 = MessageContent;

//@description The sender of the message used the other user's link that allows sending unpaid messages to them
messageUnpaidMessagesAllowedByLink = MessageContent;

//@description Some tasks from a checklist were marked as done or not done
//@checklist_message_id Identifier of the message with the checklist; may be 0 or an identifier of a deleted message
//@marked_as_done_task_ids Identifiers of tasks that were marked as done
//@marked_as_not_done_task_ids Identifiers of tasks that were marked as not done
messageChecklistTasksDone checklist_message_id:int53 marked_as_done_task_ids:vector<int32> marked_as_not_done_task_ids:vector<int32> = MessageContent;

//@description Some tasks were added to a checklist
//@checklist_message_id Identifier of the message with the checklist; may be 0 or an identifier of a deleted message
//@tasks List of tasks added to the checklist
messageChecklistTasksAdded checklist_message_id:int53 tasks:vector<checklistTask> = MessageContent;

//@description Approval of the suggested post has failed because the user who proposed the post didn't have enough funds
//@suggested_post_message_id Identifier of the message with the suggested post; may be 0 or an identifier of a deleted message
//@price Price of the suggested post
messageSuggestedPostApprovalFailed suggested_post_message_id:int53 price:SuggestedPostPrice = MessageContent;

//@description A suggested post was approved
//@suggested_post_message_id Identifier of the message with the suggested post; may be 0 or an identifier of a deleted message
//@price Price of the suggested post; may be null if the post is non-paid
//@send_date Point in time (Unix timestamp) when the post is expected to be published
messageSuggestedPostApproved suggested_post_message_id:int53 price:SuggestedPostPrice send_date:int32 = MessageContent;

//@description A suggested post was declined
//@suggested_post_message_id Identifier of the message with the suggested post; may be 0 or an identifier of a deleted message
//@comment Comment added by an administrator of the channel when the post was declined
messageSuggestedPostDeclined suggested_post_message_id:int53 comment:string = MessageContent;

//@description A suggested post was published for getOption("suggested_post_lifetime_min") seconds and payment for the post was received
//@suggested_post_message_id Identifier of the message with the suggested post; may be 0 or an identifier of a deleted message
//@star_amount The amount of received Telegram Stars
//@gram_amount The received amount, in the smallest units of TON Grams
messageSuggestedPostPaid suggested_post_message_id:int53 star_amount:starAmount gram_amount:int53 = MessageContent;

//@description A suggested post was refunded
//@suggested_post_message_id Identifier of the message with the suggested post; may be 0 or an identifier of a deleted message
//@reason Reason for the refund
messageSuggestedPostRefunded suggested_post_message_id:int53 reason:SuggestedPostRefundReason = MessageContent;

//@description A contact has registered with Telegram
messageContactRegistered = MessageContent;

//@description The current user shared users who were requested by the bot @users The shared users @button_id Identifier of the keyboard button with the request
messageUsersShared users:vector<sharedUser> button_id:int32 = MessageContent;

//@description The current user shared a chat that was requested by the bot @chat The shared chat @button_id Identifier of the keyboard button with the request
messageChatShared chat:sharedChat button_id:int32 = MessageContent;

//@description The user allowed the bot to send messages @reason The reason why the bot was allowed to write messages
messageBotWriteAccessAllowed reason:BotWriteAccessAllowReason = MessageContent;

//@description Data from a Web App has been sent to a bot @button_text Text of the keyboardButtonTypeWebApp button that opened the Web App
messageWebAppDataSent button_text:string = MessageContent;

//@description Data from a Web App has been received; for bots only @button_text Text of the keyboardButtonTypeWebApp button that opened the Web App @data The data
messageWebAppDataReceived button_text:string data:string = MessageContent;

//@description Telegram Passport data has been sent to a bot @types List of Telegram Passport element types sent
messagePassportDataSent types:vector<PassportElementType> = MessageContent;

//@description Telegram Passport data has been received; for bots only @elements List of received Telegram Passport elements @credentials Encrypted data credentials
messagePassportDataReceived elements:vector<encryptedPassportElement> credentials:encryptedCredentials = MessageContent;

//@description A user in the chat came within the proximity alert range
//@traveler_id The identifier of a user or chat that triggered the proximity alert
//@watcher_id The identifier of a user or chat that subscribed to the proximity alert
//@distance The distance between the users
messageProximityAlertTriggered traveler_id:MessageSender watcher_id:MessageSender distance:int32 = MessageContent;

//@description Message content that is not supported in the current TDLib version
messageUnsupported = MessageContent;


//@class DateTimePartPrecision @description Describes precision with which to show a date or a time

//@description Don't show the date or time
dateTimePartPrecisionNone = DateTimePartPrecision;

//@description Show the date or time in a short way (17.03.22 or 22:45)
dateTimePartPrecisionShort = DateTimePartPrecision;

//@description Show the date or time in a long way (March 17, 2022 or 22:45:00)
dateTimePartPrecisionLong = DateTimePartPrecision;


//@class DateTimeFormattingType @description Describes date and time formatting

//@description The time must be shown relative to the current time ([in ] X seconds, minutes, hours, days, months, years [ago])
dateTimeFormattingTypeRelative = DateTimeFormattingType;

//@description The date and time must be shown as absolute timestamps
//@time_precision The precision with which hours, minutes and seconds are shown
//@date_precision The precision with which the date is shown
//@show_day_of_week True, if the day of the week must be shown
dateTimeFormattingTypeAbsolute time_precision:DateTimePartPrecision date_precision:DateTimePartPrecision show_day_of_week:Bool = DateTimeFormattingType;


//@class TextEntityType @description Represents a part of the text that must be formatted differently

//@description A mention of a user, a supergroup, or a channel by their username
textEntityTypeMention = TextEntityType;

//@description A hashtag text, beginning with "#" and optionally containing a chat username at the end
textEntityTypeHashtag = TextEntityType;

//@description A cashtag text, beginning with "$", consisting of capital English letters (e.g., "$USD"), and optionally containing a chat username at the end
textEntityTypeCashtag = TextEntityType;

//@description A bot command, beginning with "/"
textEntityTypeBotCommand = TextEntityType;

//@description An HTTP URL
textEntityTypeUrl = TextEntityType;

//@description An email address
textEntityTypeEmailAddress = TextEntityType;

//@description A phone number
textEntityTypePhoneNumber = TextEntityType;

//@description A bank card number. The getBankCardInfo method can be used to get information about the bank card
textEntityTypeBankCardNumber = TextEntityType;

//@description An address on the TON blockchain
textEntityTypeTonAddress = TextEntityType;

//@description A bold text
textEntityTypeBold = TextEntityType;

//@description An italic text
textEntityTypeItalic = TextEntityType;

//@description An underlined text
textEntityTypeUnderline = TextEntityType;

//@description A strikethrough text
textEntityTypeStrikethrough = TextEntityType;

//@description A spoiler text
textEntityTypeSpoiler = TextEntityType;

//@description Text that must be formatted as if inside a code HTML tag
textEntityTypeCode = TextEntityType;

//@description Text that must be formatted as if inside a pre HTML tag
textEntityTypePre = TextEntityType;

//@description Text that must be formatted as if inside pre and code HTML tags @language Programming language of the code; as defined by the sender
textEntityTypePreCode language:string = TextEntityType;

//@description Text that must be formatted as if inside a blockquote HTML tag; not supported in secret chats
textEntityTypeBlockQuote = TextEntityType;

//@description Text that must be formatted as if inside a blockquote HTML tag and collapsed by default to 3 lines with the ability to show the full text; not supported in secret chats
textEntityTypeExpandableBlockQuote = TextEntityType;

//@description A text description shown instead of a raw URL @url HTTP or tg:// URL to be opened when the link is clicked
textEntityTypeTextUrl url:string = TextEntityType;

//@description A text shown instead of a raw mention of the user (e.g., when the user has no username) @user_id Identifier of the mentioned user
textEntityTypeMentionName user_id:int53 = TextEntityType;

//@description A custom emoji. The text behind a custom emoji must be an emoji. Only premium users can use premium custom emoji
//@custom_emoji_id Unique identifier of the custom emoji
textEntityTypeCustomEmoji custom_emoji_id:int64 = TextEntityType;

//@description A media timestamp
//@media_timestamp Timestamp from which a video/audio/video note/voice note/story playing must start, in seconds.
//-The media can be in the content or the link preview of the current message, or in the same places in the replied-to message
textEntityTypeMediaTimestamp media_timestamp:int32 = TextEntityType;

//@description A date and time
//@unix_time Point in time (Unix timestamp) representing the date and time
//@formatting_type Date and time formatting type; may be null if none and the original text must not be changed
textEntityTypeDateTime unix_time:int32 formatting_type:DateTimeFormattingType = TextEntityType;


//@class DiffEntityType @description Represents a change of a text

//@description Addition of some text
diffEntityTypeInsert = DiffEntityType;

//@description Change of some text @old_text The old text
diffEntityTypeReplace old_text:string = DiffEntityType;

//@description Removal of some text
diffEntityTypeDelete = DiffEntityType;


//@description A thumbnail to be sent along with a file; must be in JPEG or WEBP format for stickers, and less than 200 KB in size
//@thumbnail Thumbnail file to send. Sending thumbnails by inputFileId or inputFileRemote is currently not supported
//@width Thumbnail width; usually shouldn't exceed 320. Use 0 if unknown
//@height Thumbnail height; usually shouldn't exceed 320. Use 0 if unknown
inputThumbnail thumbnail:InputFile width:int32 height:int32 = InputThumbnail;


//@description An animation to be sent
//@animation Animation file to be sent
//@thumbnail Animation thumbnail; pass null to skip thumbnail uploading
//@added_sticker_file_ids File identifiers of the stickers added to the animation, if applicable
//@duration Duration of the animation, in seconds; may be replaced by the server
//@width Width of the animation; may be replaced by the server
//@height Height of the animation; may be replaced by the server
inputAnimation animation:InputFile thumbnail:inputThumbnail added_sticker_file_ids:vector<int32> duration:int32 width:int32 height:int32 = InputAnimation;

//@description An audio to be sent
//@audio Audio file to be sent
//@album_cover_thumbnail Thumbnail of the cover for the album; pass null to skip thumbnail uploading
//@duration Duration of the audio, in seconds; may be replaced by the server
//@title Title of the audio; 0-64 characters; may be replaced by the server
//@performer Performer of the audio; 0-64 characters; may be replaced by the server
inputAudio audio:InputFile album_cover_thumbnail:inputThumbnail duration:int32 title:string performer:string = InputAudio;

//@description A document (general file) to be sent
//@document File to be sent
//@thumbnail Document thumbnail; pass null to skip thumbnail uploading
//@disable_content_type_detection Pass true to disable automatic file type detection and send the document as a file. Always true for files sent to secret chats
inputDocument document:InputFile thumbnail:inputThumbnail disable_content_type_detection:Bool = InputDocument;

//@description A photo to be sent
//@photo Photo to be sent. The photo must be at most 10 MB in size. The photo's width and height must not exceed 10000 in total. Width and height ratio must be at most 20
//@thumbnail Photo thumbnail; pass null to skip thumbnail uploading. The thumbnail is sent to the other party only in secret chats
//@video Video of the live photo; not supported in secret chats; pass null if the photo isn't a live photo
//@added_sticker_file_ids File identifiers of the stickers added to the photo, if applicable
//@width Photo width; may be replaced by the server
//@height Photo height; may be replaced by the server
inputPhoto photo:InputFile thumbnail:inputThumbnail video:InputFile added_sticker_file_ids:vector<int32> width:int32 height:int32 = InputPhoto;

//@description A sticker to be sent
//@sticker Sticker to be sent
//@thumbnail Sticker thumbnail; pass null to skip thumbnail uploading
//@width Sticker width
//@height Sticker height
inputSticker sticker:InputFile thumbnail:inputThumbnail width:int32 height:int32 = InputSticker;

//@description A video to be sent
//@video Video file to be sent. The video is expected to be re-encoded to MPEG4 format with H.264 codec by the sender
//@thumbnail Video thumbnail; pass null to skip thumbnail uploading
//@cover Cover of the video; pass null to skip cover uploading; not supported in secret chats and for self-destructing messages
//@start_timestamp Timestamp from which the video playing must start, in seconds
//@added_sticker_file_ids File identifiers of the stickers added to the video, if applicable
//@duration Duration of the video, in seconds
//@width Video width
//@height Video height
//@supports_streaming True, if the video is expected to be streamed
inputVideo video:InputFile thumbnail:inputThumbnail cover:InputFile start_timestamp:int32 added_sticker_file_ids:vector<int32> duration:int32 width:int32 height:int32 supports_streaming:Bool = InputVideo;

//@description A video note to be sent
//@video_note Video note file to be sent. The video is expected to be encoded to MPEG4 format with H.264 codec and have no data outside of the visible circle
//@thumbnail Video thumbnail; may be null if empty; pass null to skip thumbnail uploading
//@duration Duration of the video, in seconds; 0-60
//@length Video width and height; must be positive and not greater than 640
inputVideoNote video_note:InputFile thumbnail:inputThumbnail duration:int32 length:int32 = InputVideoNote;

//@description A voice note to be sent
//@voice_note Voice note file to be sent.
//-The voice note must be encoded with the Opus codec and stored inside an OGG container with a single audio channel, or be in MP3 or M4A format as regular audio
//@duration Duration of the voice note, in seconds
//@waveform Waveform representation of the voice note in 5-bit format
inputVoiceNote voice_note:InputFile duration:int32 waveform:bytes = InputVoiceNote;


//@class InputPaidMediaType @description Describes type of paid media to send

//@description The media is a photo. The photo must be at most 10 MB in size. The photo's width and height must not exceed 10000 in total. Width and height ratio must be at most 20
//@video Video of the live photo; pass null if the photo isn't a live photo
inputPaidMediaTypePhoto video:InputFile = InputPaidMediaType;

//@description The media is a video
//@cover Cover of the video; pass null to skip cover uploading
//@start_timestamp Timestamp from which the video playing must start, in seconds
//@duration Duration of the video, in seconds
//@supports_streaming True, if the video is expected to be streamed
inputPaidMediaTypeVideo cover:InputFile start_timestamp:int32 duration:int32 supports_streaming:Bool = InputPaidMediaType;


//@description Describes paid media to be sent
//@type Type of the media
//@media Photo or video to be sent
//@thumbnail Media thumbnail; pass null to skip thumbnail uploading
//@added_sticker_file_ids File identifiers of the stickers added to the media, if applicable
//@width Media width
//@height Media height
inputPaidMedia type:InputPaidMediaType media:InputFile thumbnail:inputThumbnail added_sticker_file_ids:vector<int32> width:int32 height:int32 = InputPaidMedia;


//@class MessageSchedulingState @description Contains information about the time when a scheduled message will be sent

//@description The message will be sent at the specified date
//@send_date Point in time (Unix timestamp) when the message will be sent. The date must be within 367 days in the future
//@repeat_period Period after which the message will be sent again; in seconds; 0 if never; for Telegram Premium users only;
//-may be non-zero only in sendMessage and forwardMessages with one message requests;
//-must be one of 0, 86400, 7 * 86400, 14 * 86400, 30 * 86400, 91 * 86400, 182 * 86400, 365 * 86400, or additionally 60 or 300 in the Test DC
messageSchedulingStateSendAtDate send_date:int32 repeat_period:int32 = MessageSchedulingState;

//@description The message will be sent when the other user is online. Applicable to private chats only and when the exact online status of the other user is known
messageSchedulingStateSendWhenOnline = MessageSchedulingState;

//@description The message will be sent when the video in the message is converted and optimized; can be used only by the server
//@send_date Approximate point in time (Unix timestamp) when the message is expected to be sent
messageSchedulingStateSendWhenVideoProcessed send_date:int32 = MessageSchedulingState;


//@class MessageSelfDestructType @description Describes when a message will be self-destructed

//@description The message will be self-destructed in the specified time after its content was opened
//@self_destruct_time The message's self-destruct time, in seconds; must be between 0 and 60 in private chats
messageSelfDestructTypeTimer self_destruct_time:int32 = MessageSelfDestructType;

//@description The message can be opened only once and will be self-destructed once closed
messageSelfDestructTypeImmediately = MessageSelfDestructType;


//@description Options to be used when a message is sent
//@suggested_post_info Information about the suggested post; pass null if none. For messages to a channel direct messages chat only. Applicable only to sendMessage and addOffer
//@disable_notification Pass true to disable notification for the message
//@from_background Pass true if the message is sent from the background
//@protect_content Pass true if the content of the message must be protected from forwarding and saving; for bots only
//@allow_paid_broadcast Pass true to allow the message to ignore regular broadcast limits for a small fee; for bots only
//@paid_message_star_count The number of Telegram Stars the user agreed to pay to send the messages
//@update_order_of_installed_sticker_sets Pass true if the user has explicitly chosen a sticker or a custom emoji from an installed sticker set; applicable only to sendMessage and sendMessageAlbum
//@scheduling_state Message scheduling state; pass null to send the message immediately. Messages sent to a secret chat, to a chat with paid messages, to a channel direct messages chat,
//-live location messages and self-destructing messages can't be scheduled
//@effect_id Identifier of the effect to apply to the message; pass 0 if none; applicable only to sendMessage, sendMessageAlbum in private chats and forwardMessages with one message to private chats
//@sending_id Non-persistent identifier, which will be returned in the messageSendingStatePending object and can be used to match sent messages and corresponding updateNewMessage updates
//@only_preview Pass true to get fake messages instead of actually sending them
messageSendOptions suggested_post_info:inputSuggestedPostInfo disable_notification:Bool from_background:Bool protect_content:Bool allow_paid_broadcast:Bool paid_message_star_count:int53 update_order_of_installed_sticker_sets:Bool scheduling_state:MessageSchedulingState effect_id:int64 sending_id:int32 only_preview:Bool = MessageSendOptions;

//@description Options to be used when message content is copied without reference to the original sender.
//-Service messages, messages with messageInvoice, messagePaidMedia, messageGiveaway, or messageGiveawayWinners content can't be copied
//@send_copy True, if the content of the message needs to be copied without reference to the original sender. Always true if the message is forwarded to a secret chat or is local.
//-Use messageProperties.can_be_copied and messageProperties.can_be_copied_to_secret_chat to check whether the message is suitable
//@replace_caption True, if the media caption of the message copy needs to be replaced. Ignored if send_copy is false
//@new_caption New message caption; pass null to copy the message without caption. Ignored if replace_caption is false
//@new_show_caption_above_media True, if the new caption must be shown above the media; otherwise, the new caption must be shown below the media; not supported in secret chats.
//-Ignored if replace_caption is false
messageCopyOptions send_copy:Bool replace_caption:Bool new_caption:formattedText new_show_caption_above_media:Bool = MessageCopyOptions;


//@class InputPollMedia @description The content of poll media to send

//@description An animation @animation The animation to be sent
inputPollMediaAnimation animation:inputAnimation = InputPollMedia;

//@description An audio @audio The audio to be sent
inputPollMediaAudio audio:inputAudio = InputPollMedia;

//@description A document (general file) @document The document to be sent
inputPollMediaDocument document:inputDocument = InputPollMedia;

//@description A link @url URL of the link
inputPollMediaLink url:string = InputPollMedia;

//@description A location @location Location to be sent
inputPollMediaLocation location:location = InputPollMedia;

//@description A photo @photo Photo to be sent
inputPollMediaPhoto photo:inputPhoto = InputPollMedia;

//@description A sticker @sticker Sticker to be sent
inputPollMediaSticker sticker:inputSticker = InputPollMedia;

//@description A venue @venue Venue to send
inputPollMediaVenue venue:venue = InputPollMedia;

//@description A video @video The video to be sent
inputPollMediaVideo video:inputVideo = InputPollMedia;


//@class InputPageBlock @description Describes a block of a rich message to send

//@description A section heading @text Text of the section heading @size Relative size of the text font; 1-6; 1 is the largest, 6 is the smallest
inputPageBlockSectionHeading text:RichText size:int32 = InputPageBlock;

//@description A text paragraph @text Paragraph text
inputPageBlockParagraph text:RichText = InputPageBlock;

//@description A preformatted text paragraph @text Paragraph text @language Programming language for which the text needs to be formatted
inputPageBlockPreformatted text:RichText language:string = InputPageBlock;

//@description The footer of the page @footer Footer
inputPageBlockFooter footer:RichText = InputPageBlock;

//@description A "Thinking..." placeholder; for pending rich messages only; for bots only @text Text of the placeholder
inputPageBlockThinking text:RichText = InputPageBlock;

//@description An empty block separating the page
inputPageBlockDivider = InputPageBlock;

//@description A mathematical expression @expression The expression in LaTeX format
inputPageBlockMathematicalExpression expression:string = InputPageBlock;

//@description An invisible anchor @name Name of the anchor
inputPageBlockAnchor name:string = InputPageBlock;

//@description A list of data blocks @items The items of the list
inputPageBlockList items:vector<inputPageBlockListItem> = InputPageBlock;

//@description A block quote @blocks Quote blocks @credit Quote credit; pass null if none
inputPageBlockBlockQuote blocks:vector<InputPageBlock> credit:RichText = InputPageBlock;

//@description An expandable block quote @blocks Quote blocks @credit Quote credit; pass null if none
inputPageBlockExpandableBlockQuote blocks:vector<InputPageBlock> credit:RichText = InputPageBlock;

//@description A pull quote @text Quote text @credit Quote credit; pass null if none
inputPageBlockPullQuote text:RichText credit:RichText = InputPageBlock;

//@description An animation
//@animation The animation to be sent
//@caption Animation caption; pass null if none
//@has_spoiler True, if the animation preview must be covered by a spoiler animation
inputPageBlockAnimation animation:inputAnimation caption:pageBlockCaption has_spoiler:Bool = InputPageBlock;

//@description An audio file @audio The audio to be sent @caption Audio file caption; pass null if none
inputPageBlockAudio audio:inputAudio caption:pageBlockCaption = InputPageBlock;

//@description A general file @document The file to be sent @caption File caption; pass null if none
inputPageBlockDocument document:inputDocument caption:pageBlockCaption = InputPageBlock;

//@description A photo
//@photo The photo to be sent
//@caption Photo caption; pass null if none
//@has_spoiler True, if the photo preview must be covered by a spoiler animation
inputPageBlockPhoto photo:inputPhoto caption:pageBlockCaption has_spoiler:Bool = InputPageBlock;

//@description A video
//@video The video to be sent
//@caption Video caption; pass null if none
//@has_spoiler True, if the video preview must be covered by a spoiler animation
inputPageBlockVideo video:inputVideo caption:pageBlockCaption has_spoiler:Bool = InputPageBlock;

//@description A voice note @voice_note The voice note to be sent @caption Voice note caption; pass null if none
inputPageBlockVoiceNote voice_note:inputVoiceNote caption:pageBlockCaption = InputPageBlock;

//@description A collage @blocks Collage item contents @caption Block caption; pass null if none
inputPageBlockCollage blocks:vector<InputPageBlock> caption:pageBlockCaption = InputPageBlock;

//@description A slideshow @blocks Slideshow item contents @caption Block caption; pass null if none
inputPageBlockSlideshow blocks:vector<InputPageBlock> caption:pageBlockCaption = InputPageBlock;

//@description A table
//@caption Table caption
//@cells Table cells
//@is_bordered Pass true if the table is bordered
//@is_striped Pass true if the table is striped
//@is_compact Pass true if table cells must have smaller indents
inputPageBlockTable caption:RichText cells:vector<vector<pageBlockTableCell>> is_bordered:Bool is_striped:Bool is_compact:Bool = InputPageBlock;

//@description A collapsible block
//@header Always visible heading for the block
//@blocks Block contents
//@is_open True, if the block is open by default
inputPageBlockDetails header:RichText blocks:vector<InputPageBlock> is_open:Bool = InputPageBlock;

//@description A map. The map's width and height must not exceed 10000 in total. Width and height ratio must be at most 20
//@location Location of the map center
//@zoom Map zoom level; 0-24
//@width Map width; 0-10000
//@height Map height; 0-10000
//@caption Block caption; pass null if none
inputPageBlockMap location:location zoom:int32 width:int32 height:int32 caption:pageBlockCaption = InputPageBlock;

//@description A list of buttons shown in a row
//@buttons The buttons
//@align Horizontal alignment of the buttons; pass null if the buttons must be shown full-width
inputPageBlockButtonRow buttons:vector<inlineButton> align:PageBlockHorizontalAlignment = InputPageBlock;


//@class InputMessageContent @description The content of a message to send

//@description A text message
//@text Formatted text to be sent; 0-getOption("message_text_length_max") characters. Only Bold, Italic, Underline, Strikethrough, Spoiler, CustomEmoji, BlockQuote, ExpandableBlockQuote,
//-Code, Pre, PreCode, TextUrl, MentionName, and DateTime entities are allowed to be specified manually
//@link_preview_options Options to be used for generation of a link preview; may be null if none; pass null to use default link preview options
//@clear_draft Pass true to delete the message draft in the chat
inputMessageText text:formattedText link_preview_options:linkPreviewOptions clear_draft:Bool = InputMessageContent;

//@description A rich message @message The rich message to send @clear_draft Pass true to delete the message draft in the chat
inputMessageRichMessage message:inputRichMessage clear_draft:Bool = InputMessageContent;

//@description An animation message (GIF-style)
//@animation The animation to be sent
//@caption Animation caption; pass null to use an empty caption; 0-getOption("message_caption_length_max") characters
//@show_caption_above_media True, if the caption must be shown above the animation; otherwise, the caption must be shown below the animation; not supported in secret chats
//@has_spoiler True, if the animation preview must be covered by a spoiler animation; not supported in secret chats
inputMessageAnimation animation:inputAnimation caption:formattedText show_caption_above_media:Bool has_spoiler:Bool = InputMessageContent;

//@description An audio message
//@audio Audio to be sent
//@caption Audio caption; pass null to use an empty caption; 0-getOption("message_caption_length_max") characters
inputMessageAudio audio:inputAudio caption:formattedText = InputMessageContent;

//@description A document message (general file)
//@document Document to be sent
//@caption Document caption; pass null to use an empty caption; 0-getOption("message_caption_length_max") characters
inputMessageDocument document:inputDocument caption:formattedText = InputMessageContent;

//@description A message with paid media; can be used only in channel chats with supergroupFullInfo.has_paid_media_allowed
//@star_count The number of Telegram Stars that must be paid to see the media; 1-getOption("paid_media_message_star_count_max")
//@paid_media The content of the paid media
//@caption Message caption; pass null to use an empty caption; 0-getOption("message_caption_length_max") characters
//@show_caption_above_media True, if the caption must be shown above the media; otherwise, the caption must be shown below the media; not supported in secret chats
//@payload Bot-provided data for the paid media; bots only
inputMessagePaidMedia star_count:int53 paid_media:vector<inputPaidMedia> caption:formattedText show_caption_above_media:Bool payload:string = InputMessageContent;

//@description A photo message
//@photo Photo to be sent
//@caption Photo caption; pass null to use an empty caption; 0-getOption("message_caption_length_max") characters
//@show_caption_above_media True, if the caption must be shown above the photo; otherwise, the caption must be shown below the photo; not supported in secret chats
//@self_destruct_type Photo self-destruct type; pass null if none; private chats only
//@has_spoiler True, if the photo preview must be covered by a spoiler animation; not supported in secret chats
inputMessagePhoto photo:inputPhoto caption:formattedText show_caption_above_media:Bool self_destruct_type:MessageSelfDestructType has_spoiler:Bool = InputMessageContent;

//@description A sticker message @sticker Sticker to be sent @emoji Emoji used to choose the sticker
inputMessageSticker sticker:inputSticker emoji:string = InputMessageContent;

//@description A video message
//@video Video to be sent
//@caption Video caption; pass null to use an empty caption; 0-getOption("message_caption_length_max") characters
//@show_caption_above_media True, if the caption must be shown above the video; otherwise, the caption must be shown below the video; not supported in secret chats
//@self_destruct_type Video self-destruct type; pass null if none; private chats only
//@has_spoiler True, if the video preview must be covered by a spoiler animation; not supported in secret chats
inputMessageVideo video:inputVideo caption:formattedText show_caption_above_media:Bool self_destruct_type:MessageSelfDestructType has_spoiler:Bool = InputMessageContent;

//@description A video note message
//@video_note Video note to be sent
//@self_destruct_type Video note self-destruct type; may be null if none; pass null if none; private chats only
inputMessageVideoNote video_note:inputVideoNote self_destruct_type:MessageSelfDestructType = InputMessageContent;

//@description A voice note message
//@voice_note Voice note to be sent
//@caption Voice note caption; pass null to use an empty caption; 0-getOption("message_caption_length_max") characters
//@self_destruct_type Voice note self-destruct type; may be null if none; pass null if none; private chats only
inputMessageVoiceNote voice_note:inputVoiceNote caption:formattedText self_destruct_type:MessageSelfDestructType = InputMessageContent;

//@description A message with a live location
//@location Initial state of the live location to be sent. The live period must be equal to 0x7FFFFFFF for permanent live locations, or between 60 and 86400
inputMessageLiveLocation location:liveLocation = InputMessageContent;

//@description A message with a location @location Location to be sent
inputMessageLocation location:location = InputMessageContent;

//@description A message with information about a venue @venue Venue to send
inputMessageVenue venue:venue = InputMessageContent;

//@description A message containing a user contact @contact Contact to send
inputMessageContact contact:contact = InputMessageContent;

//@description A dice message @emoji Emoji on which the dice throw animation is based @clear_draft Pass true to delete the message draft in the chat
inputMessageDice emoji:string clear_draft:Bool = InputMessageContent;

//@description A message with a game; not supported for channels or secret chats @bot_user_id User identifier of the bot that owns the game @game_short_name Short name of the game
inputMessageGame bot_user_id:int53 game_short_name:string = InputMessageContent;

//@description A message with an invoice; can be used only by bots
//@invoice Invoice
//@title Product title; 1-32 characters
//@param_description Product description; 0-255 characters
//@photo_url Product photo URL; optional
//@photo_size Product photo size
//@photo_width Product photo width
//@photo_height Product photo height
//@payload The invoice payload
//@provider_token Payment provider token; may be empty for payments in Telegram Stars
//@provider_data JSON-encoded data about the invoice, which will be shared with the payment provider
//@start_parameter Unique invoice bot deep link parameter for the generation of this invoice. If empty, it would be possible to pay directly from forwards of the invoice message
//@paid_media The content of paid media attached to the invoice; pass null if none
//@paid_media_caption Paid media caption; pass null to use an empty caption; 0-getOption("message_caption_length_max") characters
inputMessageInvoice invoice:invoice title:string description:string photo_url:string photo_size:int32 photo_width:int32 photo_height:int32 payload:bytes provider_token:string provider_data:string start_parameter:string paid_media:inputPaidMedia paid_media_caption:formattedText = InputMessageContent;

//@description A message with a poll. Polls can't be sent to secret chats and channel direct messages chats.
//-Polls can be sent to a private chat only if the chat is a chat with a bot or the Saved Messages chat
//@question Poll question; 1-255 characters (up to 300 characters for bots). Only custom emoji entities are allowed to be added and only by Premium users
//@options List of poll answer options; 1-getOption("poll_answer_count_max") options
//@param_description Poll description; pass null to use an empty description; 0-getOption("message_caption_length_max") characters
//@media Media attached to the poll; pass null if none. Must be one of the following types: inputPollMediaAnimation, inputPollMediaAudio, inputPollMediaDocument, inputPollMediaLocation,
//-inputPollMediaPhoto, inputPollMediaVenue, or inputPollMediaVideo without caption
//@is_anonymous True, if the poll voters are anonymous. Non-anonymous polls can't be sent or forwarded to channels
//@allows_multiple_answers True, if multiple answer options can be chosen simultaneously
//@allows_revoting True, if the poll can be answered multiple times
//@members_only True, if only the users who have been members of the chat for more than a day will be able to vote; for channel chats only
//@country_codes The list of two-letter ISO 3166-1 alpha-2 codes of countries whose users will be able to vote; for channel chats only. If empty, then all users can participate in the poll.
//-There can be up to getOption("poll_country_count_max") chosen countries
//@shuffle_options True, if poll options must be shown in a fixed random order
//@hide_results_until_closes True, if the poll results will appear only after the poll closes
//@type Type of the poll
//@open_period Amount of time the poll will be active after creation, in seconds; 0-getOption("poll_open_period_max"); pass 0 if not specified
//@close_date Point in time (Unix timestamp) when the poll will automatically be closed; must be 0-getOption("poll_open_period_max") seconds in the future; pass 0 if not specified
//@is_closed True, if the poll needs to be sent already closed; for bots only
inputMessagePoll question:formattedText options:vector<inputPollOption> description:formattedText media:InputPollMedia is_anonymous:Bool allows_multiple_answers:Bool allows_revoting:Bool members_only:Bool country_codes:vector<string> shuffle_options:Bool hide_results_until_closes:Bool type:InputPollType open_period:int32 close_date:int32 is_closed:Bool = InputMessageContent;

//@description A stake dice message
//@state_hash Hash of the stake dice state. The state hash can be used only if it was received recently enough. Otherwise, a new state must be requested using getStakeDiceState
//@stake_gram_amount The TON Gram amount that will be staked, in the smallest units of the currency. Must be in the range
//-getOption("stake_dice_stake_amount_min")-getOption("stake_dice_stake_amount_max")
//@clear_draft Pass true to delete the message draft in the chat
inputMessageStakeDice state_hash:string stake_gram_amount:int53 clear_draft:Bool = InputMessageContent;

//@description A message with a forwarded story. Stories can't be forwarded to secret chats. A story can be forwarded only if story.can_be_forwarded
//@story_poster_chat_id Identifier of the chat that posted the story
//@story_id Story identifier
inputMessageStory story_poster_chat_id:int53 story_id:int32 = InputMessageContent;

//@description A message with a checklist. Checklists can't be sent to secret chats, channel chats and channel direct messages chats; for Telegram Premium users only
//@checklist The checklist to send
inputMessageChecklist checklist:inputChecklist = InputMessageContent;

//@description A message with an HTML widget; for bots only
//@width Width of the widget; 0 if the widget must occupy the whole width of the message bubble
//@height Height of the widget; 0 if the height of the widget isn't fixed
//@html HTML code of the widget; 1-32768 bytes; must not exceed 4096 bytes when compressed by zlib with the maximal compression level
//@public_data Public data of the widget, which will be available in copies and forwards of the message
//@chat_data Data of the widget that is specific to the chat
//@caption Widget caption; pass null to use an empty caption; 0-getOption("message_caption_length_max") characters
//@show_caption_above_media True, if the caption must be shown above the widget; otherwise, the caption must be shown below the widget
//@allow_queries Pass true to allow the widget to send queries to the bot
//@is_shared Pass true to create a shared widget, which can be sent again by its identifier
inputMessageWidget width:int32 height:int32 html:string public_data:string chat_data:string caption:formattedText show_caption_above_media:Bool allow_queries:Bool is_shared:Bool = InputMessageContent;

//@description A message with an existing shared widget; for bots only
//@widget_id Identifier of the shared widget
//@chat_data Data of the widget that is specific to the chat
//@caption Widget caption; pass null to use an empty caption; 0-getOption("message_caption_length_max") characters
//@show_caption_above_media True, if the caption must be shown above the widget; otherwise, the caption must be shown below the widget
inputMessageSharedWidget widget_id:int64 chat_data:string caption:formattedText show_caption_above_media:Bool = InputMessageContent;

//@description A forwarded message
//@from_chat_id Identifier for the chat this forwarded message came from
//@message_id Identifier of the message to forward. A message can be forwarded only if messageProperties.can_be_forwarded
//@in_game_share Pass true if a game message is being shared from a launched game; applies only to game messages
//@replace_video_start_timestamp Pass true to replace the video start timestamp in the forwarded message
//@new_video_start_timestamp The new video start timestamp; ignored if replace_video_start_timestamp == false
//@copy_options Options to be used to copy the content of the message without reference to the original sender; pass null to forward the message as usual
inputMessageForwarded from_chat_id:int53 message_id:int53 in_game_share:Bool replace_video_start_timestamp:Bool new_video_start_timestamp:int32 copy_options:messageCopyOptions = InputMessageContent;


//@description Contains properties of a message and describes actions that can be done with the message right now
//@can_add_offer True, if an offer can be added to the message using addOffer
//@can_add_tasks True, if tasks can be added to the message's checklist using addChecklistTasks if the current user has a Telegram Premium subscription
//@can_be_approved True, if the message is a suggested post that can be approved by the user using approveSuggestedPost
//@can_be_copied True, if the content of the message can be copied using inputMessageForwarded or forwardMessages with copy options
//@can_be_copied_to_secret_chat True, if the content of the message can be copied to a secret chat using inputMessageForwarded or forwardMessages with copy options
//@can_be_declined True, if the message is a suggested post that can be declined by the user using declineSuggestedPost
//@can_be_deleted_only_for_self True, if the message can be deleted only for the current user while other users will continue to see it using the method deleteMessages with revoke == false
//@can_be_deleted_for_all_users True, if the message can be deleted for all users using the method deleteMessages with revoke == true
//@can_be_edited True, if the message can be edited using the methods editMessageText, editMessageCaption, or editMessageReplyMarkup.
//-For live location, poll, and checklist messages, this field shows whether editMessageLiveLocation, stopPoll, or editMessageChecklist respectively can be used with this message
//@can_be_forwarded True, if the message can be forwarded using inputMessageForwarded or forwardMessages without copy options
//@can_be_paid True, if the message can be paid for using inputInvoiceMessage
//@can_be_pinned True, if the message can be pinned or unpinned in the chat using pinChatMessage or unpinChatMessage
//@can_be_replied True, if the message can be replied to in the same chat and forum topic using inputMessageReplyToMessage. Ephemeral messages can be replied to only by other ephemeral messages
//@can_be_replied_in_another_chat True, if the message can be replied to in another chat or forum topic using inputMessageReplyToExternalMessage
//@can_be_saved True, if the content of the message can be saved locally
//@can_be_shared_in_story True, if the message can be shared in a story using inputStoryAreaTypeMessage
//@can_delete_reactions True, if the user can delete reactions of other users in the message using the method deleteMessageReactionsFromSender
//@can_edit_media True, if the message can be edited using the method editMessageMedia
//@can_edit_scheduling_state True, if the scheduling state of the message can be edited
//@can_edit_suggested_post_info True, if another price or post send time can be suggested using addOffer
//@can_get_author True, if the author of the message sent on behalf of a chat can be received through getMessageAuthor
//@can_get_embedding_code True, if code for message embedding can be received using getMessageEmbeddingCode
//@can_get_link True, if a link can be generated for the message using getMessageLink
//@can_get_media_timestamp_links True, if media timestamp links can be generated for media timestamp entities in the message text, caption, or link preview description using getMessageLink
//@can_get_message_thread True, if information about the message thread is available through getMessageThread and getMessageThreadHistory
//@can_get_poll_vote_statistics True, if the message is a poll and vote statistics are available through getPollVoteStatistics
//@can_get_read_date True, if the read date of the message can be received through getMessageReadDate
//@can_get_statistics True, if message statistics are available through getMessageStatistics and message forwards can be received using getMessagePublicForwards
//@can_get_video_advertisements True, if advertisements for the video of the message can be received through getVideoMessageAdvertisements
//@can_get_viewers True, if chat members who already viewed the message can be received through getMessageViewers
//@can_mark_tasks_as_done True, if tasks can be marked as done or not done in the message's checklist using markChecklistTasksAsDone if the current user has a Telegram Premium subscription
//@can_recognize_speech True, if speech can be recognized for the message through recognizeSpeech
//@can_report_chat True, if the message can be reported using reportChat
//@can_report_reactions True, if reactions on the message can be reported through reportMessageReactions
//@can_report_supergroup_spam True, if the message can be reported using reportSupergroupSpam
//@can_set_fact_check True, if the fact-check for the message can be changed through setMessageFactCheck
//@custom_emoji_ids Identifiers of custom emoji used in the message
//@has_protected_content_by_current_user True, if the content of the message can't be saved locally because it is protected by the current user; if true, then can_be_saved is false
//@has_protected_content_by_other_user True, if the content of the message can't be saved locally because it is protected by the other user; if true, then can_be_saved is false
//@need_show_statistics True, if message statistics must be available from the context menu of the message
messageProperties can_add_offer:Bool can_add_tasks:Bool can_be_approved:Bool can_be_copied:Bool can_be_copied_to_secret_chat:Bool can_be_declined:Bool can_be_deleted_only_for_self:Bool can_be_deleted_for_all_users:Bool can_be_edited:Bool can_be_forwarded:Bool can_be_paid:Bool can_be_pinned:Bool can_be_replied:Bool can_be_replied_in_another_chat:Bool can_be_saved:Bool can_be_shared_in_story:Bool can_delete_reactions:Bool can_edit_media:Bool can_edit_scheduling_state:Bool can_edit_suggested_post_info:Bool can_get_author:Bool can_get_embedding_code:Bool can_get_link:Bool can_get_media_timestamp_links:Bool can_get_message_thread:Bool can_get_poll_vote_statistics:Bool can_get_read_date:Bool can_get_statistics:Bool can_get_video_advertisements:Bool can_get_viewers:Bool can_mark_tasks_as_done:Bool can_recognize_speech:Bool can_report_chat:Bool can_report_reactions:Bool can_report_supergroup_spam:Bool can_set_fact_check:Bool custom_emoji_ids:vector<int64> has_protected_content_by_current_user:Bool has_protected_content_by_other_user:Bool need_show_statistics:Bool = MessageProperties;

//@description Contains properties of a poll option and describes actions that can be done with the option right now
//@can_be_deleted True, if the option can be deleted using deletePollOption
//@can_be_replied True, if the poll option can be replied to in the same chat and forum topic using inputMessageReplyToMessage
//@can_be_replied_in_another_chat True, if the poll option can be replied to in another chat or forum topic using inputMessageReplyToExternalMessage
//@can_get_link True, if a link can be generated for the poll option using getMessageLink
pollOptionProperties can_be_deleted:Bool can_be_replied:Bool can_be_replied_in_another_chat:Bool can_get_link:Bool = PollOptionProperties;


//@class SearchMessagesFilter @description Represents a filter for message search results

//@description Returns all found messages; no filter is applied
searchMessagesFilterEmpty = SearchMessagesFilter;

//@description Returns only animation messages
searchMessagesFilterAnimation = SearchMessagesFilter;

//@description Returns only audio messages
searchMessagesFilterAudio = SearchMessagesFilter;

//@description Returns only document messages
searchMessagesFilterDocument = SearchMessagesFilter;

//@description Returns only photo messages
searchMessagesFilterPhoto = SearchMessagesFilter;

//@description Returns only poll messages
searchMessagesFilterPoll = SearchMessagesFilter;

//@description Returns only video messages
searchMessagesFilterVideo = SearchMessagesFilter;

//@description Returns only voice note messages
searchMessagesFilterVoiceNote = SearchMessagesFilter;

//@description Returns only photo and video messages
searchMessagesFilterPhotoAndVideo = SearchMessagesFilter;

//@description Returns only messages containing URLs
searchMessagesFilterUrl = SearchMessagesFilter;

//@description Returns only messages containing chat photos
searchMessagesFilterChatPhoto = SearchMessagesFilter;

//@description Returns only video note messages
searchMessagesFilterVideoNote = SearchMessagesFilter;

//@description Returns only voice and video note messages
searchMessagesFilterVoiceAndVideoNote = SearchMessagesFilter;

//@description Returns only messages with mentions of the current user, or messages that are replies to their messages
searchMessagesFilterMention = SearchMessagesFilter;

//@description Returns only messages with unread mentions of the current user, or messages that are replies to their messages.
//-When using this filter, the results can't be additionally filtered by a query or by the sending user
searchMessagesFilterUnreadMention = SearchMessagesFilter;

//@description Returns only messages with unread reactions for the current user. When using this filter, the results can't be additionally filtered by a query or by the sending user
searchMessagesFilterUnreadReaction = SearchMessagesFilter;

//@description Returns only messages with unread poll votes for the current user. When using this filter, the results can't be additionally filtered by a query or by the sending user
searchMessagesFilterUnreadPollVote = SearchMessagesFilter;

//@description Returns only messages that failed to send. This filter can be used only if the message database is used
searchMessagesFilterFailedToSend = SearchMessagesFilter;

//@description Returns only pinned messages
searchMessagesFilterPinned = SearchMessagesFilter;


//@class SearchMessagesChatTypeFilter @description Represents a filter for the type of the chats in which to search for messages

//@description Returns only messages in private chats
searchMessagesChatTypeFilterPrivate = SearchMessagesChatTypeFilter;

//@description Returns only messages in basic group and supergroup chats
searchMessagesChatTypeFilterGroup = SearchMessagesChatTypeFilter;

//@description Returns only messages in channel chats
searchMessagesChatTypeFilterChannel = SearchMessagesChatTypeFilter;

//@description Returns only messages in the specified community @community_id Identifier of the community to search in
searchMessagesChatTypeFilterCommunity community_id:int53 = SearchMessagesChatTypeFilter;


//@class SearchChatTypeFilter @description Represents a filter for the type of the chats to search for

//@description Returns only private chats with bots
searchChatTypeFilterBot = SearchChatTypeFilter;

//@description Returns only channel chats
searchChatTypeFilterChannel = SearchChatTypeFilter;


//@class ChatAction @description Describes the different types of activity in a chat

//@description The user is typing a message
chatActionTyping = ChatAction;

//@description The user is recording a video
chatActionRecordingVideo = ChatAction;

//@description The user is uploading a video @progress Upload progress, as a percentage
chatActionUploadingVideo progress:int32 = ChatAction;

//@description The user is recording a voice note
chatActionRecordingVoiceNote = ChatAction;

//@description The user is uploading a voice note @progress Upload progress, as a percentage
chatActionUploadingVoiceNote progress:int32 = ChatAction;

//@description The user is uploading a photo @progress Upload progress, as a percentage
chatActionUploadingPhoto progress:int32 = ChatAction;

//@description The user is uploading a document @progress Upload progress, as a percentage
chatActionUploadingDocument progress:int32 = ChatAction;

//@description The user is picking a sticker to send
chatActionChoosingSticker = ChatAction;

//@description The user is picking a location or venue to send
chatActionChoosingLocation = ChatAction;

//@description The user is picking a contact to send
chatActionChoosingContact = ChatAction;

//@description The user has started to play a game
chatActionStartPlayingGame = ChatAction;

//@description The user is recording a video note
chatActionRecordingVideoNote = ChatAction;

//@description The user is uploading a video note @progress Upload progress, as a percentage
chatActionUploadingVideoNote progress:int32 = ChatAction;

//@description The user is watching animations sent by the other party by clicking on an animated emoji @emoji The animated emoji
chatActionWatchingAnimations emoji:string = ChatAction;

//@description The user has canceled the previous action
chatActionCancel = ChatAction;


//@class UserStatus @description Describes the last time the user was online

//@description The user's status has never been changed
userStatusEmpty = UserStatus;

//@description The user is online @expires Point in time (Unix timestamp) when the user's online status will expire
userStatusOnline expires:int32 = UserStatus;

//@description The user is offline @was_online Point in time (Unix timestamp) when the user was last online
userStatusOffline was_online:int32 = UserStatus;

//@description The user was online recently
//@by_my_privacy_settings The user's exact status is hidden because the current user enabled the userPrivacySettingShowStatus privacy setting for the user and has no Telegram Premium
userStatusRecently by_my_privacy_settings:Bool = UserStatus;

//@description The user is offline, but was online last week
//@by_my_privacy_settings The user's exact status is hidden because the current user enabled the userPrivacySettingShowStatus privacy setting for the user and has no Telegram Premium
userStatusLastWeek by_my_privacy_settings:Bool = UserStatus;

//@description The user is offline, but was online last month
//@by_my_privacy_settings The user's exact status is hidden because the current user enabled the userPrivacySettingShowStatus privacy setting for the user and has no Telegram Premium
userStatusLastMonth by_my_privacy_settings:Bool = UserStatus;


//@description Represents an emoji with its keyword @emoji The emoji @keyword The keyword
emojiKeyword emoji:string keyword:string = EmojiKeyword;

//@description Represents a list of emojis with their keywords @emoji_keywords List of emojis with their keywords
emojiKeywords emoji_keywords:vector<emojiKeyword> = EmojiKeywords;

//@description Represents a list of stickers @stickers List of stickers
stickers stickers:vector<sticker> = Stickers;

//@description Represents a list of emojis @emojis List of emojis
emojis emojis:vector<string> = Emojis;

//@description Represents a sticker set
//@id Identifier of the sticker set
//@title Title of the sticker set
//@name Name of the sticker set
//@thumbnail Sticker set thumbnail in WEBP, TGS, or WEBM format with width and height 100; may be null. The file can be downloaded only before the thumbnail is changed
//@thumbnail_outline Sticker set thumbnail's outline; may be null if unknown
//@is_owned True, if the sticker set is owned by the current user
//@is_installed True, if the sticker set has been installed by the current user
//@is_archived True, if the sticker set has been archived. A sticker set can't be installed and archived simultaneously
//@is_official True, if the sticker set is official
//@sticker_type Type of the stickers in the set
//@needs_repainting True, if stickers in the sticker set are custom emoji that must be repainted; for custom emoji sticker sets only
//@is_allowed_as_chat_emoji_status True, if stickers in the sticker set are custom emoji that can be used as chat emoji status; for custom emoji sticker sets only
//@is_viewed True for already viewed trending sticker sets
//@stickers List of stickers in this set
//@emojis A list of emojis corresponding to the stickers in the same order.
//-The list is only for informational purposes, because a sticker is always sent with a fixed emoji from the corresponding Sticker object
stickerSet id:int64 title:string name:string thumbnail:thumbnail thumbnail_outline:outline is_owned:Bool is_installed:Bool is_archived:Bool is_official:Bool sticker_type:StickerType needs_repainting:Bool is_allowed_as_chat_emoji_status:Bool is_viewed:Bool stickers:vector<sticker> emojis:vector<emojis> = StickerSet;

//@description Represents short information about a sticker set
//@id Identifier of the sticker set
//@title Title of the sticker set
//@name Name of the sticker set
//@thumbnail Sticker set thumbnail in WEBP, TGS, or WEBM format with width and height 100; may be null. The file can be downloaded only before the thumbnail is changed
//@thumbnail_outline Sticker set thumbnail's outline; may be null if unknown
//@is_owned True, if the sticker set is owned by the current user
//@is_installed True, if the sticker set has been installed by the current user
//@is_archived True, if the sticker set has been archived. A sticker set can't be installed and archived simultaneously
//@is_official True, if the sticker set is official
//@sticker_type Type of the stickers in the set
//@needs_repainting True, if stickers in the sticker set are custom emoji that must be repainted; for custom emoji sticker sets only
//@is_allowed_as_chat_emoji_status True, if stickers in the sticker set are custom emoji that can be used as chat emoji status; for custom emoji sticker sets only
//@is_viewed True for already viewed trending sticker sets
//@size Total number of stickers in the set
//@covers Up to the first 5 stickers from the set, depending on the context. If the application needs more stickers, the full sticker set needs to be requested
stickerSetInfo id:int64 title:string name:string thumbnail:thumbnail thumbnail_outline:outline is_owned:Bool is_installed:Bool is_archived:Bool is_official:Bool sticker_type:StickerType needs_repainting:Bool is_allowed_as_chat_emoji_status:Bool is_viewed:Bool size:int32 covers:vector<sticker> = StickerSetInfo;

//@description Represents a list of sticker sets @total_count Approximate total number of sticker sets found @sets List of sticker sets
stickerSets total_count:int32 sets:vector<stickerSetInfo> = StickerSets;

//@description Represents a list of trending sticker sets
//@total_count Approximate total number of trending sticker sets
//@sets List of trending sticker sets
//@is_premium True, if the list contains sticker sets with premium stickers
trendingStickerSets total_count:int32 sets:vector<stickerSetInfo> is_premium:Bool = TrendingStickerSets;


//@class EmojiCategorySource @description Describes source of stickers for an emoji category

//@description The category contains a list of similar emoji to search for in getStickers and searchStickers for stickers,
//-or getInlineQueryResults with the bot getOption("animation_search_bot_username") for animations
//@emojis List of emojis to search for
emojiCategorySourceSearch emojis:vector<string> = EmojiCategorySource;

//@description The category contains premium stickers that must be found by getPremiumStickers
emojiCategorySourcePremium = EmojiCategorySource;


//@description Describes an emoji category
//@name Name of the category
//@icon Custom emoji sticker that represents the icon of the category
//@source Source of stickers for the emoji category
//@is_greeting True, if the category must be shown first when choosing a sticker for the start page
emojiCategory name:string icon:sticker source:EmojiCategorySource is_greeting:Bool = EmojiCategory;

//@description Represents a list of emoji categories @categories List of categories
emojiCategories categories:vector<emojiCategory> = EmojiCategories;


//@class EmojiCategoryType @description Describes type of emoji category

//@description The category must be used by default (e.g., for custom emoji or animation search)
emojiCategoryTypeDefault = EmojiCategoryType;

//@description The category must be used by default for regular sticker selection. It may contain the greeting emoji category and premium stickers
emojiCategoryTypeRegularStickers = EmojiCategoryType;

//@description The category must be used for emoji status selection
emojiCategoryTypeEmojiStatus = EmojiCategoryType;

//@description The category must be used for chat photo emoji selection
emojiCategoryTypeChatPhoto = EmojiCategoryType;


//@description Describes the current weather
//@temperature Temperature, in degrees Celsius
//@emoji Emoji representing the weather
currentWeather temperature:double emoji:string = CurrentWeather;


//@class StoryAreaType @description Describes type of clickable area on story media

//@description An area pointing to a location @location The location @address Address of the location; may be null if unknown
storyAreaTypeLocation location:location address:locationAddress = StoryAreaType;

//@description An area pointing to a venue @venue Information about the venue
storyAreaTypeVenue venue:venue = StoryAreaType;

//@description An area pointing to a suggested reaction. The app needs to show a clickable reaction on the area and call setStoryReaction when the area is clicked
//@reaction_type Type of the reaction
//@total_count Number of times the reaction was added
//@is_dark True, if the reaction has a dark background
//@is_flipped True, if the reaction corner is flipped
storyAreaTypeSuggestedReaction reaction_type:ReactionType total_count:int32 is_dark:Bool is_flipped:Bool = StoryAreaType;

//@description An area pointing to a message @chat_id Identifier of the chat with the message @message_id Identifier of the message
storyAreaTypeMessage chat_id:int53 message_id:int53 = StoryAreaType;

//@description An area pointing to an HTTP or tg:// link @url HTTP or tg:// URL to be opened when the area is clicked
storyAreaTypeLink url:string = StoryAreaType;

//@description An area with information about weather
//@temperature Temperature, in degrees Celsius
//@emoji Emoji representing the weather
//@background_color A color of the area background in the ARGB format
storyAreaTypeWeather temperature:double emoji:string background_color:int32 = StoryAreaType;

//@description An area with an upgraded gift
//@gift_name Unique name of the upgraded gift
storyAreaTypeUpgradedGift gift_name:string = StoryAreaType;


//@description Describes a clickable rectangular area on story media @position Position of the area @type Type of the area
storyArea position:areaPosition type:StoryAreaType = StoryArea;


//@class InputStoryAreaType @description Describes type of clickable area on story media to be added

//@description An area pointing to a location @location The location @address Address of the location; pass null if unknown
inputStoryAreaTypeLocation location:location address:locationAddress = InputStoryAreaType;

//@description An area pointing to a venue already added to the story
//@venue_provider Provider of the venue
//@venue_id Identifier of the venue in the provider database
inputStoryAreaTypePreviousVenue venue_provider:string venue_id:string = InputStoryAreaType;

//@description An area pointing to a suggested reaction
//@reaction_type Type of the reaction
//@is_dark True, if the reaction has a dark background
//@is_flipped True, if the reaction corner is flipped
inputStoryAreaTypeSuggestedReaction reaction_type:ReactionType is_dark:Bool is_flipped:Bool = InputStoryAreaType;

//@description An area pointing to a message
//@chat_id Identifier of the chat with the message. Currently, the chat must be a supergroup or a channel chat
//@message_id Identifier of the message. Use messageProperties.can_be_shared_in_story to check whether the message is suitable
inputStoryAreaTypeMessage chat_id:int53 message_id:int53 = InputStoryAreaType;

//@description An area pointing to an HTTP or tg:// link
//@url HTTP or tg:// URL to be opened when the area is clicked
inputStoryAreaTypeLink url:string = InputStoryAreaType;

//@description An area with information about weather
//@temperature Temperature, in degrees Celsius
//@emoji Emoji representing the weather
//@background_color A color of the area background in the ARGB format
inputStoryAreaTypeWeather temperature:double emoji:string background_color:int32 = InputStoryAreaType;

//@description An area with an upgraded gift @gift_name Unique name of the upgraded gift
inputStoryAreaTypeUpgradedGift gift_name:string = InputStoryAreaType;


//@description Describes a clickable rectangular area on story media to be added @position Position of the area @type Type of the area
inputStoryArea position:areaPosition type:InputStoryAreaType = InputStoryArea;

//@description Contains a list of story areas to be added @areas List of input story areas. Currently, a story can have
//-up to 10 inputStoryAreaTypeLocation and inputStoryAreaTypePreviousVenue areas,
//-up to getOption("story_suggested_reaction_area_count_max") inputStoryAreaTypeSuggestedReaction areas,
//-up to 1 inputStoryAreaTypeMessage area,
//-up to getOption("story_link_area_count_max") inputStoryAreaTypeLink areas if the current user is a Telegram Premium user,
//-up to 3 inputStoryAreaTypeWeather areas, and
//-up to 1 inputStoryAreaTypeUpgradedGift area
inputStoryAreas areas:vector<inputStoryArea> = InputStoryAreas;


//@description Describes a video file posted as a story
//@duration Duration of the video, in seconds
//@width Video width
//@height Video height
//@has_stickers True, if stickers were added to the video. The list of corresponding sticker sets can be received using getAttachedStickerSets
//@is_animation True, if the video has no sound
//@minithumbnail Video minithumbnail; may be null
//@thumbnail Video thumbnail in JPEG or MPEG4 format; may be null
//@preload_prefix_size Size of the file prefix, which is expected to be preloaded, in bytes
//@cover_frame_timestamp Timestamp of the frame used as the video thumbnail
//@video File containing the video
storyVideo duration:double width:int32 height:int32 has_stickers:Bool is_animation:Bool minithumbnail:minithumbnail thumbnail:thumbnail preload_prefix_size:int32 cover_frame_timestamp:double video:file = StoryVideo;


//@class StoryContentType @description Contains the type of the content of a story

//@description A photo story
storyContentTypePhoto = StoryContentType;

//@description A video story
storyContentTypeVideo = StoryContentType;

//@description A live story
storyContentTypeLive = StoryContentType;

//@description A story of unknown content type
storyContentTypeUnsupported = StoryContentType;


//@class StoryContent @description Contains the content of a story

//@description A photo story @photo The photo
storyContentPhoto photo:photo = StoryContent;

//@description A video story @video The video in MPEG4 format @alternative_video Alternative version of the video in MPEG4 format, encoded with H.264 codec; may be null
storyContentVideo video:storyVideo alternative_video:storyVideo = StoryContent;

//@description A live story
//@group_call_id Identifier of the corresponding group call. The group call can be received through the method getGroupCall
//@is_rtmp_stream True, if the call is an RTMP stream instead of an ordinary group call
storyContentLive group_call_id:int32 is_rtmp_stream:Bool = StoryContent;

//@description Story content that is not supported in the current TDLib version
storyContentUnsupported = StoryContent;


//@class InputStoryContent @description The content of a story to post

//@description A photo story
//@photo Photo to send. The photo must be at most 10 MB in size. The photo size must be 1080x1920
//@added_sticker_file_ids File identifiers of the stickers added to the photo, if applicable
inputStoryContentPhoto photo:InputFile added_sticker_file_ids:vector<int32> = InputStoryContent;

//@description A video story
//@video Video to be sent. The video size must be 720x1280. The video must be streamable and stored in MPEG4 format, after encoding with H.265 codec and key frames added each second
//@added_sticker_file_ids File identifiers of the stickers added to the video, if applicable
//@duration Precise duration of the video, in seconds; 0-60
//@cover_frame_timestamp Timestamp of the frame that will be used as the video thumbnail
//@is_animation True, if the video has no sound
inputStoryContentVideo video:InputFile added_sticker_file_ids:vector<int32> duration:double cover_frame_timestamp:double is_animation:Bool = InputStoryContent;


//@class StoryList @description Describes a list of stories

//@description The list of stories shown in the main chat list and folder chat lists
storyListMain = StoryList;

//@description The list of stories shown in the Archive chat list
storyListArchive = StoryList;


//@class StoryOrigin @description Contains information about the origin of a story that was reposted

//@description The original story was a public story that was posted by a known chat
//@chat_id Identifier of the chat that posted the original story
//@story_id Story identifier of the original story
storyOriginPublicStory chat_id:int53 story_id:int32 = StoryOrigin;

//@description The original story was posted by an unknown user @poster_name Name of the user or the chat that posted the story
storyOriginHiddenUser poster_name:string = StoryOrigin;


//@description Contains information about the original story that was reposted
//@origin Origin of the story that was reposted
//@is_content_modified True, if the story content was modified during reposting; otherwise, the story wasn't modified
storyRepostInfo origin:StoryOrigin is_content_modified:Bool = StoryRepostInfo;

//@description Contains information about interactions with a story
//@view_count Number of times the story was viewed
//@forward_count Number of times the story was forwarded; 0 if none or unknown
//@reaction_count Number of reactions added to the story; 0 if none or unknown
//@recent_viewer_user_ids Identifiers of at most 3 recent viewers of the story
storyInteractionInfo view_count:int32 forward_count:int32 reaction_count:int32 recent_viewer_user_ids:vector<int53> = StoryInteractionInfo;

//@description Represents a story
//@id Unique story identifier among stories posted by the given chat
//@poster_chat_id Identifier of the chat that posted the story
//@poster_id Identifier of the user or chat that posted the story; may be null if the story is posted on behalf of the poster_chat_id
//@date Point in time (Unix timestamp) when the story was published
//@is_being_posted True, if the story is being posted by the current user
//@is_being_edited True, if the story is being edited by the current user
//@is_edited True, if the story was edited
//@is_posted_to_chat_page True, if the story is saved in the profile of the chat that posted it and will be available there after expiration
//@is_visible_only_for_self True, if the story is visible only to the current user
//@can_be_added_to_album True, if the story can be added to an album using createStoryAlbum and addStoryAlbumStories
//@can_be_deleted True, if the story can be deleted
//@can_be_edited True, if the story can be edited
//@can_be_forwarded True, if the story can be forwarded as a message or reposted as a story. Otherwise, screenshotting and saving of the story content must also be forbidden
//@can_be_replied True, if the story can be replied to in the chat with the user who posted the story
//@can_set_privacy_settings True, if the story privacy settings can be changed
//@can_toggle_is_posted_to_chat_page True, if the story's is_posted_to_chat_page value can be changed
//@can_get_statistics True, if the story statistics are available through getStoryStatistics
//@can_get_interactions True, if interactions with the story can be received through getStoryInteractions
//@has_expired_viewers True, if users who viewed the story can't be received because the story expired more than getOption("story_viewers_expiration_delay") seconds ago
//@repost_info Information about the original story; may be null if the story wasn't reposted
//@interaction_info Information about interactions with the story; may be null if the story isn't owned or there were no interactions
//@chosen_reaction_type Type of the chosen reaction; may be null if none
//@privacy_settings Privacy rules affecting story visibility; may be approximate for non-owned stories
//@content Content of the story
//@areas Clickable areas to be shown on the story content
//@caption Caption of the story
//@music Music attached to the story; may be null if none
//@album_ids Identifiers of story albums to which the story is added; only for manageable stories
story id:int32 poster_chat_id:int53 poster_id:MessageSender date:int32 is_being_posted:Bool is_being_edited:Bool is_edited:Bool is_posted_to_chat_page:Bool is_visible_only_for_self:Bool can_be_added_to_album:Bool can_be_deleted:Bool can_be_edited:Bool can_be_forwarded:Bool can_be_replied:Bool can_set_privacy_settings:Bool can_toggle_is_posted_to_chat_page:Bool can_get_statistics:Bool can_get_interactions:Bool has_expired_viewers:Bool repost_info:storyRepostInfo interaction_info:storyInteractionInfo chosen_reaction_type:ReactionType privacy_settings:StoryPrivacySettings content:StoryContent areas:vector<storyArea> caption:formattedText music:audio album_ids:vector<int32> = Story;

//@description Represents a list of stories
//@total_count Approximate total number of stories found
//@stories The list of stories
//@pinned_story_ids Identifiers of the pinned stories; returned only in getChatPostedToChatPageStories with from_story_id == 0
stories total_count:int32 stories:vector<story> pinned_story_ids:vector<int32> = Stories;

//@description Contains a list of stories found by a search
//@total_count Approximate total number of stories found
//@stories List of stories
//@next_offset The offset for the next request. If empty, then there are no more results
foundStories total_count:int32 stories:vector<story> next_offset:string = FoundStories;

//@description Describes album of stories
//@id Unique identifier of the album
//@name Name of the album
//@photo_icon Icon of the album; may be null if none
//@video_icon Video icon of the album; may be null if none
storyAlbum id:int32 name:string photo_icon:photo video_icon:video = StoryAlbum;

//@description Represents a list of story albums @albums List of story albums
storyAlbums albums:vector<storyAlbum> = StoryAlbums;

//@description Contains the identifier of a story along with the identifier of the chat that posted it
//@poster_chat_id Identifier of the chat that posted the story
//@story_id Unique story identifier among stories of the chat
storyFullId poster_chat_id:int53 story_id:int32 = StoryFullId;

//@description Contains basic information about a story
//@story_id Unique story identifier among stories of the chat
//@date Point in time (Unix timestamp) when the story was published
//@is_for_close_friends True, if the story is available only to close friends
//@is_live True, if the story is a live story
storyInfo story_id:int32 date:int32 is_for_close_friends:Bool is_live:Bool = StoryInfo;

//@description Describes active stories posted by a chat
//@chat_id Identifier of the chat that posted the stories
//@list Identifier of the story list in which the stories are shown; may be null if the stories aren't shown in a story list
//@order A parameter used to determine the order of the stories in the story list; 0 if the stories don't need to be shown in the story list.
//-Stories must be sorted by the pair (order, chat_id) in descending order
//@can_be_archived True, if the stories are shown in the main story list and can be archived; otherwise, the stories can be hidden from the main story list
//-only by calling removeTopChat with topChatCategoryUsers and the chat_id. Stories of the current user can't be archived or hidden using removeTopChat
//@max_read_story_id Identifier of the last read active story
//@stories Basic information about the stories; use getStory to get full information about the stories. The stories are in chronological order (i.e., in order of increasing story identifiers)
chatActiveStories chat_id:int53 list:StoryList order:int53 can_be_archived:Bool max_read_story_id:int32 stories:vector<storyInfo> = ChatActiveStories;


//@class StoryInteractionType @description Describes type of interaction with a story

//@description A view of the story @chosen_reaction_type Type of the reaction that was chosen by the viewer; may be null if none
storyInteractionTypeView chosen_reaction_type:ReactionType = StoryInteractionType;

//@description A forward of the story as a message @message The message with the story forward
storyInteractionTypeForward message:message = StoryInteractionType;

//@description A repost of the story as a story @story The reposted story
storyInteractionTypeRepost story:story = StoryInteractionType;


//@description Represents an interaction with a story
//@actor_id Identifier of the user or chat that made the interaction
//@interaction_date Approximate point in time (Unix timestamp) when the interaction happened
//@block_list Block list to which the actor is added; may be null if none or for chat stories
//@type Type of the interaction
storyInteraction actor_id:MessageSender interaction_date:int32 block_list:BlockList type:StoryInteractionType = StoryInteraction;

//@description Represents a list of interactions with a story
//@total_count Approximate total number of interactions found
//@total_forward_count Approximate total number of found forwards and reposts; always 0 for chat stories
//@total_reaction_count Approximate total number of found reactions; always 0 for chat stories
//@interactions List of story interactions
//@next_offset The offset for the next request. If empty, then there are no more results
storyInteractions total_count:int32 total_forward_count:int32 total_reaction_count:int32 interactions:vector<storyInteraction> next_offset:string = StoryInteractions;


//@description Describes a message that can be used for a quick reply
//@id Unique message identifier among all quick replies
//@sending_state The sending state of the message; may be null if the message isn't being sent and didn't fail to be sent
//@can_be_edited True, if the message can be edited
//@reply_to_message_id The identifier of the quick reply message to which the message replies; 0 if none
//@via_bot_user_id If non-zero, the user identifier of the bot through which this message was sent
//@media_album_id Unique identifier of an album this message belongs to; 0 if none. Only audios, documents, photos and videos can be grouped together in albums
//@content Content of the message
//@reply_markup Inline keyboard reply markup for the message; may be null if none
quickReplyMessage id:int53 sending_state:MessageSendingState can_be_edited:Bool reply_to_message_id:int53 via_bot_user_id:int53 media_album_id:int64 content:MessageContent reply_markup:ReplyMarkup = QuickReplyMessage;

//@description Contains a list of quick reply messages @messages List of quick reply messages; messages may be null
quickReplyMessages messages:vector<quickReplyMessage> = QuickReplyMessages;

//@description Describes a shortcut that can be used for a quick reply
//@id Unique shortcut identifier
//@name The name of the shortcut that can be used to use the shortcut
//@first_message The first shortcut message
//@message_count The total number of messages in the shortcut
quickReplyShortcut id:int32 name:string first_message:quickReplyMessage message_count:int32 = QuickReplyShortcut;


//@description Describes a set up welcome message
//@id Welcome message identifier; unique for the chat to which the welcome message belongs
//@content Content of the welcome message
welcomeMessage id:int32 content:MessageContent = WelcomeMessage;


//@class PublicForward @description Describes a public forward or repost of a story

//@description Contains a public forward as a message @message Information about the message
publicForwardMessage message:message = PublicForward;

//@description Contains a public repost to a story @story Information about the story
publicForwardStory story:story = PublicForward;


//@description Represents a list of public forwards and reposts as a story of a message or a story
//@total_count Approximate total number of messages and stories found
//@forwards List of found public forwards and reposts
//@next_offset The offset for the next request. If empty, then there are no more results
publicForwards total_count:int32 forwards:vector<PublicForward> next_offset:string = PublicForwards;


//@description Describes media previews of a bot
//@date Point in time (Unix timestamp) when the preview was last added or changed
//@content Content of the preview; may only be of the types storyContentPhoto, storyContentVideo, or storyContentUnsupported
botMediaPreview date:int32 content:StoryContent = BotMediaPreview;

//@description Contains a list of media previews of a bot @previews List of media previews
botMediaPreviews previews:vector<botMediaPreview> = BotMediaPreviews;

//@description Contains a list of media previews of a bot for the given language and the list of languages for which the bot has dedicated previews
//@previews List of media previews
//@language_codes List of language codes for which the bot has dedicated previews
botMediaPreviewInfo previews:vector<botMediaPreview> language_codes:vector<string> = BotMediaPreviewInfo;


//@description Contains a list of features available on a specific chat boost level
//@level Target chat boost level
//@story_per_day_count Number of stories that the chat can publish daily
//@custom_emoji_reaction_count Number of custom emoji reactions that can be added to the list of available reactions
//@title_color_count Number of custom colors for chat title
//@profile_accent_color_count Number of custom colors for profile photo background
//@can_set_profile_background_custom_emoji True, if a custom emoji for the profile background can be set
//@accent_color_count Number of custom colors for background of empty chat photo, replies to messages, and link previews
//@can_set_background_custom_emoji True, if a custom emoji for the reply header and link preview background can be set
//@can_set_emoji_status True, if an emoji status can be set
//@chat_theme_background_count Number of chat theme backgrounds that can be set as chat background
//@can_set_custom_background True, if a custom background can be set in the chat for all users
//@can_set_custom_emoji_sticker_set True, if a custom emoji sticker set can be set for the chat
//@can_enable_automatic_translation True, if automatic translation of messages can be enabled in the chat
//@can_recognize_speech True, if speech recognition can be used for video note and voice note messages by all users
//@can_disable_sponsored_messages True, if sponsored messages can be disabled in the chat
chatBoostLevelFeatures level:int32 story_per_day_count:int32 custom_emoji_reaction_count:int32 title_color_count:int32 profile_accent_color_count:int32 can_set_profile_background_custom_emoji:Bool accent_color_count:int32 can_set_background_custom_emoji:Bool can_set_emoji_status:Bool chat_theme_background_count:int32 can_set_custom_background:Bool can_set_custom_emoji_sticker_set:Bool can_enable_automatic_translation:Bool can_recognize_speech:Bool can_disable_sponsored_messages:Bool = ChatBoostLevelFeatures;

//@description Contains a list of features available on the first chat boost levels
//@features The list of features
//@min_profile_background_custom_emoji_boost_level The minimum boost level required to set custom emoji for profile background
//@min_background_custom_emoji_boost_level The minimum boost level required to set custom emoji for reply header and link preview background; for channel chats only
//@min_emoji_status_boost_level The minimum boost level required to set an emoji status
//@min_chat_theme_background_boost_level The minimum boost level required to set a chat theme background as chat background
//@min_custom_background_boost_level The minimum boost level required to set a custom chat background
//@min_custom_emoji_sticker_set_boost_level The minimum boost level required to set a custom emoji sticker set for the chat; for supergroup chats only
//@min_automatic_translation_boost_level The minimum boost level required to enable automatic translation of messages for non-Premium users; for channel chats only
//@min_speech_recognition_boost_level The minimum boost level required to recognize speech in video note and voice note messages for non-Premium users; for supergroup chats only
//@min_sponsored_message_disable_boost_level The minimum boost level required to disable sponsored messages in the chat; for channel chats only
chatBoostFeatures features:vector<chatBoostLevelFeatures> min_profile_background_custom_emoji_boost_level:int32 min_background_custom_emoji_boost_level:int32 min_emoji_status_boost_level:int32 min_chat_theme_background_boost_level:int32 min_custom_background_boost_level:int32 min_custom_emoji_sticker_set_boost_level:int32 min_automatic_translation_boost_level:int32 min_speech_recognition_boost_level:int32 min_sponsored_message_disable_boost_level:int32 = ChatBoostFeatures;


//@class ChatBoostSource @description Describes source of a chat boost

//@description The chat created a Telegram Premium gift code for a user
//@user_id Identifier of a user for whom the gift code was created
//@gift_code The created Telegram Premium gift code, which is known only if this is a gift code for the current user, or it has already been claimed
chatBoostSourceGiftCode user_id:int53 gift_code:string = ChatBoostSource;

//@description The chat created a giveaway
//@user_id Identifier of a user who won in the giveaway; 0 if none
//@gift_code The created Telegram Premium gift code if it was used by the user or can be claimed by the current user; an empty string otherwise; for Telegram Premium giveaways only
//@star_count Number of Telegram Stars distributed among winners of the giveaway
//@giveaway_message_id Identifier of the corresponding giveaway message; can be an identifier of a deleted message
//@is_unclaimed True, if the winner for the corresponding giveaway prize wasn't chosen because there were not enough participants
chatBoostSourceGiveaway user_id:int53 gift_code:string star_count:int53 giveaway_message_id:int53 is_unclaimed:Bool = ChatBoostSource;

//@description A user with a Telegram Premium subscription or gifted Telegram Premium boosted the chat
//@user_id Identifier of the user
chatBoostSourcePremium user_id:int53 = ChatBoostSource;


//@description Describes a prepaid giveaway
//@id Unique identifier of the prepaid giveaway
//@winner_count Number of users who will receive a giveaway prize
//@prize Prize of the giveaway
//@boost_count The number of boosts received by the chat from the giveaway; for Telegram Star giveaways only
//@payment_date Point in time (Unix timestamp) when the giveaway was paid
prepaidGiveaway id:int64 winner_count:int32 prize:GiveawayPrize boost_count:int32 payment_date:int32 = PrepaidGiveaway;

//@description Describes current boost status of a chat
//@boost_url An HTTP URL that can be used to boost the chat
//@applied_slot_ids Identifiers of boost slots of the current user applied to the chat
//@level Current boost level of the chat
//@gift_code_boost_count The number of boosts received by the chat from created Telegram Premium gift codes and giveaways; always 0 if the current user isn't an administrator in the chat
//@boost_count The number of boosts received by the chat
//@current_level_boost_count The number of boosts added to reach the current level
//@next_level_boost_count The number of boosts needed to reach the next level; 0 if the next level isn't available
//@premium_member_count Approximate number of Telegram Premium subscribers who joined the chat; always 0 if the current user isn't an administrator in the chat
//@premium_member_percentage A percentage of Telegram Premium subscribers who joined the chat; always 0 if the current user isn't an administrator in the chat
//@prepaid_giveaways The list of prepaid giveaways available for the chat; only for chat administrators
chatBoostStatus boost_url:string applied_slot_ids:vector<int32> level:int32 gift_code_boost_count:int32 boost_count:int32 current_level_boost_count:int32 next_level_boost_count:int32 premium_member_count:int32 premium_member_percentage:double prepaid_giveaways:vector<prepaidGiveaway> = ChatBoostStatus;

//@description Describes a boost applied to a chat
//@id Unique identifier of the boost
//@count The number of identical boosts applied
//@source Source of the boost
//@start_date Point in time (Unix timestamp) when the chat was boosted
//@expiration_date Point in time (Unix timestamp) when the boost will expire
chatBoost id:string count:int32 source:ChatBoostSource start_date:int32 expiration_date:int32 = ChatBoost;

//@description Contains a list of boosts applied to a chat
//@total_count Total number of boosts applied to the chat
//@boosts List of boosts
//@next_offset The offset for the next request. If empty, then there are no more results
foundChatBoosts total_count:int32 boosts:vector<chatBoost> next_offset:string = FoundChatBoosts;

//@description Describes a slot for chat boost
//@slot_id Unique identifier of the slot
//@currently_boosted_chat_id Identifier of the currently boosted chat; 0 if none
//@start_date Point in time (Unix timestamp) when the chat was boosted; 0 if none
//@expiration_date Point in time (Unix timestamp) when the boost will expire
//@cooldown_until_date Point in time (Unix timestamp) after which the boost can be used for another chat
chatBoostSlot slot_id:int32 currently_boosted_chat_id:int53 start_date:int32 expiration_date:int32 cooldown_until_date:int32 = ChatBoostSlot;

//@description Contains a list of chat boost slots @slots List of boost slots
chatBoostSlots slots:vector<chatBoostSlot> = ChatBoostSlots;


//@class ResendCodeReason @description Describes the reason why a code needs to be re-sent

//@description The user requested to resend the code
resendCodeReasonUserRequest = ResendCodeReason;

//@description The code is re-sent because device verification has failed
//@error_message Cause of the verification failure, for example, "PLAY_SERVICES_NOT_AVAILABLE", "APNS_RECEIVE_TIMEOUT", or "APNS_INIT_FAILED"
resendCodeReasonVerificationFailed error_message:string = ResendCodeReason;


//@class CallDiscardReason @description Describes the reason why a call was discarded

//@description The call wasn't discarded, or the reason is unknown
callDiscardReasonEmpty = CallDiscardReason;

//@description The call was ended before the conversation started. It was canceled by the caller or missed by the other party
callDiscardReasonMissed = CallDiscardReason;

//@description The call was ended before the conversation started. It was declined by the other party
callDiscardReasonDeclined = CallDiscardReason;

//@description The call was ended during the conversation because the users were disconnected
callDiscardReasonDisconnected = CallDiscardReason;

//@description The call was ended because one of the parties hung up
callDiscardReasonHungUp = CallDiscardReason;

//@description The call was ended because it has been upgraded to a group call @invite_link Invite link for the group call
callDiscardReasonUpgradeToGroupCall invite_link:string = CallDiscardReason;


//@description Specifies the supported call protocols
//@udp_p2p True, if UDP peer-to-peer connections are supported
//@udp_reflector True, if connection through UDP reflectors is supported
//@min_layer The minimum supported API layer; use 65
//@max_layer The maximum supported API layer; use 92
//@library_versions List of supported tgcalls versions
callProtocol udp_p2p:Bool udp_reflector:Bool min_layer:int32 max_layer:int32 library_versions:vector<string> = CallProtocol;


//@class CallServerType @description Describes the type of call server

//@description A Telegram call reflector @peer_tag A peer tag to be used with the reflector @is_tcp True, if the server uses TCP instead of UDP
callServerTypeTelegramReflector peer_tag:bytes is_tcp:Bool = CallServerType;

//@description A WebRTC server
//@username Username to be used for authentication
//@password Authentication password
//@supports_turn True, if the server supports TURN
//@supports_stun True, if the server supports STUN
callServerTypeWebrtc username:string password:string supports_turn:Bool supports_stun:Bool = CallServerType;


//@description Describes a server for relaying call data
//@id Server identifier
//@ip_address Server IPv4 address
//@ipv6_address Server IPv6 address
//@port Server port number
//@type Server type
callServer id:int64 ip_address:string ipv6_address:string port:int32 type:CallServerType = CallServer;

//@description Describes a model for recovery of lost packets in calls @version Version of the model @model File with the model
callPacketRecoveryModel version:int32 model:document = CallPacketRecoveryModel;


//@description Contains the call identifier @id Call identifier
callId id:int32 = CallId;

//@description Contains the group call identifier @id Group call identifier
groupCallId id:int32 = GroupCallId;


//@class InputCall @description Describes a call

//@description A just ended call @call_id Identifier of the call
inputCallDiscarded call_id:int32 = InputCall;

//@description A call from a message of the type messageCall with non-zero messageCall.unique_id
//@chat_id Chat identifier of the message
//@message_id Message identifier
inputCallFromMessage chat_id:int53 message_id:int53 = InputCall;


//@class CallState @description Describes the current call state

//@description The call is pending, waiting to be accepted by a user
//@is_created True, if the call has already been created by the server
//@is_received True, if the call has already been received by the other party
callStatePending is_created:Bool is_received:Bool = CallState;

//@description The call has been answered and encryption keys are being exchanged
callStateExchangingKeys = CallState;

//@description The call is ready to use
//@protocol Call protocols supported by the other call participant
//@servers List of available call servers
//@config A JSON-encoded call config
//@encryption_key Call encryption key
//@emojis Encryption key fingerprint represented as 4 emoji
//@allow_p2p True, if a peer-to-peer connection is allowed by users' privacy settings
//@is_group_call_supported True, if the other party supports upgrading of the call to a group call
//@custom_parameters Custom JSON-encoded call parameters to be passed to tgcalls
callStateReady protocol:callProtocol servers:vector<callServer> config:string encryption_key:bytes emojis:vector<string> allow_p2p:Bool is_group_call_supported:Bool custom_parameters:string = CallState;

//@description The call is hanging up after discardCall has been called
callStateHangingUp = CallState;

//@description The call has ended successfully
//@reason The reason why the call has ended
//@need_rating True, if the call rating must be sent to the server
//@need_debug_information True, if the call debug information must be sent to the server
//@need_log True, if the call log must be sent to the server
callStateDiscarded reason:CallDiscardReason need_rating:Bool need_debug_information:Bool need_log:Bool = CallState;

//@description The call has ended with an error @error Error. An error with the code 4005000 will be returned if an outgoing call is missed because of an expired timeout
callStateError error:error = CallState;


//@description Describes parameters used to join a group call
//@audio_source_id Audio channel synchronization source identifier; received from tgcalls
//@payload Group call join payload; received from tgcalls
//@is_muted Pass true to join the call with a muted microphone
//@is_my_video_enabled Pass true if the user's video is enabled
groupCallJoinParameters audio_source_id:int32 payload:string is_muted:Bool is_my_video_enabled:Bool = GroupCallJoinParameters;


//@class GroupCallVideoQuality @description Describes the quality of a group call video

//@description The worst available video quality
groupCallVideoQualityThumbnail = GroupCallVideoQuality;

//@description The medium video quality
groupCallVideoQualityMedium = GroupCallVideoQuality;

//@description The best available video quality
groupCallVideoQualityFull = GroupCallVideoQuality;


//@description Describes an available stream in a video chat or a live story
//@channel_id Identifier of an audio/video channel
//@scale Scale of segment durations in the stream. The duration is 1000/(2**scale) milliseconds
//@time_offset Point in time when the stream currently ends; Unix timestamp in milliseconds
groupCallStream channel_id:int32 scale:int32 time_offset:int53 = GroupCallStream;

//@description Represents a list of group call streams @streams A list of group call streams
groupCallStreams streams:vector<groupCallStream> = GroupCallStreams;

//@description Represents an RTMP URL @url The URL @stream_key Stream key
rtmpUrl url:string stream_key:string = RtmpUrl;


//@description Describes a recently speaking participant in a group call @participant_id Group call participant identifier @is_speaking True, if the user has spoken recently
groupCallRecentSpeaker participant_id:MessageSender is_speaking:Bool = GroupCallRecentSpeaker;

//@description Describes a group call
//@id Group call identifier
//@unique_id Persistent unique group call identifier
//@title Group call title; for video chats only
//@invite_link Invite link for the group call; for group calls that aren't bound to a chat. For video chats, call getVideoChatInviteLink to get the link.
//-For live stories in chats with a username, call getInternalLink with internalLinkTypeLiveStory
//@paid_message_star_count The minimum number of Telegram Stars that must be paid by a general participant for each sent message to the call; for live stories only
//@scheduled_start_date Point in time (Unix timestamp) when the group call is expected to be started by an administrator; 0 if it is already active or was ended; for video chats only
//@enabled_start_notification True, if the group call is scheduled and the current user will receive a notification when the group call starts; for video chats only
//@is_active True, if the call is active
//@is_video_chat True, if the call is bound to a chat
//@is_live_story True, if the call is a live story of a chat
//@is_rtmp_stream True, if the call is an RTMP stream instead of an ordinary video chat; for video chats and live stories only
//@is_joined True, if the call is joined
//@need_rejoin True, if the user was kicked from the call because of network loss and the call needs to be rejoined
//@is_owned True, if the user is the owner of the call and can end the call, change the volume level of other users, or ban users there; for group calls that aren't bound to a chat
//@can_be_managed True, if the current user can manage the group call; for video chats and live stories only
//@participant_count Number of participants in the group call
//@has_hidden_listeners True, if group call participants who are muted aren't returned in the participant list; for video chats only
//@loaded_all_participants True, if all group call participants are loaded
//@message_sender_id Message sender chosen to send messages to the group call; for live stories only; may be null if the call isn't a live story
//@recent_speakers At most 3 recently speaking users in the group call
//@is_my_video_enabled True, if the current user's video is enabled
//@is_my_video_paused True, if the current user's video is paused
//@can_enable_video True, if the current user can broadcast video or share screen
//@mute_new_participants True, if only group call administrators can unmute new participants; for video chats only
//@can_toggle_mute_new_participants True, if the current user can enable or disable the mute_new_participants setting; for video chats only
//@can_send_messages True, if the current user can send messages to the group call
//@are_messages_allowed True, if sending of messages is allowed in the group call
//@can_toggle_are_messages_allowed True, if the current user can enable or disable sending of messages in the group call
//@can_delete_messages True, if the user can delete messages in the group call
//@record_duration Duration of the ongoing group call recording, in seconds; 0 if none. An updateGroupCall update is not triggered when the value of this field changes, but the same recording goes on
//@is_video_recorded True, if a video file is being recorded for the call
//@duration Call duration, in seconds; for ended calls only
groupCall id:int32 unique_id:int64 title:string invite_link:string paid_message_star_count:int53 scheduled_start_date:int32 enabled_start_notification:Bool is_active:Bool is_video_chat:Bool is_live_story:Bool is_rtmp_stream:Bool is_joined:Bool need_rejoin:Bool is_owned:Bool can_be_managed:Bool participant_count:int32 has_hidden_listeners:Bool loaded_all_participants:Bool message_sender_id:MessageSender recent_speakers:vector<groupCallRecentSpeaker> is_my_video_enabled:Bool is_my_video_paused:Bool can_enable_video:Bool mute_new_participants:Bool can_toggle_mute_new_participants:Bool can_send_messages:Bool are_messages_allowed:Bool can_toggle_are_messages_allowed:Bool can_delete_messages:Bool record_duration:int32 is_video_recorded:Bool duration:int32 = GroupCall;

//@description Describes a group of video synchronization source identifiers
//@semantics The semantics of sources; one of "SIM" or "FID"
//@source_ids The list of synchronization source identifiers
groupCallVideoSourceGroup semantics:string source_ids:vector<int32> = GroupCallVideoSourceGroup;

//@description Contains information about a group call participant's video channel
//@source_groups List of synchronization source groups of the video
//@endpoint_id Video channel endpoint identifier
//@is_paused True, if the video is paused. This flag needs to be ignored if new video frames are received
groupCallParticipantVideoInfo source_groups:vector<groupCallVideoSourceGroup> endpoint_id:string is_paused:Bool = GroupCallParticipantVideoInfo;

//@description Represents a group call participant
//@participant_id Identifier of the group call participant
//@audio_source_id User's audio channel synchronization source identifier
//@screen_sharing_audio_source_id User's screen sharing audio channel synchronization source identifier
//@video_info Information about the user's video channel; may be null if there is no active video
//@screen_sharing_video_info Information about the user's screen sharing video channel; may be null if there is no active screen sharing video
//@bio The participant user's bio or the participant chat's description
//@is_current_user True, if the participant is the current user
//@is_speaking True, if the participant is speaking as set by setGroupCallParticipantIsSpeaking
//@is_hand_raised True, if the participant's hand is raised
//@can_be_muted_for_all_users True, if the current user can mute the participant for all other group call participants
//@can_be_unmuted_for_all_users True, if the current user can allow the participant to unmute themselves or unmute the participant (if the participant is the current user)
//@can_be_muted_for_current_user True, if the current user can mute the participant only for self
//@can_be_unmuted_for_current_user True, if the current user can unmute the participant for self
//@is_muted_for_all_users True, if the participant is muted for all users
//@is_muted_for_current_user True, if the participant is muted for the current user
//@can_unmute_self True, if the participant is muted for all users, but can unmute themselves
//@volume_level Participant's volume level; 1-20000 in hundredths of a percent
//@order User's order in the group call participant list. Orders must be compared lexicographically. The greater the order, the higher the user is in the list.
//-If the order is empty, the user must be removed from the participant list
groupCallParticipant participant_id:MessageSender audio_source_id:int32 screen_sharing_audio_source_id:int32 video_info:groupCallParticipantVideoInfo screen_sharing_video_info:groupCallParticipantVideoInfo bio:string is_current_user:Bool is_speaking:Bool is_hand_raised:Bool can_be_muted_for_all_users:Bool can_be_unmuted_for_all_users:Bool can_be_muted_for_current_user:Bool can_be_unmuted_for_current_user:Bool is_muted_for_all_users:Bool is_muted_for_current_user:Bool can_unmute_self:Bool volume_level:int32 order:string = GroupCallParticipant;

//@description Contains identifiers of group call participants @total_count Total number of group call participants @participant_ids Identifiers of the participants
groupCallParticipants total_count:int32 participant_ids:vector<MessageSender> = GroupCallParticipants;

//@description Contains information about a just created or just joined group call
//@group_call_id Identifier of the group call
//@join_payload Join response payload for tgcalls; empty if the call isn't joined
groupCallInfo group_call_id:int32 join_payload:string = GroupCallInfo;

//@description Represents a message sent in a group call
//@message_id Unique message identifier within the group call
//@sender_id Identifier of the sender of the message
//@date Point in time (Unix timestamp) when the message was sent
//@text Text of the message. If empty, then the message is a paid reaction in a live story
//@paid_message_star_count The number of Telegram Stars that were paid to send the message; for live stories only
//@is_from_owner True, if the message is sent by the owner of the call and must be treated as a message of the maximum level; for live stories only
//@can_be_deleted True, if the message can be deleted by the current user; for live stories only
groupCallMessage message_id:int32 sender_id:MessageSender date:int32 text:formattedText paid_message_star_count:int53 is_from_owner:Bool can_be_deleted:Bool = GroupCallMessage;

//@description Represents a level of features for a message sent in a live story group call
//@min_star_count The minimum number of Telegram Stars required to get features of the level
//@pin_duration The amount of time the message of this level will be pinned, in seconds
//@max_text_length The maximum allowed length of the message text
//@max_custom_emoji_count The maximum allowed number of custom emoji in the message text
//@first_color The first color used to show the message text in the RGB format
//@second_color The second color used to show the message text in the RGB format
//@background_color Background color for the message in the RGB format
groupCallMessageLevel min_star_count:int53 pin_duration:int32 max_text_length:int32 max_custom_emoji_count:int32 first_color:int32 second_color:int32 background_color:int32 = GroupCallMessageLevel;


//@class InviteGroupCallParticipantResult @description Describes result of group call participant invitation

//@description The user can't be invited due to their privacy settings
inviteGroupCallParticipantResultUserPrivacyRestricted = InviteGroupCallParticipantResult;

//@description The user can't be invited because they are already a participant of the call
inviteGroupCallParticipantResultUserAlreadyParticipant = InviteGroupCallParticipantResult;

//@description The user can't be invited because they were banned by the owner of the call and can be invited back only by the owner of the group call
inviteGroupCallParticipantResultUserWasBanned = InviteGroupCallParticipantResult;

//@description The user was invited and a service message of the type messageGroupCall was sent; the message can be used in declineGroupCallInvitation to cancel the invitation
//@chat_id Identifier of the chat with the invitation message
//@message_id Identifier of the message
inviteGroupCallParticipantResultSuccess chat_id:int53 message_id:int53 = InviteGroupCallParticipantResult;


//@class GroupCallDataChannel @description Describes data channel for a group call

//@description The main data channel for audio and video data
groupCallDataChannelMain = GroupCallDataChannel;

//@description The data channel for screen sharing
groupCallDataChannelScreenSharing = GroupCallDataChannel;


//@class InputGroupCall @description Describes a non-joined group call that isn't bound to a chat

//@description The group call is accessible through a link @link The link for the group call
inputGroupCallLink link:string = InputGroupCall;

//@description The group call is accessible through a message of the type messageGroupCall
//@chat_id Identifier of the chat with the message
//@message_id Identifier of the message of the type messageGroupCall
inputGroupCallMessage chat_id:int53 message_id:int53 = InputGroupCall;


//@class CallProblem @description Describes the exact type of problem with a call

//@description The user heard their own voice
callProblemEcho = CallProblem;

//@description The user heard background noise
callProblemNoise = CallProblem;

//@description The other side kept disappearing
callProblemInterruptions = CallProblem;

//@description The speech was distorted
callProblemDistortedSpeech = CallProblem;

//@description The user couldn't hear the other side
callProblemSilentLocal = CallProblem;

//@description The other side couldn't hear the user
callProblemSilentRemote = CallProblem;

//@description The call ended unexpectedly
callProblemDropped = CallProblem;

//@description The video was distorted
callProblemDistortedVideo = CallProblem;

//@description The video was pixelated
callProblemPixelatedVideo = CallProblem;


//@description Describes a call
//@id Call identifier; not persistent
//@unique_id Persistent unique call identifier; 0 if it isn't assigned yet by the server
//@user_id User identifier of the other call participant
//@is_outgoing True, if the call is outgoing
//@is_video True, if the call is a video call
//@state Call state
call id:int32 unique_id:int64 user_id:int53 is_outgoing:Bool is_video:Bool state:CallState = Call;


//@class FirebaseAuthenticationSettings @description Contains settings for Firebase Authentication in the official applications

//@description Settings for Firebase Authentication in the official Android application
firebaseAuthenticationSettingsAndroid = FirebaseAuthenticationSettings;

//@description Settings for Firebase Authentication in the official iOS application
//@device_token Device token from the Apple Push Notification service
//@is_app_sandbox True, if App Sandbox is enabled
firebaseAuthenticationSettingsIos device_token:string is_app_sandbox:Bool = FirebaseAuthenticationSettings;


//@description Contains settings for the authentication of the user's phone number
//@allow_flash_call Pass true if the authentication code may be sent via a flash call to the specified phone number
//@allow_missed_call Pass true if the authentication code may be sent via a missed call to the specified phone number
//@is_current_phone_number Pass true if the authenticated phone number is used on the current device
//@has_unknown_phone_number Pass true if there is a SIM card in the current device, but it is not possible to check whether the phone number matches
//@allow_sms_retriever_api For official applications only. True, if the application can use the Android SMS Retriever API
//-(requires Google Play Services >= 10.2) to automatically receive the authentication code from the SMS.
//-See https://developers.google.com/identity/sms-retriever/ for more details
//@firebase_authentication_settings For official Android and iOS applications only; pass null otherwise. Settings for Firebase Authentication
//@authentication_tokens List of up to 20 authentication tokens, recently received in updateOption("authentication_token") in previously logged out sessions; for setAuthenticationPhoneNumber only
phoneNumberAuthenticationSettings allow_flash_call:Bool allow_missed_call:Bool is_current_phone_number:Bool has_unknown_phone_number:Bool allow_sms_retriever_api:Bool firebase_authentication_settings:FirebaseAuthenticationSettings authentication_tokens:vector<string> = PhoneNumberAuthenticationSettings;


//@description Represents a reaction applied to a message
//@type Type of the reaction
//@sender_id Identifier of the chat member who applied the reaction
//@is_outgoing True, if the reaction was added by the current user
//@date Point in time (Unix timestamp) when the reaction was added
addedReaction type:ReactionType sender_id:MessageSender is_outgoing:Bool date:int32 = AddedReaction;

//@description Represents a list of reactions added to a message
//@total_count The total number of found reactions
//@reactions The list of added reactions
//@next_offset The offset for the next request. If empty, then there are no more results
addedReactions total_count:int32 reactions:vector<addedReaction> next_offset:string = AddedReactions;

//@description Represents an available reaction @type Type of the reaction @needs_premium True, if Telegram Premium is needed to send the reaction
availableReaction type:ReactionType needs_premium:Bool = AvailableReaction;

//@description Represents a list of reactions that can be added to a message
//@top_reactions List of reactions to be shown at the top
//@recent_reactions List of recently used reactions
//@popular_reactions List of popular reactions
//@allow_custom_emoji True, if any custom emoji reaction can be added by Telegram Premium subscribers
//@are_tags True, if the reactions will be tags and the message can be found by them
//@unavailability_reason The reason why the current user can't add reactions to the message, even though some other users can; may be null if none
availableReactions top_reactions:vector<availableReaction> recent_reactions:vector<availableReaction> popular_reactions:vector<availableReaction> allow_custom_emoji:Bool are_tags:Bool unavailability_reason:ReactionUnavailabilityReason = AvailableReactions;

//@description Contains information about an emoji reaction
//@emoji Text representation of the reaction
//@title Reaction title
//@is_active True, if the reaction can be added to new messages and enabled in chats
//@static_icon Static icon for the reaction
//@appear_animation Appear animation for the reaction
//@select_animation Select animation for the reaction
//@activate_animation Activate animation for the reaction
//@effect_animation Effect animation for the reaction
//@around_animation Around animation for the reaction; may be null
//@center_animation Center animation for the reaction; may be null
emojiReaction emoji:string title:string is_active:Bool static_icon:sticker appear_animation:sticker select_animation:sticker activate_animation:sticker effect_animation:sticker around_animation:sticker center_animation:sticker = EmojiReaction;


//@class ReactionUnavailabilityReason @description Describes why the current user can't add reactions to the message, even though some other users can

//@description The user is an anonymous administrator in the supergroup, but isn't a creator of it, so they can't vote on behalf of the supergroup
reactionUnavailabilityReasonAnonymousAdministrator = ReactionUnavailabilityReason;

//@description The user isn't a member of the supergroup and can't send messages and reactions there without joining
reactionUnavailabilityReasonGuest = ReactionUnavailabilityReason;

//@description The user is restricted in the chat
reactionUnavailabilityReasonRestricted = ReactionUnavailabilityReason;


//@description Represents a list of animations @animations List of animations
animations animations:vector<animation> = Animations;


//@class DiceStickers @description Contains animated stickers that must be used for dice animation rendering

//@description A regular animated sticker @sticker The animated sticker with the dice animation
diceStickersRegular sticker:sticker = DiceStickers;

//@description Animated stickers to be combined into a slot machine
//@background The animated sticker with the slot machine background. The background animation must start playing after all reel animations finish
//@lever The animated sticker with the lever animation. The lever animation must play once in the initial dice state
//@left_reel The animated sticker with the left reel
//@center_reel The animated sticker with the center reel
//@right_reel The animated sticker with the right reel
diceStickersSlotMachine background:sticker lever:sticker left_reel:sticker center_reel:sticker right_reel:sticker = DiceStickers;


//@description Describes a contact to import
//@phone_number Phone number of the user
//@first_name First name of the user; 1-64 characters
//@last_name Last name of the user; 0-64 characters
//@note Note to add about the user; 0-getOption("user_note_text_length_max") characters. Only Bold, Italic, Underline, Strikethrough, Spoiler, CustomEmoji, and DateTime entities are allowed;
//-pass null to keep the current user's note
importedContact phone_number:string first_name:string last_name:string note:formattedText = ImportedContact;

//@description Represents the result of an importContacts request
//@user_ids User identifiers of the imported contacts in the same order as they were specified in the request; 0 if the contact is not yet a registered user
//@importer_count The number of users who imported the corresponding contact; 0 for already registered users or if unavailable
importedContacts user_ids:vector<int53> importer_count:vector<int32> = ImportedContacts;


//@class SpeechRecognitionResult @description Describes result of speech recognition in a voice note

//@description The speech recognition is ongoing @partial_text Partially recognized text
speechRecognitionResultPending partial_text:string = SpeechRecognitionResult;

//@description The speech recognition successfully finished @text Recognized text
speechRecognitionResultText text:string = SpeechRecognitionResult;

//@description The speech recognition failed @error Recognition error. An error with a message "MSG_VOICE_TOO_LONG" is returned when the media duration is too long to be recognized
speechRecognitionResultError error:error = SpeechRecognitionResult;

//@description Contains a list of probable languages of speech @language_codes IETF language tags of the languages in descending order of their probability; for example, "en-US"
speechRecognitionLanguages language_codes:vector<string> = SpeechRecognitionLanguages;

//@description Describes a model for on-device speech recognition
//@document The file with the model
//@language_codes IETF language tags of the languages supported by the model
//@version The minimum version of the speech recognition library that supports the model
speechRecognitionModel document:document language_codes:vector<string> version:int32 = SpeechRecognitionModel;

//@description Contains models for on-device speech recognition
//@models The list of models for speech recognition
//@language_detection_model The file with the model for speech language detection; may be null if none
//@voice_activity_detection_model The file with the model for voice activity detection; may be null if none
speechRecognitionModels models:vector<speechRecognitionModel> language_detection_model:document voice_activity_detection_model:document = SpeechRecognitionModels;


//@description Describes a connection of the bot with a business account
//@id Unique identifier of the connection
//@user_id Identifier of the business user who created the connection
//@user_chat_id Chat identifier of the private chat with the user
//@date Point in time (Unix timestamp) when the connection was established
//@rights Rights of the bot; may be null if the connection was disabled
//@is_enabled True, if the connection is enabled; false otherwise
businessConnection id:string user_id:int53 user_chat_id:int53 date:int32 rights:businessBotRights is_enabled:Bool = BusinessConnection;


//@description Describes a color to highlight a bot added to the attachment menu
//@light_color Color in the RGB format for light themes
//@dark_color Color in the RGB format for dark themes
attachmentMenuBotColor light_color:int32 dark_color:int32 = AttachmentMenuBotColor;

//@description Represents a bot that can be added to the attachment or side menu
//@bot_user_id User identifier of the bot
//@supports_self_chat True, if the bot supports opening from the attachment menu in the chat with the bot
//@supports_user_chats True, if the bot supports opening from the attachment menu in private chats with ordinary users
//@supports_bot_chats True, if the bot supports opening from the attachment menu in private chats with other bots
//@supports_group_chats True, if the bot supports opening from the attachment menu in basic group and supergroup chats
//@supports_channel_chats True, if the bot supports opening from the attachment menu in channel chats
//@request_write_access True, if the user must be asked for the permission to send messages to the bot
//@is_added True, if the bot was explicitly added by the user.
//-If the bot isn't added, then, on the first bot launch, toggleBotIsAddedToAttachmentMenu must be called and the bot must be added or removed
//@show_in_attachment_menu True, if the bot must be shown in the attachment menu
//@show_in_side_menu True, if the bot must be shown in the side menu
//@show_disclaimer_in_side_menu True, if a disclaimer explaining why the bot is shown in the side menu is needed
//@name Name for the bot in the attachment menu
//@name_color Color to highlight the selected name of the bot if appropriate; may be null
//@default_icon Default icon for the bot in SVG format; may be null
//@ios_static_icon Icon for the bot in SVG format for the official iOS app; may be null
//@ios_animated_icon Icon for the bot in TGS format for the official iOS app; may be null
//@ios_side_menu_icon Icon for the bot in PNG format for the official iOS app side menu; may be null
//@android_icon Icon for the bot in TGS format for the official Android app; may be null
//@android_side_menu_icon Icon for the bot in SVG format for the official Android app side menu; may be null
//@macos_icon Icon for the bot in TGS format for the official native macOS app; may be null
//@macos_side_menu_icon Icon for the bot in PNG format for the official macOS app side menu; may be null
//@icon_color Color to highlight the selected icon of the bot if appropriate; may be null
//@web_app_placeholder Default placeholder for opened Web Apps in SVG format; may be null
attachmentMenuBot bot_user_id:int53 supports_self_chat:Bool supports_user_chats:Bool supports_bot_chats:Bool supports_group_chats:Bool supports_channel_chats:Bool request_write_access:Bool is_added:Bool show_in_attachment_menu:Bool show_in_side_menu:Bool show_disclaimer_in_side_menu:Bool name:string name_color:attachmentMenuBotColor default_icon:file ios_static_icon:file ios_animated_icon:file ios_side_menu_icon:file android_icon:file android_side_menu_icon:file macos_icon:file macos_side_menu_icon:file icon_color:attachmentMenuBotColor web_app_placeholder:file = AttachmentMenuBot;


//@class BotWriteAccessAllowReason @description Describes a reason why a bot was allowed to write messages to the current user

//@description The user connected a website by logging in using the Telegram Login Widget on it @domain_name Domain name of the connected website
botWriteAccessAllowReasonConnectedWebsite domain_name:string = BotWriteAccessAllowReason;

//@description The user added the bot to the attachment or side menu using toggleBotIsAddedToAttachmentMenu
botWriteAccessAllowReasonAddedToAttachmentMenu = BotWriteAccessAllowReason;

//@description The user launched a Web App using getWebAppLinkUrl @web_app Information about the Web App
botWriteAccessAllowReasonLaunchedWebApp web_app:webApp = BotWriteAccessAllowReason;

//@description The user accepted the bot's request to send messages with allowBotToSendMessages
botWriteAccessAllowReasonAcceptedRequest = BotWriteAccessAllowReason;


//@description Contains an HTTP URL @url The URL
httpUrl url:string = HttpUrl;


//@description Contains an HTTPS URL that can be used to get information about a user
//@url The URL
//@expires_in Remaining time for which the link is valid, in seconds; 0 if the link is permanent
//@can_get_permanent_link True, if a permanent link to the current user can be received; false if all links to the current user expire
userLink url:string expires_in:int32 can_get_permanent_link:Bool = UserLink;


//@description Describes allowed types for the target chat
//@allow_user_chats True, if private chats with ordinary users are allowed
//@allow_bot_chats True, if private chats with other bots are allowed
//@allow_group_chats True, if basic group and supergroup chats are allowed
//@allow_channel_chats True, if channel chats are allowed
targetChatTypes allow_user_chats:Bool allow_bot_chats:Bool allow_group_chats:Bool allow_channel_chats:Bool = TargetChatTypes;


//@class TargetChat @description Describes the target chat to be opened

//@description The currently opened chat and forum topic must be kept
targetChatCurrent = TargetChat;

//@description The chat needs to be chosen by the user among chats of the specified types @types Allowed types for the chat
targetChatChosen types:targetChatTypes = TargetChat;

//@description The chat needs to be opened with the provided internal link @link An internal link pointing to the chat
targetChatInternalLink link:InternalLinkType = TargetChat;


//@class InputInlineQueryResult @description Represents a single result of an inline query; for bots only

//@description Represents a link to an animated GIF or an animated (i.e., without sound) H.264/MPEG-4 AVC video
//@id Unique identifier of the query result
//@title Title of the query result
//@thumbnail_url URL of the result thumbnail (JPEG, GIF, or MPEG4), if it exists
//@thumbnail_mime_type MIME type of the video thumbnail. If non-empty, must be one of "image/jpeg", "image/gif", and "video/mp4"
//@video_url The URL of the video file (file size must not exceed 1 MB)
//@video_mime_type MIME type of the video file. Must be one of "image/gif" and "video/mp4"
//@video_duration Duration of the video, in seconds
//@video_width Width of the video
//@video_height Height of the video
//@reply_markup The message reply markup; pass null if none. Must be of the type replyMarkupInlineKeyboard or null
//@input_message_content The content of the message to be sent. Must be one of the following types: inputMessageText, inputMessageRichMessage,
//-inputMessageAnimation, inputMessageInvoice, inputMessageLiveLocation, inputMessageLocation, inputMessageVenue, inputMessageWidget, inputMessageSharedWidget, or inputMessageContact
inputInlineQueryResultAnimation id:string title:string thumbnail_url:string thumbnail_mime_type:string video_url:string video_mime_type:string video_duration:int32 video_width:int32 video_height:int32 reply_markup:ReplyMarkup input_message_content:InputMessageContent = InputInlineQueryResult;

//@description Represents a link to an article or web page
//@id Unique identifier of the query result
//@url URL of the result, if it exists
//@title Title of the result
//@param_description A short description of the result
//@thumbnail_url URL of the result thumbnail, if it exists
//@thumbnail_width Thumbnail width, if known
//@thumbnail_height Thumbnail height, if known
//@reply_markup The message reply markup; pass null if none. Must be of the type replyMarkupInlineKeyboard or null
//@input_message_content The content of the message to be sent. Must be one of the following types: inputMessageText, inputMessageRichMessage,
//-inputMessageInvoice, inputMessageLiveLocation, inputMessageLocation, inputMessageVenue, inputMessageWidget, inputMessageSharedWidget, or inputMessageContact
inputInlineQueryResultArticle id:string url:string title:string description:string thumbnail_url:string thumbnail_width:int32 thumbnail_height:int32 reply_markup:ReplyMarkup input_message_content:InputMessageContent = InputInlineQueryResult;

//@description Represents a link to an MP3 audio file
//@id Unique identifier of the query result
//@title Title of the audio file
//@performer Performer of the audio file
//@audio_url The URL of the audio file
//@audio_duration Audio file duration, in seconds
//@reply_markup The message reply markup; pass null if none. Must be of the type replyMarkupInlineKeyboard or null
//@input_message_content The content of the message to be sent. Must be one of the following types: inputMessageText, inputMessageRichMessage,
//-inputMessageAudio, inputMessageInvoice, inputMessageLiveLocation, inputMessageLocation, inputMessageVenue, inputMessageWidget, inputMessageSharedWidget, or inputMessageContact
inputInlineQueryResultAudio id:string title:string performer:string audio_url:string audio_duration:int32 reply_markup:ReplyMarkup input_message_content:InputMessageContent = InputInlineQueryResult;

//@description Represents a user contact
//@id Unique identifier of the query result
//@contact User contact
//@thumbnail_url URL of the result thumbnail, if it exists
//@thumbnail_width Thumbnail width, if known
//@thumbnail_height Thumbnail height, if known
//@reply_markup The message reply markup; pass null if none. Must be of the type replyMarkupInlineKeyboard or null
//@input_message_content The content of the message to be sent. Must be one of the following types: inputMessageText, inputMessageRichMessage,
//-inputMessageInvoice, inputMessageLiveLocation, inputMessageLocation, inputMessageVenue, inputMessageWidget, inputMessageSharedWidget, or inputMessageContact
inputInlineQueryResultContact id:string contact:contact thumbnail_url:string thumbnail_width:int32 thumbnail_height:int32 reply_markup:ReplyMarkup input_message_content:InputMessageContent = InputInlineQueryResult;

//@description Represents a link to a file
//@id Unique identifier of the query result
//@title Title of the resulting file
//@param_description Short description of the result, if known
//@document_url URL of the file
//@mime_type MIME type of the file content; only "application/pdf" and "application/zip" are currently allowed
//@thumbnail_url The URL of the file thumbnail, if it exists
//@thumbnail_width Width of the thumbnail
//@thumbnail_height Height of the thumbnail
//@reply_markup The message reply markup; pass null if none. Must be of the type replyMarkupInlineKeyboard or null
//@input_message_content The content of the message to be sent. Must be one of the following types: inputMessageText, inputMessageRichMessage,
//-inputMessageDocument, inputMessageInvoice, inputMessageLiveLocation, inputMessageLocation, inputMessageVenue, inputMessageWidget, inputMessageSharedWidget, or inputMessageContact
inputInlineQueryResultDocument id:string title:string description:string document_url:string mime_type:string thumbnail_url:string thumbnail_width:int32 thumbnail_height:int32 reply_markup:ReplyMarkup input_message_content:InputMessageContent = InputInlineQueryResult;

//@description Represents a game
//@id Unique identifier of the query result
//@game_short_name Short name of the game
//@reply_markup The message reply markup; pass null if none. Must be of the type replyMarkupInlineKeyboard or null
inputInlineQueryResultGame id:string game_short_name:string reply_markup:ReplyMarkup = InputInlineQueryResult;

//@description Represents a point on the map
//@id Unique identifier of the query result
//@location Location result
//@live_period Amount of time relative to the message sent time until the location can be updated, in seconds
//@title Title of the result
//@thumbnail_url URL of the result thumbnail, if it exists
//@thumbnail_width Thumbnail width, if known
//@thumbnail_height Thumbnail height, if known
//@reply_markup The message reply markup; pass null if none. Must be of the type replyMarkupInlineKeyboard or null
//@input_message_content The content of the message to be sent. Must be one of the following types: inputMessageText, inputMessageRichMessage,
//-inputMessageInvoice, inputMessageLiveLocation, inputMessageLocation, inputMessageVenue, inputMessageWidget, inputMessageSharedWidget, or inputMessageContact
inputInlineQueryResultLocation id:string location:location live_period:int32 title:string thumbnail_url:string thumbnail_width:int32 thumbnail_height:int32 reply_markup:ReplyMarkup input_message_content:InputMessageContent = InputInlineQueryResult;

//@description Represents a link to a JPEG image
//@id Unique identifier of the query result
//@title Title of the result, if known
//@param_description A short description of the result, if known
//@thumbnail_url URL of the photo thumbnail, if it exists
//@photo_url The URL of the JPEG photo (photo size must not exceed 5 MB)
//@photo_width Width of the photo
//@photo_height Height of the photo
//@reply_markup The message reply markup; pass null if none. Must be of the type replyMarkupInlineKeyboard or null
//@input_message_content The content of the message to be sent. Must be one of the following types: inputMessageText, inputMessageRichMessage,
//-inputMessagePhoto, inputMessageInvoice, inputMessageLiveLocation, inputMessageLocation, inputMessageVenue, inputMessageWidget, inputMessageSharedWidget, or inputMessageContact
inputInlineQueryResultPhoto id:string title:string description:string thumbnail_url:string photo_url:string photo_width:int32 photo_height:int32 reply_markup:ReplyMarkup input_message_content:InputMessageContent = InputInlineQueryResult;

//@description Represents a link to a WEBP, TGS, or WEBM sticker
//@id Unique identifier of the query result
//@thumbnail_url URL of the sticker thumbnail, if it exists
//@sticker_url The URL of the WEBP, TGS, or WEBM sticker (sticker file size must not exceed 5 MB)
//@sticker_width Width of the sticker
//@sticker_height Height of the sticker
//@reply_markup The message reply markup; pass null if none. Must be of the type replyMarkupInlineKeyboard or null
//@input_message_content The content of the message to be sent. Must be one of the following types: inputMessageText, inputMessageRichMessage,
//-inputMessageSticker, inputMessageInvoice, inputMessageLiveLocation, inputMessageLocation, inputMessageVenue, inputMessageWidget, inputMessageSharedWidget, or inputMessageContact
inputInlineQueryResultSticker id:string thumbnail_url:string sticker_url:string sticker_width:int32 sticker_height:int32 reply_markup:ReplyMarkup input_message_content:InputMessageContent = InputInlineQueryResult;

//@description Represents information about a venue
//@id Unique identifier of the query result
//@venue Venue result
//@thumbnail_url URL of the result thumbnail, if it exists
//@thumbnail_width Thumbnail width, if known
//@thumbnail_height Thumbnail height, if known
//@reply_markup The message reply markup; pass null if none. Must be of the type replyMarkupInlineKeyboard or null
//@input_message_content The content of the message to be sent. Must be one of the following types: inputMessageText, inputMessageRichMessage,
//-inputMessageInvoice, inputMessageLiveLocation, inputMessageLocation, inputMessageVenue, inputMessageWidget, inputMessageSharedWidget, or inputMessageContact
inputInlineQueryResultVenue id:string venue:venue thumbnail_url:string thumbnail_width:int32 thumbnail_height:int32 reply_markup:ReplyMarkup input_message_content:InputMessageContent = InputInlineQueryResult;

//@description Represents a link to a page containing an embedded video player or a video file
//@id Unique identifier of the query result
//@title Title of the result
//@param_description A short description of the result, if known
//@thumbnail_url The URL of the video thumbnail (JPEG), if it exists
//@video_url URL of the embedded video player or video file
//@mime_type MIME type of the content of the video URL; only "text/html" or "video/mp4" are currently supported
//@video_width Width of the video
//@video_height Height of the video
//@video_duration Video duration, in seconds
//@reply_markup The message reply markup; pass null if none. Must be of the type replyMarkupInlineKeyboard or null
//@input_message_content The content of the message to be sent. Must be one of the following types: inputMessageText, inputMessageRichMessage,
//-inputMessageVideo, inputMessageInvoice, inputMessageLiveLocation, inputMessageLocation, inputMessageVenue, inputMessageWidget, inputMessageSharedWidget, or inputMessageContact
inputInlineQueryResultVideo id:string title:string description:string thumbnail_url:string video_url:string mime_type:string video_width:int32 video_height:int32 video_duration:int32 reply_markup:ReplyMarkup input_message_content:InputMessageContent = InputInlineQueryResult;

//@description Represents a link to an Opus-encoded audio file within an OGG container, single-channel audio
//@id Unique identifier of the query result
//@title Title of the voice note
//@voice_note_url The URL of the voice note file
//@voice_note_duration Duration of the voice note, in seconds
//@reply_markup The message reply markup; pass null if none. Must be of the type replyMarkupInlineKeyboard or null
//@input_message_content The content of the message to be sent. Must be one of the following types: inputMessageText, inputMessageRichMessage,
//-inputMessageVoiceNote, inputMessageInvoice, inputMessageLiveLocation, inputMessageLocation, inputMessageVenue, inputMessageWidget, inputMessageSharedWidget, or inputMessageContact
inputInlineQueryResultVoiceNote id:string title:string voice_note_url:string voice_note_duration:int32 reply_markup:ReplyMarkup input_message_content:InputMessageContent = InputInlineQueryResult;


//@class InlineQueryResult @description Represents a single result of an inline query

//@description Represents a link to an article or web page
//@id Unique identifier of the query result
//@url URL of the result, if it exists
//@title Title of the result
//@param_description A short description of the result
//@thumbnail Result thumbnail in JPEG format; may be null
inlineQueryResultArticle id:string url:string title:string description:string thumbnail:thumbnail = InlineQueryResult;

//@description Represents a user contact
//@id Unique identifier of the query result
//@contact A user contact
//@thumbnail Result thumbnail in JPEG format; may be null
inlineQueryResultContact id:string contact:contact thumbnail:thumbnail = InlineQueryResult;

//@description Represents a point on the map
//@id Unique identifier of the query result
//@location Location result
//@title Title of the result
//@thumbnail Result thumbnail in JPEG format; may be null
inlineQueryResultLocation id:string location:location title:string thumbnail:thumbnail = InlineQueryResult;

//@description Represents information about a venue
//@id Unique identifier of the query result
//@venue Venue result
//@thumbnail Result thumbnail in JPEG format; may be null
inlineQueryResultVenue id:string venue:venue thumbnail:thumbnail = InlineQueryResult;

//@description Represents information about a game
//@id Unique identifier of the query result
//@game Game result
inlineQueryResultGame id:string game:game = InlineQueryResult;

//@description Represents an animation file
//@id Unique identifier of the query result
//@animation Animation file
//@title Animation title
inlineQueryResultAnimation id:string animation:animation title:string = InlineQueryResult;

//@description Represents an audio file
//@id Unique identifier of the query result
//@audio Audio file
inlineQueryResultAudio id:string audio:audio = InlineQueryResult;

//@description Represents a document
//@id Unique identifier of the query result
//@document Document
//@title Document title
//@param_description Document description
inlineQueryResultDocument id:string document:document title:string description:string = InlineQueryResult;

//@description Represents a photo
//@id Unique identifier of the query result
//@photo Photo
//@title Title of the result, if known
//@param_description A short description of the result, if known
inlineQueryResultPhoto id:string photo:photo title:string description:string = InlineQueryResult;

//@description Represents a sticker
//@id Unique identifier of the query result
//@sticker Sticker
inlineQueryResultSticker id:string sticker:sticker = InlineQueryResult;

//@description Represents a video
//@id Unique identifier of the query result
//@video Video
//@title Title of the video
//@param_description Description of the video
inlineQueryResultVideo id:string video:video title:string description:string = InlineQueryResult;

//@description Represents a voice note
//@id Unique identifier of the query result
//@voice_note Voice note
//@title Title of the voice note
inlineQueryResultVoiceNote id:string voice_note:voiceNote title:string = InlineQueryResult;


//@class InlineQueryResultsButtonType @description Represents type of button in the results of an inline query

//@description Describes the button that opens a private chat with the bot and sends a start message to the bot with the given parameter
//@parameter The parameter for the bot start message
inlineQueryResultsButtonTypeStartBot parameter:string = InlineQueryResultsButtonType;

//@description Describes the button that opens a Web App by calling getWebAppUrl @url An HTTP URL to pass to getWebAppUrl
inlineQueryResultsButtonTypeWebApp url:string = InlineQueryResultsButtonType;


//@description Represents a button to be shown above inline query results @text The text of the button @type Type of the button
inlineQueryResultsButton text:string type:InlineQueryResultsButtonType = InlineQueryResultsButton;


//@description Represents the results of the inline query. Use sendInlineQueryResultMessage to send the result of the query
//@inline_query_id Unique identifier of the inline query
//@button Button to be shown above inline query results; may be null
//@results Results of the query
//@next_offset The offset for the next request. If empty, then there are no more results
inlineQueryResults inline_query_id:int64 button:inlineQueryResultsButton results:vector<InlineQueryResult> next_offset:string = InlineQueryResults;


//@description Contains identifier of a sent guest message @id Unique identifier for the message
inlineMessageId id:string = InlineMessageId;

//@description Represents an inline message that can be sent via the bot
//@id Unique identifier for the message
//@expiration_date Point in time (Unix timestamp) when the message can't be used anymore
preparedInlineMessageId id:string expiration_date:int32 = PreparedInlineMessageId;

//@description Represents a ready-to-send inline message. Use sendInlineQueryResultMessage to send the message
//@inline_query_id Unique identifier of the inline query to pass to sendInlineQueryResultMessage
//@result Resulting inline message of the query
//@chat_types Types of the chats to which the message can be sent
preparedInlineMessage inline_query_id:int64 result:InlineQueryResult chat_types:targetChatTypes = PreparedInlineMessage;


//@class CallbackQueryPayload @description Represents a payload of a callback query

//@description The payload for a general callback button @data Data that was attached to the callback button
callbackQueryPayloadData data:bytes = CallbackQueryPayload;

//@description The payload for a callback button requiring a password
//@password The 2-step verification password for the current user
//@data Data that was attached to the callback button
callbackQueryPayloadDataWithPassword password:string data:bytes = CallbackQueryPayload;

//@description The payload for a game callback button @game_short_name A short name of the game that was attached to the callback button
callbackQueryPayloadGame game_short_name:string = CallbackQueryPayload;


//@description Contains a bot's answer to a callback query
//@text Text of the answer
//@show_alert True, if an alert must be shown to the user instead of a toast notification
//@url URL to be opened
callbackQueryAnswer text:string show_alert:Bool url:string = CallbackQueryAnswer;

//@description Describes the user's TON wallet used in a widget query
//@address Address of the wallet
//@gram_amount Balance of the wallet, in the smallest units of TON Grams
//@public_key Public key of the wallet; may be empty if unknown
//@state_init Serialized StateInit of the wallet contract; must be empty if and only if public_key is empty
widgetQueryWallet address:string gram_amount:int64 public_key:bytes state_init:bytes = WidgetQueryWallet;


//@class WidgetQueryType @description Describes type of widget query

//@description The query contains data for the bot @with_wallet True, if the TON wallet card of the user who sends the query is sent to the bot along with the query
widgetQueryTypeData with_wallet:Bool = WidgetQueryType;

//@description The query contains data signed by a TON wallet of the user who sends the query
//@wallet The wallet that signed the data
//@sign_data JSON-serialized signed data
widgetQueryTypeSignData wallet:widgetQueryWallet sign_data:string = WidgetQueryType;

//@description The query notifies the bot about a transaction sent from a TON wallet of the user who sends the query
//@wallet The wallet from which the transaction was sent
//@msg_hash Value of msg_hash of the transaction
widgetQueryTypeSentTransaction wallet:widgetQueryWallet msg_hash:string = WidgetQueryType;


//@description Contains an answer to a widget query @data Data returned by the bot
widgetQueryAnswer data:string = WidgetQueryAnswer;

//@description Contains public data of a widget
//@data Public data of the widget
//@poll_period The number of seconds after which the public data can be polled again
widgetPublicData data:string poll_period:int32 = WidgetPublicData;


//@description Contains the result of a custom request @result A JSON-serialized result
customRequestResult result:string = CustomRequestResult;


//@description Contains one row of the game high score table @position Position in the high score table @user_id User identifier @score User score
gameHighScore position:int32 user_id:int53 score:int32 = GameHighScore;

//@description Contains a list of game high scores @scores A list of game high scores
gameHighScores scores:vector<gameHighScore> = GameHighScores;


//@class ChatEventAction @description Represents a chat event

//@description A message was edited @old_message The original message before the edit @new_message The message after it was edited
chatEventMessageEdited old_message:message new_message:message = ChatEventAction;

//@description A message was deleted
//@message Deleted message
//@can_report_anti_spam_false_positive True, if the message deletion can be reported via reportSupergroupAntiSpamFalsePositive
chatEventMessageDeleted message:message can_report_anti_spam_false_positive:Bool = ChatEventAction;

//@description A message was pinned @message Pinned message
chatEventMessagePinned message:message = ChatEventAction;

//@description A message was unpinned @message Unpinned message
chatEventMessageUnpinned message:message = ChatEventAction;

//@description A poll in a message was stopped @message The message with the poll
chatEventPollStopped message:message = ChatEventAction;

//@description A new member joined the chat
chatEventMemberJoined = ChatEventAction;

//@description A new member joined the chat via an invite link
//@invite_link Invite link used to join the chat
//@via_chat_folder_invite_link True, if the user has joined the chat using an invite link for a chat folder
chatEventMemberJoinedByInviteLink invite_link:chatInviteLink via_chat_folder_invite_link:Bool = ChatEventAction;

//@description A new member was accepted to the chat by an administrator
//@approver_user_id User identifier of the chat administrator who approved the user join request
//@invite_link Invite link used to join the chat; may be null
chatEventMemberJoinedByRequest approver_user_id:int53 invite_link:chatInviteLink = ChatEventAction;

//@description A new chat member was invited @user_id New member user identifier @status New member status
chatEventMemberInvited user_id:int53 status:ChatMemberStatus = ChatEventAction;

//@description A member left the chat
chatEventMemberLeft = ChatEventAction;

//@description A chat member has gained/lost administrator status, or the list of their administrator privileges has changed
//@user_id Affected chat member user identifier
//@old_status Previous status of the chat member
//@new_status New status of the chat member
chatEventMemberPromoted user_id:int53 old_status:ChatMemberStatus new_status:ChatMemberStatus = ChatEventAction;

//@description A chat member was restricted/unrestricted or banned/unbanned, or the list of their restrictions has changed
//@member_id Affected chat member identifier
//@old_status Previous status of the chat member
//@new_status New status of the chat member
chatEventMemberRestricted member_id:MessageSender old_status:ChatMemberStatus new_status:ChatMemberStatus = ChatEventAction;

//@description A chat member tag has been changed @user_id Affected chat member user identifier @old_tag Previous tag of the chat member @new_tag New tag of the chat member
chatEventMemberTagChanged user_id:int53 old_tag:string new_tag:string = ChatEventAction;

//@description A chat member extended their subscription to the chat
//@user_id Affected chat member user identifier
//@old_status Previous status of the chat member
//@new_status New status of the chat member
chatEventMemberSubscriptionExtended user_id:int53 old_status:ChatMemberStatus new_status:ChatMemberStatus = ChatEventAction;

//@description The chat available reactions were changed @old_available_reactions Previous chat available reactions @new_available_reactions New chat available reactions
chatEventAvailableReactionsChanged old_available_reactions:ChatAvailableReactions new_available_reactions:ChatAvailableReactions = ChatEventAction;

//@description The chat background was changed @old_background Previous background; may be null if none @new_background New background; may be null if none
chatEventBackgroundChanged old_background:chatBackground new_background:chatBackground = ChatEventAction;

//@description The chat description was changed @old_description Previous chat description @new_description New chat description
chatEventDescriptionChanged old_description:string new_description:string = ChatEventAction;

//@description The chat emoji status was changed @old_emoji_status Previous emoji status; may be null if none @new_emoji_status New emoji status; may be null if none
chatEventEmojiStatusChanged old_emoji_status:emojiStatus new_emoji_status:emojiStatus = ChatEventAction;

//@description The linked chat of a supergroup was changed @old_linked_chat_id Previous supergroup linked chat identifier @new_linked_chat_id New supergroup linked chat identifier
chatEventLinkedChatChanged old_linked_chat_id:int53 new_linked_chat_id:int53 = ChatEventAction;

//@description The supergroup location was changed @old_location Previous location; may be null @new_location New location; may be null
chatEventLocationChanged old_location:chatLocation new_location:chatLocation = ChatEventAction;

//@description The message auto-delete timer was changed
//@old_message_auto_delete_time Previous value of message_auto_delete_time
//@new_message_auto_delete_time New value of message_auto_delete_time
chatEventMessageAutoDeleteTimeChanged old_message_auto_delete_time:int32 new_message_auto_delete_time:int32 = ChatEventAction;

//@description The chat permissions were changed @old_permissions Previous chat permissions @new_permissions New chat permissions
chatEventPermissionsChanged old_permissions:chatPermissions new_permissions:chatPermissions = ChatEventAction;

//@description The chat photo was changed @old_photo Previous chat photo value; may be null @new_photo New chat photo value; may be null
chatEventPhotoChanged old_photo:chatPhoto new_photo:chatPhoto = ChatEventAction;

//@description The slow_mode_delay setting of a supergroup was changed
//@old_slow_mode_delay Previous value of slow_mode_delay, in seconds
//@new_slow_mode_delay New value of slow_mode_delay, in seconds
chatEventSlowModeDelayChanged old_slow_mode_delay:int32 new_slow_mode_delay:int32 = ChatEventAction;

//@description The supergroup sticker set was changed
//@old_sticker_set_id Previous identifier of the chat sticker set; 0 if none
//@new_sticker_set_id New identifier of the chat sticker set; 0 if none
chatEventStickerSetChanged old_sticker_set_id:int64 new_sticker_set_id:int64 = ChatEventAction;

//@description The supergroup sticker set with allowed custom emoji was changed
//@old_sticker_set_id Previous identifier of the chat sticker set; 0 if none
//@new_sticker_set_id New identifier of the chat sticker set; 0 if none
chatEventCustomEmojiStickerSetChanged old_sticker_set_id:int64 new_sticker_set_id:int64 = ChatEventAction;

//@description The chat title was changed @old_title Previous chat title @new_title New chat title
chatEventTitleChanged old_title:string new_title:string = ChatEventAction;

//@description The chat editable username was changed @old_username Previous chat username @new_username New chat username
chatEventUsernameChanged old_username:string new_username:string = ChatEventAction;

//@description The chat active usernames were changed @old_usernames Previous list of active usernames @new_usernames New list of active usernames
chatEventActiveUsernamesChanged old_usernames:vector<string> new_usernames:vector<string> = ChatEventAction;

//@description The chat accent color or background custom emoji were changed
//@old_accent_color_id Previous identifier of chat accent color
//@old_background_custom_emoji_id Previous identifier of the custom emoji; 0 if none
//@new_accent_color_id New identifier of chat accent color
//@new_background_custom_emoji_id New identifier of the custom emoji; 0 if none
chatEventAccentColorChanged old_accent_color_id:int32 old_background_custom_emoji_id:int64 new_accent_color_id:int32 new_background_custom_emoji_id:int64 = ChatEventAction;

//@description The chat's profile accent color or profile background custom emoji were changed
//@old_profile_accent_color_id Previous identifier of the chat's profile accent color; -1 if none
//@old_profile_background_custom_emoji_id Previous identifier of the custom emoji; 0 if none
//@new_profile_accent_color_id New identifier of the chat's profile accent color; -1 if none
//@new_profile_background_custom_emoji_id New identifier of the custom emoji; 0 if none
chatEventProfileAccentColorChanged old_profile_accent_color_id:int32 old_profile_background_custom_emoji_id:int64 new_profile_accent_color_id:int32 new_profile_background_custom_emoji_id:int64 = ChatEventAction;

//@description The has_protected_content setting of a chat was toggled @has_protected_content New value of has_protected_content
chatEventHasProtectedContentToggled has_protected_content:Bool = ChatEventAction;

//@description The can_invite_users permission of a supergroup chat was toggled @can_invite_users New value of the can_invite_users permission
chatEventInvitesToggled can_invite_users:Bool = ChatEventAction;

//@description The is_all_history_available setting of a supergroup was toggled @is_all_history_available New value of is_all_history_available
chatEventIsAllHistoryAvailableToggled is_all_history_available:Bool = ChatEventAction;

//@description The has_aggressive_anti_spam_enabled setting of a supergroup was toggled @has_aggressive_anti_spam_enabled New value of has_aggressive_anti_spam_enabled
chatEventHasAggressiveAntiSpamEnabledToggled has_aggressive_anti_spam_enabled:Bool = ChatEventAction;

//@description The sign_messages setting of a channel was toggled @sign_messages New value of sign_messages
chatEventSignMessagesToggled sign_messages:Bool = ChatEventAction;

//@description The show_message_sender setting of a channel was toggled @show_message_sender New value of show_message_sender
chatEventShowMessageSenderToggled show_message_sender:Bool = ChatEventAction;

//@description The has_automatic_translation setting of a channel was toggled @has_automatic_translation New value of has_automatic_translation
chatEventAutomaticTranslationToggled has_automatic_translation:Bool = ChatEventAction;

//@description A chat invite link was edited @old_invite_link Previous information about the invite link @new_invite_link New information about the invite link
chatEventInviteLinkEdited old_invite_link:chatInviteLink new_invite_link:chatInviteLink = ChatEventAction;

//@description A chat invite link was revoked @invite_link The invite link
chatEventInviteLinkRevoked invite_link:chatInviteLink = ChatEventAction;

//@description A revoked chat invite link was deleted @invite_link The invite link
chatEventInviteLinkDeleted invite_link:chatInviteLink = ChatEventAction;

//@description A video chat was created @group_call_id Identifier of the video chat. The video chat can be received through the method getGroupCall
chatEventVideoChatCreated group_call_id:int32 = ChatEventAction;

//@description A video chat was ended @group_call_id Identifier of the video chat. The video chat can be received through the method getGroupCall
chatEventVideoChatEnded group_call_id:int32 = ChatEventAction;

//@description The mute_new_participants setting of a video chat was toggled @mute_new_participants New value of the mute_new_participants setting
chatEventVideoChatMuteNewParticipantsToggled mute_new_participants:Bool = ChatEventAction;

//@description A video chat participant was muted or unmuted @participant_id Identifier of the affected group call participant @is_muted New value of is_muted
chatEventVideoChatParticipantIsMutedToggled participant_id:MessageSender is_muted:Bool = ChatEventAction;

//@description A video chat participant's volume level was changed
//@participant_id Identifier of the affected group call participant
//@volume_level New value of volume_level; 1-20000 in hundredths of a percent
chatEventVideoChatParticipantVolumeLevelChanged participant_id:MessageSender volume_level:int32 = ChatEventAction;

//@description The is_forum setting of a supergroup was toggled @is_forum New value of is_forum
chatEventIsForumToggled is_forum:Bool = ChatEventAction;

//@description A new forum topic was created @topic_info Information about the topic
chatEventForumTopicCreated topic_info:forumTopicInfo = ChatEventAction;

//@description A forum topic was edited @old_topic_info Old information about the topic @new_topic_info New information about the topic
chatEventForumTopicEdited old_topic_info:forumTopicInfo new_topic_info:forumTopicInfo = ChatEventAction;

//@description A forum topic was closed or reopened @topic_info New information about the topic
chatEventForumTopicToggleIsClosed topic_info:forumTopicInfo = ChatEventAction;

//@description The General forum topic was hidden or unhidden @topic_info New information about the topic
chatEventForumTopicToggleIsHidden topic_info:forumTopicInfo = ChatEventAction;

//@description A forum topic was deleted @topic_info Information about the topic
chatEventForumTopicDeleted topic_info:forumTopicInfo = ChatEventAction;

//@description A pinned forum topic was changed
//@old_topic_info Information about the old pinned topic; may be null
//@new_topic_info Information about the new pinned topic; may be null
chatEventForumTopicPinned old_topic_info:forumTopicInfo new_topic_info:forumTopicInfo = ChatEventAction;

//@description Represents a chat event
//@id Chat event identifier
//@date Point in time (Unix timestamp) when the event happened
//@member_id Identifier of the user or chat that performed the action
//@action The action
chatEvent id:int64 date:int32 member_id:MessageSender action:ChatEventAction = ChatEvent;

//@description Contains a list of chat events @events List of events
chatEvents events:vector<chatEvent> = ChatEvents;

//@description Represents a set of filters used to obtain a chat event log
//@message_edits True, if message edits need to be returned
//@message_deletions True, if message deletions need to be returned
//@message_pins True, if pin/unpin events need to be returned
//@member_joins True, if members joining events need to be returned
//@member_leaves True, if members leaving events need to be returned
//@member_invites True, if invited member events need to be returned
//@member_promotions True, if member promotion/demotion events need to be returned
//@member_restrictions True, if member restricted/unrestricted/banned/unbanned events need to be returned
//@member_tag_changes True, if member tag and custom title change events need to be returned
//@info_changes True, if changes in chat information need to be returned
//@setting_changes True, if changes in chat settings need to be returned
//@invite_link_changes True, if changes to invite links need to be returned
//@video_chat_changes True, if video chat actions need to be returned
//@forum_changes True, if forum-related actions need to be returned
//@subscription_extensions True, if subscription extensions need to be returned
chatEventLogFilters message_edits:Bool message_deletions:Bool message_pins:Bool member_joins:Bool member_leaves:Bool member_invites:Bool member_promotions:Bool member_restrictions:Bool member_tag_changes:Bool info_changes:Bool setting_changes:Bool invite_link_changes:Bool video_chat_changes:Bool forum_changes:Bool subscription_extensions:Bool = ChatEventLogFilters;


//@class LanguagePackStringValue @description Represents the value of a string in a language pack

//@description An ordinary language pack string @value String value
languagePackStringValueOrdinary value:string = LanguagePackStringValue;

//@description A language pack string that has different forms based on the number of some object it mentions.
//-See https://www.unicode.org/cldr/charts/latest/supplemental/language_plural_rules.html for more information
//@zero_value Value for zero objects
//@one_value Value for one object
//@two_value Value for two objects
//@few_value Value for few objects
//@many_value Value for many objects
//@other_value Default value
languagePackStringValuePluralized zero_value:string one_value:string two_value:string few_value:string many_value:string other_value:string = LanguagePackStringValue;

//@description A deleted language pack string; the value must be taken from the built-in English language pack
languagePackStringValueDeleted = LanguagePackStringValue;


//@description Represents one language pack string @key String key @value String value; pass null if the string needs to be taken from the built-in English language pack
languagePackString key:string value:LanguagePackStringValue = LanguagePackString;

//@description Contains a list of language pack strings @strings A list of language pack strings
languagePackStrings strings:vector<languagePackString> = LanguagePackStrings;

//@description Contains information about a language pack
//@id Unique language pack identifier
//@base_language_pack_id Identifier of a base language pack; may be empty. If a string is missing in the language pack, then it must be fetched from the base language pack.
//-Unsupported in custom language packs
//@name Language name
//@native_name Name of the language in that language
//@plural_code A language code to be used to apply plural forms. See https://www.unicode.org/cldr/charts/latest/supplemental/language_plural_rules.html for more information
//@is_official True, if the language pack is official
//@is_rtl True, if the language pack strings are RTL
//@is_beta True, if the language pack is a beta language pack
//@is_installed True, if the language pack is installed by the current user
//@total_string_count Total number of non-deleted strings from the language pack
//@translated_string_count Total number of translated strings from the language pack
//@local_string_count Total number of non-deleted strings from the language pack available locally
//@translation_url Link to the language translation interface; empty for custom local language packs
languagePackInfo id:string base_language_pack_id:string name:string native_name:string plural_code:string is_official:Bool is_rtl:Bool is_beta:Bool is_installed:Bool total_string_count:int32 translated_string_count:int32 local_string_count:int32 translation_url:string = LanguagePackInfo;

//@description Contains information about the current localization target @language_packs List of available language packs for this application
localizationTargetInfo language_packs:vector<languagePackInfo> = LocalizationTargetInfo;


//@class PremiumLimitType @description Describes type of limit increased for Premium users

//@description The maximum number of joined supergroups and channels
premiumLimitTypeSupergroupCount = PremiumLimitType;

//@description The maximum number of pinned chats in the main chat list
premiumLimitTypePinnedChatCount = PremiumLimitType;

//@description The maximum number of created public chats
premiumLimitTypeCreatedPublicChatCount = PremiumLimitType;

//@description The maximum number of saved animations
premiumLimitTypeSavedAnimationCount = PremiumLimitType;

//@description The maximum number of favorite stickers
premiumLimitTypeFavoriteStickerCount = PremiumLimitType;

//@description The maximum number of chat folders
premiumLimitTypeChatFolderCount = PremiumLimitType;

//@description The maximum number of pinned and always included or always excluded chats in a chat folder
premiumLimitTypeChatFolderChosenChatCount = PremiumLimitType;

//@description The maximum number of pinned chats in the archive chat list
premiumLimitTypePinnedArchivedChatCount = PremiumLimitType;

//@description The maximum number of pinned Saved Messages topics
premiumLimitTypePinnedSavedMessagesTopicCount = PremiumLimitType;

//@description The maximum length of text of sent messages
premiumLimitTypeMessageTextLength = PremiumLimitType;

//@description The maximum length of sent media captions
premiumLimitTypeCaptionLength = PremiumLimitType;

//@description The maximum length of the user's bio
premiumLimitTypeBioLength = PremiumLimitType;

//@description The maximum number of invite links for a chat folder
premiumLimitTypeChatFolderInviteLinkCount = PremiumLimitType;

//@description The maximum number of added shareable chat folders
premiumLimitTypeShareableChatFolderCount = PremiumLimitType;

//@description The maximum number of active stories
premiumLimitTypeActiveStoryCount = PremiumLimitType;

//@description The maximum number of stories posted per week
premiumLimitTypeWeeklyPostedStoryCount = PremiumLimitType;

//@description The maximum number of stories posted per month
premiumLimitTypeMonthlyPostedStoryCount = PremiumLimitType;

//@description The maximum length of captions of posted stories
premiumLimitTypeStoryCaptionLength = PremiumLimitType;

//@description The maximum number of suggested reaction areas on a story
premiumLimitTypeStorySuggestedReactionAreaCount = PremiumLimitType;

//@description The maximum number of received similar chats
premiumLimitTypeSimilarChatCount = PremiumLimitType;

//@description The maximum number of owned bots
premiumLimitTypeOwnedBotCount = PremiumLimitType;

//@description The maximum number of added text composition styles
premiumLimitTypeCustomTextCompositionStyleCount = PremiumLimitType;


//@class PremiumFeature @description Describes a feature available to Premium users

//@description Increased limits
premiumFeatureIncreasedLimits = PremiumFeature;

//@description Increased maximum upload file size
premiumFeatureIncreasedUploadFileSize = PremiumFeature;

//@description Improved download speed
premiumFeatureImprovedDownloadSpeed = PremiumFeature;

//@description The ability to convert voice notes to text
premiumFeatureVoiceRecognition = PremiumFeature;

//@description Disabled ads
premiumFeatureDisabledAds = PremiumFeature;

//@description Allowed to use more reactions
premiumFeatureUniqueReactions = PremiumFeature;

//@description Allowed to use premium stickers with unique effects
premiumFeatureUniqueStickers = PremiumFeature;

//@description Allowed to use custom emoji stickers in message texts and captions
premiumFeatureCustomEmoji = PremiumFeature;

//@description Ability to change the position of the main chat list, archive and mute all new chats from non-contacts, and completely disable notifications about the user's contacts joining Telegram
premiumFeatureAdvancedChatManagement = PremiumFeature;

//@description A badge in the user's profile
premiumFeatureProfileBadge = PremiumFeature;

//@description The ability to show an emoji status along with the user's name
premiumFeatureEmojiStatus = PremiumFeature;

//@description Profile photo animation on message and chat screens
premiumFeatureAnimatedProfilePhoto = PremiumFeature;

//@description The ability to set a custom emoji as a forum topic icon
premiumFeatureForumTopicIcon = PremiumFeature;

//@description Allowed to set premium application icons
premiumFeatureAppIcons = PremiumFeature;

//@description Allowed to translate chat messages in real time
premiumFeatureRealTimeChatTranslation = PremiumFeature;

//@description Allowed to use many additional features for stories
premiumFeatureUpgradedStories = PremiumFeature;

//@description The ability to boost chats
premiumFeatureChatBoost = PremiumFeature;

//@description The ability to choose an accent color for replies and the user profile
premiumFeatureAccentColor = PremiumFeature;

//@description The ability to set a private chat background for both users
premiumFeatureBackgroundForBoth = PremiumFeature;

//@description The ability to use tags in Saved Messages
premiumFeatureSavedMessagesTags = PremiumFeature;

//@description The ability to disallow incoming voice and video note messages in private chats using setUserPrivacySettingRules with userPrivacySettingAllowPrivateVoiceAndVideoNoteMessages
//-and to restrict incoming messages from non-contacts using setNewChatPrivacySettings
premiumFeatureMessagePrivacy = PremiumFeature;

//@description The ability to view last seen and read times of other users even if they can't view last seen or read time for the current user
premiumFeatureLastSeenTimes = PremiumFeature;

//@description The ability to use Business features
premiumFeatureBusiness = PremiumFeature;

//@description The ability to use all available message effects
premiumFeatureMessageEffects = PremiumFeature;

//@description The ability to create and use checklist messages
premiumFeatureChecklists = PremiumFeature;

//@description The ability to require a payment for incoming messages in new chats
premiumFeaturePaidMessages = PremiumFeature;

//@description The ability to enable content protection in private chats
premiumFeatureProtectPrivateChatContent = PremiumFeature;

//@description The ability to compose text with AI
premiumFeatureTextComposition = PremiumFeature;

//@description The ability to send rich messages
premiumFeatureRichMessages = PremiumFeature;


//@class BusinessFeature @description Describes a feature available to Business user accounts

//@description The ability to set the location
businessFeatureLocation = BusinessFeature;

//@description The ability to set opening hours
businessFeatureOpeningHours = BusinessFeature;

//@description The ability to use quick replies
businessFeatureQuickReplies = BusinessFeature;

//@description The ability to set up a greeting message
businessFeatureGreetingMessage = BusinessFeature;

//@description The ability to set up an away message
businessFeatureAwayMessage = BusinessFeature;

//@description The ability to create links to the business account with predefined message text
businessFeatureAccountLinks = BusinessFeature;

//@description The ability to customize the start page
businessFeatureStartPage = BusinessFeature;

//@description The ability to connect a bot to the account
businessFeatureBots = BusinessFeature;

//@description The ability to show an emoji status along with the business name
businessFeatureEmojiStatus = BusinessFeature;

//@description The ability to display folder names for each chat in the chat list
businessFeatureChatFolderTags = BusinessFeature;

//@description Allowed to use many additional features for stories
businessFeatureUpgradedStories = BusinessFeature;


//@class PremiumStoryFeature @description Describes a story feature available to Premium users

//@description Stories of the current user are displayed before stories of non-Premium contacts, supergroups, and channels
premiumStoryFeaturePriorityOrder = PremiumStoryFeature;

//@description The ability to hide the fact that the user viewed others' stories
premiumStoryFeatureStealthMode = PremiumStoryFeature;

//@description The ability to check who opened the current user's stories after they expire
premiumStoryFeaturePermanentViewsHistory = PremiumStoryFeature;

//@description The ability to set a custom expiration duration for stories
premiumStoryFeatureCustomExpirationDuration = PremiumStoryFeature;

//@description The ability to save others' unprotected stories
premiumStoryFeatureSaveStories = PremiumStoryFeature;

//@description The ability to use links and formatting in story captions and to use inputStoryAreaTypeLink areas
premiumStoryFeatureLinksAndFormatting = PremiumStoryFeature;

//@description The ability to choose better quality for viewed stories
premiumStoryFeatureVideoQuality = PremiumStoryFeature;


//@description Contains information about a limit increased for Premium users
//@type The type of the limit
//@default_value Default value of the limit
//@premium_value Value of the limit for Premium users
premiumLimit type:PremiumLimitType default_value:int32 premium_value:int32 = PremiumLimit;

//@description Contains information about features available to Premium users
//@features The list of available features
//@limits The list of limits increased for Premium users
//@payment_link An internal link to be opened to pay for Telegram Premium if store payment isn't possible; may be null if direct payment isn't available
premiumFeatures features:vector<PremiumFeature> limits:vector<premiumLimit> payment_link:InternalLinkType = PremiumFeatures;

//@description Contains information about features available to Business user accounts @features The list of available business features
businessFeatures features:vector<BusinessFeature> = BusinessFeatures;


//@class PremiumSource @description Describes a source from which the Premium features screen is opened

//@description A limit was exceeded @limit_type Type of the exceeded limit
premiumSourceLimitExceeded limit_type:PremiumLimitType = PremiumSource;

//@description A user tried to use a Premium feature @feature The used feature
premiumSourceFeature feature:PremiumFeature = PremiumSource;

//@description A user tried to use a Business feature @feature The used feature; pass null if no specific feature was used
premiumSourceBusinessFeature feature:BusinessFeature = PremiumSource;

//@description A user tried to use a Premium story feature @feature The used feature
premiumSourceStoryFeature feature:PremiumStoryFeature = PremiumSource;

//@description A user opened an internal link of the type internalLinkTypePremiumFeaturesPage @referrer The referrer from the link
premiumSourceLink referrer:string = PremiumSource;

//@description A user opened the Premium features screen from settings
premiumSourceSettings = PremiumSource;


//@description Describes a promotion animation for a Premium feature @feature Premium feature @animation Promotion animation for the feature
premiumFeaturePromotionAnimation feature:PremiumFeature animation:animation = PremiumFeaturePromotionAnimation;

//@description Describes a promotion animation for a Business feature @feature Business feature @animation Promotion animation for the feature
businessFeaturePromotionAnimation feature:BusinessFeature animation:animation = BusinessFeaturePromotionAnimation;

//@description Contains state of Telegram Premium subscription and promotion videos for Premium features
//@state Text description of the state of the current Premium subscription; may be empty if the current user has no Telegram Premium subscription
//@payment_options The list of available options for buying Telegram Premium
//@animations The list of available promotion animations for Premium features
//@business_animations The list of available promotion animations for Business features
premiumState state:formattedText payment_options:vector<premiumStatePaymentOption> animations:vector<premiumFeaturePromotionAnimation> business_animations:vector<businessFeaturePromotionAnimation> = PremiumState;


//@class StorePaymentPurpose @description Describes a purpose of an in-store payment

//@description The user subscribing to Telegram Premium
//@is_restore Pass true if this is a restore of a Telegram Premium purchase; only for the App Store
//@is_upgrade Pass true if this is an upgrade from a monthly subscription to a yearly subscription; only for the App Store
storePaymentPurposePremiumSubscription is_restore:Bool is_upgrade:Bool = StorePaymentPurpose;

//@description The user gifting Telegram Premium to another user
//@currency ISO 4217 currency code of the payment currency
//@amount Paid amount, in the smallest units of the currency
//@user_id Identifier of the user who will receive Telegram Premium
//@text Text to show along with the gift codes; 0-getOption("gift_text_length_max") characters. Only Bold, Italic, Underline, Strikethrough, Spoiler, CustomEmoji, and DateTime entities are allowed
storePaymentPurposePremiumGift currency:string amount:int53 user_id:int53 text:formattedText = StorePaymentPurpose;

//@description The user boosting a chat by creating Telegram Premium gift codes for other users
//@boosted_chat_id Identifier of the supergroup or channel chat that will be automatically boosted by the users for the duration of the Premium subscription and that is administered by the user
//@currency ISO 4217 currency code of the payment currency
//@amount Paid amount, in the smallest units of the currency
//@user_ids Identifiers of the users who can activate the gift codes
//@text Text to show along with the gift codes; 0-getOption("gift_text_length_max") characters. Only Bold, Italic, Underline, Strikethrough, Spoiler, CustomEmoji, and DateTime entities are allowed
storePaymentPurposePremiumGiftCodes boosted_chat_id:int53 currency:string amount:int53 user_ids:vector<int53> text:formattedText = StorePaymentPurpose;

//@description The user creating a Telegram Premium giveaway
//@parameters Giveaway parameters
//@currency ISO 4217 currency code of the payment currency
//@amount Paid amount, in the smallest units of the currency
storePaymentPurposePremiumGiveaway parameters:giveawayParameters currency:string amount:int53 = StorePaymentPurpose;

//@description The user creating a Telegram Star giveaway
//@parameters Giveaway parameters
//@currency ISO 4217 currency code of the payment currency
//@amount Paid amount, in the smallest units of the currency
//@winner_count The number of users to receive Telegram Stars
//@star_count The number of Telegram Stars to be distributed through the giveaway
storePaymentPurposeStarGiveaway parameters:giveawayParameters currency:string amount:int53 winner_count:int32 star_count:int53 = StorePaymentPurpose;

//@description The user buying Telegram Stars
//@currency ISO 4217 currency code of the payment currency
//@amount Paid amount, in the smallest units of the currency
//@star_count Number of bought Telegram Stars
//@chat_id Identifier of the chat that is supposed to receive the Telegram Stars; pass 0 if none
storePaymentPurposeStars currency:string amount:int53 star_count:int53 chat_id:int53 = StorePaymentPurpose;

//@description The user buying Telegram Stars for other users
//@user_id Identifier of the user to whom Telegram Stars are gifted
//@currency ISO 4217 currency code of the payment currency
//@amount Paid amount, in the smallest units of the currency
//@star_count Number of bought Telegram Stars
storePaymentPurposeGiftedStars user_id:int53 currency:string amount:int53 star_count:int53 = StorePaymentPurpose;


//@class StoreTransaction @description Describes an in-store transaction

//@description A purchase through the App Store @receipt App Store receipt
storeTransactionAppStore receipt:bytes = StoreTransaction;

//@description A purchase through Google Play
//@package_name Application package name
//@store_product_id Identifier of the purchased store product
//@purchase_token Google Play purchase token
storeTransactionGooglePlay package_name:string store_product_id:string purchase_token:string = StoreTransaction;


//@class TelegramPaymentPurpose @description Describes a purpose of a payment toward Telegram

//@description The user gifting Telegram Premium to another user
//@currency ISO 4217 currency code of the payment currency, or "XTR" for payments in Telegram Stars
//@amount Paid amount, in the smallest units of the currency
//@user_id Identifier of the user who will receive Telegram Premium
//@month_count Number of months the Telegram Premium subscription will be active for the user
//@text Text to show to the user receiving Telegram Premium; 0-getOption("gift_text_length_max") characters.
//-Only Bold, Italic, Underline, Strikethrough, Spoiler, CustomEmoji, and DateTime entities are allowed
telegramPaymentPurposePremiumGift currency:string amount:int53 user_id:int53 month_count:int32 text:formattedText = TelegramPaymentPurpose;

//@description The user boosting a chat by creating Telegram Premium gift codes for other users
//@boosted_chat_id Identifier of the supergroup or channel chat that will be automatically boosted by the users for the duration of the Premium subscription and that is administered by the user
//@currency ISO 4217 currency code of the payment currency
//@amount Paid amount, in the smallest units of the currency
//@user_ids Identifiers of the users who can activate the gift codes
//@month_count Number of months the Telegram Premium subscription will be active for the users
//@text Text to show along with the gift codes; 0-getOption("gift_text_length_max") characters. Only Bold, Italic, Underline, Strikethrough, Spoiler, CustomEmoji, and DateTime entities are allowed
telegramPaymentPurposePremiumGiftCodes boosted_chat_id:int53 currency:string amount:int53 user_ids:vector<int53> month_count:int32 text:formattedText = TelegramPaymentPurpose;

//@description The user creating a Telegram Premium giveaway
//@parameters Giveaway parameters
//@currency ISO 4217 currency code of the payment currency
//@amount Paid amount, in the smallest units of the currency
//@winner_count Number of users who will be able to activate the gift codes
//@month_count Number of months the Telegram Premium subscription will be active for the users
telegramPaymentPurposePremiumGiveaway parameters:giveawayParameters currency:string amount:int53 winner_count:int32 month_count:int32 = TelegramPaymentPurpose;

//@description The user buying Telegram Stars
//@currency ISO 4217 currency code of the payment currency
//@amount Paid amount, in the smallest units of the currency
//@star_count Number of bought Telegram Stars
//@chat_id Identifier of the chat that is supposed to receive the Telegram Stars; pass 0 if none. If non-zero and getOption("star_top_up_disabled"),
//-then the payment isn't allowed and the user can't buy Telegram Stars in this place
telegramPaymentPurposeStars currency:string amount:int53 star_count:int53 chat_id:int53 = TelegramPaymentPurpose;

//@description The user buying Telegram Stars for other users
//@user_id Identifier of the user to whom Telegram Stars are gifted
//@currency ISO 4217 currency code of the payment currency
//@amount Paid amount, in the smallest units of the currency
//@star_count Number of bought Telegram Stars
telegramPaymentPurposeGiftedStars user_id:int53 currency:string amount:int53 star_count:int53 = TelegramPaymentPurpose;

//@description The user creating a Telegram Star giveaway
//@parameters Giveaway parameters
//@currency ISO 4217 currency code of the payment currency
//@amount Paid amount, in the smallest units of the currency
//@winner_count The number of users to receive Telegram Stars
//@star_count The number of Telegram Stars to be distributed through the giveaway
telegramPaymentPurposeStarGiveaway parameters:giveawayParameters currency:string amount:int53 winner_count:int32 star_count:int53 = TelegramPaymentPurpose;

//@description The user joins a chat and subscribes to regular payments in Telegram Stars @invite_link Invite link to use
telegramPaymentPurposeJoinChat invite_link:string = TelegramPaymentPurpose;


//@class DeviceToken @description Represents data needed to subscribe to push notifications through the registerDevice method.
//-To use a specific push notification service, the correct application platform must be specified and valid server authentication data must be uploaded at https://my.telegram.org

//@description A token for Firebase Cloud Messaging
//@token Device registration token; may be empty to deregister a device
//@encrypt True, if push notifications must be additionally encrypted
deviceTokenFirebaseCloudMessaging token:string encrypt:Bool = DeviceToken;

//@description A token for the Apple Push Notification service @device_token Device token; may be empty to deregister a device @is_app_sandbox True, if App Sandbox is enabled
deviceTokenApplePush device_token:string is_app_sandbox:Bool = DeviceToken;

//@description A token for the Apple Push Notification service VoIP notifications
//@device_token Device token; may be empty to deregister a device
//@is_app_sandbox True, if App Sandbox is enabled
//@encrypt True, if push notifications must be additionally encrypted
deviceTokenApplePushVoIP device_token:string is_app_sandbox:Bool encrypt:Bool = DeviceToken;

//@description A token for Windows Push Notification Services @access_token The access token that will be used to send notifications; may be empty to deregister a device
deviceTokenWindowsPush access_token:string = DeviceToken;

//@description A token for Microsoft Push Notification Service @channel_uri Push notification channel URI; may be empty to deregister a device
deviceTokenMicrosoftPush channel_uri:string = DeviceToken;

//@description A token for Microsoft Push Notification Service VoIP channel @channel_uri Push notification channel URI; may be empty to deregister a device
deviceTokenMicrosoftPushVoIP channel_uri:string = DeviceToken;

//@description A token for the web Push API
//@endpoint Absolute URL exposed by the push service where the application server can send push messages; may be empty to deregister a device
//@p256dh_base64url Base64url-encoded P-256 elliptic curve Diffie-Hellman public key
//@auth_base64url Base64url-encoded authentication secret
deviceTokenWebPush endpoint:string p256dh_base64url:string auth_base64url:string = DeviceToken;

//@description A token for the Simple Push API for Firefox OS
//@endpoint Absolute URL exposed by the push service where the application server can send push messages; may be empty to deregister a device
deviceTokenSimplePush endpoint:string = DeviceToken;

//@description A token for the Ubuntu Push Client service @token Token; may be empty to deregister a device
deviceTokenUbuntuPush token:string = DeviceToken;

//@description A token for BlackBerry Push Service @token Token; may be empty to deregister a device
deviceTokenBlackBerryPush token:string = DeviceToken;

//@description A token for Tizen Push Service @reg_id Push service registration identifier; may be empty to deregister a device
deviceTokenTizenPush reg_id:string = DeviceToken;

//@description A token for HUAWEI Push Service
//@token Device registration token; may be empty to deregister a device
//@encrypt True, if push notifications must be additionally encrypted
deviceTokenHuaweiPush token:string encrypt:Bool = DeviceToken;


//@description Contains a globally unique push receiver identifier, which can be used to identify which account has received a push notification
//@id The globally unique identifier of the push notification subscription
pushReceiverId id:int64 = PushReceiverId;


//@class BackgroundFill @description Describes a fill of a background

//@description Describes a solid fill of a background @color A color of the background in the RGB format
backgroundFillSolid color:int32 = BackgroundFill;

//@description Describes a gradient fill of a background
//@top_color A top color of the background in the RGB format
//@bottom_color A bottom color of the background in the RGB format
//@rotation_angle Clockwise rotation angle of the gradient, in degrees; 0-359. Must always be divisible by 45
backgroundFillGradient top_color:int32 bottom_color:int32 rotation_angle:int32 = BackgroundFill;

//@description Describes a freeform gradient fill of a background @colors A list of 3 or 4 colors of the freeform gradient in the RGB format
backgroundFillFreeformGradient colors:vector<int32> = BackgroundFill;


//@class BackgroundType @description Describes the type of background

//@description A wallpaper in JPEG format
//@is_blurred True, if the wallpaper must be downscaled to fit in a 450x450 square and then box-blurred with a radius of 12
//@is_moving True, if the background needs to be slightly moved when the device is tilted
backgroundTypeWallpaper is_blurred:Bool is_moving:Bool = BackgroundType;

//@description A PNG or TGV (gzipped subset of SVG with MIME type "application/x-tgwallpattern") pattern to be combined with the background fill chosen by the user
//@fill Fill of the background
//@intensity Intensity of the pattern when it is shown above the filled background; 0-100
//@is_inverted True, if the background fill must be applied only to the pattern itself. All other pixels are black in this case. For dark themes only
//@is_moving True, if the background needs to be slightly moved when the device is tilted
backgroundTypePattern fill:BackgroundFill intensity:int32 is_inverted:Bool is_moving:Bool = BackgroundType;

//@description A filled background @fill The background fill
backgroundTypeFill fill:BackgroundFill = BackgroundType;

//@description A background from a chat theme based on an emoji; can be used only as a chat background in channels @theme_name Name of the emoji chat theme
backgroundTypeChatTheme theme_name:string = BackgroundType;


//@class InputBackground @description Contains information about the background to set

//@description A background from a local file
//@background Background file to use. Only inputFileLocal and inputFileGenerated are supported. The file must be in JPEG format for wallpapers and in PNG format for patterns
inputBackgroundLocal background:InputFile = InputBackground;

//@description A background from the server @background_id The background identifier
inputBackgroundRemote background_id:int64 = InputBackground;

//@description A background previously set in the chat; for chat backgrounds only @message_id Identifier of the message with the background
inputBackgroundPrevious message_id:int53 = InputBackground;


//@description Describes a chat theme based on an emoji
//@name Theme name
//@light_settings Theme settings for a light chat theme
//@dark_settings Theme settings for a dark chat theme
emojiChatTheme name:string light_settings:themeSettings dark_settings:themeSettings = EmojiChatTheme;

//@description Describes a chat theme based on an upgraded gift
//@gift The gift
//@light_settings Theme settings for a light chat theme
//@dark_settings Theme settings for a dark chat theme
giftChatTheme gift:upgradedGift light_settings:themeSettings dark_settings:themeSettings = GiftChatTheme;

//@description Contains a list of chat themes based on upgraded gifts
//@themes A list of chat themes
//@next_offset The offset for the next request. If empty, then there are no more results
giftChatThemes themes:vector<giftChatTheme> next_offset:string = GiftChatThemes;


//@class ChatTheme @description Describes a chat theme

//@description A chat theme based on an emoji @name Name of the theme; the full theme description is received through updateEmojiChatThemes
chatThemeEmoji name:string = ChatTheme;

//@description A chat theme based on an upgraded gift @gift_theme The chat theme
chatThemeGift gift_theme:giftChatTheme = ChatTheme;


//@class InputChatTheme @description Describes a chat theme to set

//@description A theme based on an emoji @name Name of the theme
inputChatThemeEmoji name:string = InputChatTheme;

//@description A theme based on an upgraded gift @name Name of the upgraded gift. A gift can be used only in one chat at a time.
//-When the same gift is used in another chat, the theme in the previous chat is reset to the default
inputChatThemeGift name:string = InputChatTheme;


//@description Describes a time zone
//@id Unique time zone identifier
//@name Time zone name
//@utc_time_offset Current UTC time offset for the time zone
timeZone id:string name:string utc_time_offset:int32 = TimeZone;

//@description Contains a list of time zones @time_zones A list of time zones
timeZones time_zones:vector<timeZone> = TimeZones;


//@description Contains a list of hashtags @hashtags A list of hashtags
hashtags hashtags:vector<string> = Hashtags;


//@class CanPostStoryResult @description Represents result of checking whether the current user can post a story on behalf of the specific chat

//@description A story can be sent @story_count Number of stories that can be posted by the user
canPostStoryResultOk story_count:int32 = CanPostStoryResult;

//@description The user must subscribe to Telegram Premium to be able to post stories
canPostStoryResultPremiumNeeded = CanPostStoryResult;

//@description The chat must be boosted first by Telegram Premium subscribers to post more stories. Call getChatBoostStatus to get the current boost status of the chat
canPostStoryResultBoostNeeded = CanPostStoryResult;

//@description The limit for the number of active stories was exceeded. The user can buy Telegram Premium, delete an active story, or wait for the oldest story to expire
canPostStoryResultActiveStoryLimitExceeded = CanPostStoryResult;

//@description The weekly limit for the number of posted stories was exceeded. The user needs to buy Telegram Premium or wait for the specified time
//@retry_after Time left before the user can post the next story, in seconds
canPostStoryResultWeeklyLimitExceeded retry_after:int32 = CanPostStoryResult;

//@description The monthly limit for the number of posted stories was exceeded. The user needs to buy Telegram Premium or wait for the specified time
//@retry_after Time left before the user can post the next story, in seconds
canPostStoryResultMonthlyLimitExceeded retry_after:int32 = CanPostStoryResult;

//@description The user or the chat has an active live story. The live story must be deleted first @story_id Identifier of the active live story
canPostStoryResultLiveStoryIsActive story_id:int32 = CanPostStoryResult;


//@class StartLiveStoryResult @description Represents result of starting a live story

//@description The live story was successfully posted @story The live story
startLiveStoryResultOk story:story = StartLiveStoryResult;

//@description The live story failed to post with an error to be handled @error_type Type of the error; other error types may be returned as regular errors
startLiveStoryResultFail error_type:CanPostStoryResult = StartLiveStoryResult;


//@class CanTransferOwnershipResult @description Represents result of checking whether the current session can be used to transfer chat ownership to another user

//@description The session can be used
canTransferOwnershipResultOk = CanTransferOwnershipResult;

//@description The 2-step verification needs to be enabled first
canTransferOwnershipResultPasswordNeeded = CanTransferOwnershipResult;

//@description The 2-step verification was enabled recently; the user needs to wait @retry_after Time left before the session can be used to transfer ownership of a chat, in seconds
canTransferOwnershipResultPasswordTooFresh retry_after:int32 = CanTransferOwnershipResult;

//@description The session was created recently; the user needs to wait @retry_after Time left before the session can be used to transfer ownership of a chat, in seconds
canTransferOwnershipResultSessionTooFresh retry_after:int32 = CanTransferOwnershipResult;


//@class CheckChatUsernameResult @description Represents result of checking whether a username can be set for a chat

//@description The username can be set
checkChatUsernameResultOk = CheckChatUsernameResult;

//@description The username is invalid
checkChatUsernameResultUsernameInvalid = CheckChatUsernameResult;

//@description The username is occupied
checkChatUsernameResultUsernameOccupied = CheckChatUsernameResult;

//@description The username can be purchased at https://fragment.com. Information about the username can be received using getCollectibleItemInfo
checkChatUsernameResultUsernamePurchasable = CheckChatUsernameResult;

//@description The user has too many chats with a username; one of them must be made private first
checkChatUsernameResultPublicChatsTooMany = CheckChatUsernameResult;

//@description The user can't be a member of a public supergroup
checkChatUsernameResultPublicGroupsUnavailable = CheckChatUsernameResult;


//@class CheckStickerSetNameResult @description Represents result of checking whether a name can be used for a new sticker set

//@description The name can be set
checkStickerSetNameResultOk = CheckStickerSetNameResult;

//@description The name is invalid
checkStickerSetNameResultNameInvalid = CheckStickerSetNameResult;

//@description The name is occupied
checkStickerSetNameResultNameOccupied = CheckStickerSetNameResult;


//@class ResetPasswordResult @description Represents result of 2-step verification password reset

//@description The password was reset
resetPasswordResultOk = ResetPasswordResult;

//@description The password reset request is pending @pending_reset_date Point in time (Unix timestamp) after which the password can be reset immediately using resetPassword
resetPasswordResultPending pending_reset_date:int32 = ResetPasswordResult;

//@description The password reset request was declined @retry_date Point in time (Unix timestamp) when the password reset can be retried
resetPasswordResultDeclined retry_date:int32 = ResetPasswordResult;


//@class MessageFileType @description Contains information about a file with messages exported from another app

//@description The messages were exported from a private chat @name Name of the other party; may be empty if unrecognized
messageFileTypePrivate name:string = MessageFileType;

//@description The messages were exported from a group chat @title Title of the group chat; may be empty if unrecognized
messageFileTypeGroup title:string = MessageFileType;

//@description The messages were exported from a chat of unknown type
messageFileTypeUnknown = MessageFileType;


//@class PushMessageContent @description Contains content of a push message notification

//@description A general message with hidden content @is_pinned True, if the message is a pinned message with the specified content
pushMessageContentHidden is_pinned:Bool = PushMessageContent;

//@description An animation message (GIF-style)
//@animation Message content; may be null
//@caption Animation caption
//@is_pinned True, if the message is a pinned message with the specified content
pushMessageContentAnimation animation:animation caption:string is_pinned:Bool = PushMessageContent;

//@description An audio message @audio Message content; may be null @is_pinned True, if the message is a pinned message with the specified content
pushMessageContentAudio audio:audio is_pinned:Bool = PushMessageContent;

//@description A message with a user contact @name Contact's name @is_pinned True, if the message is a pinned message with the specified content
pushMessageContentContact name:string is_pinned:Bool = PushMessageContent;

//@description A contact has registered with Telegram @as_premium_account True, if the user joined Telegram as a Telegram Premium account
pushMessageContentContactRegistered as_premium_account:Bool = PushMessageContent;

//@description A document message (a general file) @document Message content; may be null @is_pinned True, if the message is a pinned message with the specified content
pushMessageContentDocument document:document is_pinned:Bool = PushMessageContent;

//@description A message with a game @title Game title; empty for a pinned game message @is_pinned True, if the message is a pinned message with the specified content
pushMessageContentGame title:string is_pinned:Bool = PushMessageContent;

//@description A new high score was achieved in a game
//@title Game title; empty for a pinned message
//@score New score; 0 for a pinned message
//@is_pinned True, if the message is a pinned message with the specified content
pushMessageContentGameScore title:string score:int32 is_pinned:Bool = PushMessageContent;

//@description A message with an invoice from a bot @price Product price @is_pinned True, if the message is a pinned message with the specified content
pushMessageContentInvoice price:string is_pinned:Bool = PushMessageContent;

//@description A message with a location @is_live True, if the location is live @is_pinned True, if the message is a pinned message with the specified content
pushMessageContentLocation is_live:Bool is_pinned:Bool = PushMessageContent;

//@description A message with paid media
//@star_count Number of Telegram Stars needed to buy access to the media in the message; 0 for a pinned message
//@is_pinned True, if the message is a pinned message with the specified content
pushMessageContentPaidMedia star_count:int53 is_pinned:Bool = PushMessageContent;

//@description A photo message
//@photo Message content; may be null
//@caption Photo caption
//@is_secret True, if the photo is secret
//@is_pinned True, if the message is a pinned message with the specified content
pushMessageContentPhoto photo:photo caption:string is_secret:Bool is_pinned:Bool = PushMessageContent;

//@description A message with a poll
//@question Poll question
//@is_regular True, if the poll is regular and not in quiz mode
//@is_pinned True, if the message is a pinned message with the specified content
pushMessageContentPoll question:string is_regular:Bool is_pinned:Bool = PushMessageContent;

//@description A message with a Telegram Premium gift code created for the user @month_count Number of months the Telegram Premium subscription will be active after code activation
pushMessageContentPremiumGiftCode month_count:int32 = PushMessageContent;

//@description A message with a giveaway
//@winner_count Number of users who will receive giveaway prizes; 0 for a pinned message
//@prize Prize of the giveaway; may be null for a pinned message
//@is_pinned True, if the message is a pinned message with the specified content
pushMessageContentGiveaway winner_count:int32 prize:GiveawayPrize is_pinned:Bool = PushMessageContent;

//@description A message with a TON wallet transfer
//@sender_user_id Sender of the transfer; 0 if unknown
//@amount String representation of the received amount
//@comment Comment added to the transaction if it is public
pushMessageContentTonWalletTransfer sender_user_id:int53 amount:string comment:string = PushMessageContent;

//@description A message with a request from a dApp was received through TON Connect
//@dapp_name Name of the dApp; may be empty if unknown
pushMessageContentTonConnectRequest dapp_name:string = PushMessageContent;

//@description A message with a gift
//@star_count Number of Telegram Stars that the sender paid for the gift
//@is_prepaid_upgrade True, if the message is about a prepaid upgrade of the gift by another user instead of the actual receipt of a new gift
pushMessageContentGift star_count:int53 is_prepaid_upgrade:Bool = PushMessageContent;

//@description A message with an upgraded gift
//@is_upgrade True, if the gift was obtained by upgrading a previously received gift; otherwise, if is_prepaid_upgrade == false, then this is a transferred or resold gift
//@is_prepaid_upgrade True, if the message is about the completion of a prepaid upgrade of the gift instead of the actual receipt of a new gift
pushMessageContentUpgradedGift is_upgrade:Bool is_prepaid_upgrade:Bool = PushMessageContent;

//@description A screenshot of a message in the chat has been taken
pushMessageContentScreenshotTaken = PushMessageContent;

//@description A message with a sticker
//@sticker Message content; may be null
//@emoji Emoji corresponding to the sticker; may be empty
//@is_pinned True, if the message is a pinned message with the specified content
pushMessageContentSticker sticker:sticker emoji:string is_pinned:Bool = PushMessageContent;

//@description A message with a story @is_mention True, if the user was mentioned in the story @is_pinned True, if the message is a pinned message with the specified content
pushMessageContentStory is_mention:Bool is_pinned:Bool = PushMessageContent;

//@description A text message @text Message text @is_pinned True, if the message is a pinned message with the specified content
pushMessageContentText text:string is_pinned:Bool = PushMessageContent;

//@description A message with a checklist
//@title Checklist title
//@is_pinned True, if the message is a pinned message with the specified content
pushMessageContentChecklist title:string is_pinned:Bool = PushMessageContent;

//@description A video message
//@video Message content; may be null
//@caption Video caption
//@is_secret True, if the video is secret
//@is_pinned True, if the message is a pinned message with the specified content
pushMessageContentVideo video:video caption:string is_secret:Bool is_pinned:Bool = PushMessageContent;

//@description A video note message @video_note Message content; may be null @is_pinned True, if the message is a pinned message with the specified content
pushMessageContentVideoNote video_note:videoNote is_pinned:Bool = PushMessageContent;

//@description A voice note message @voice_note Message content; may be null @is_pinned True, if the message is a pinned message with the specified content
pushMessageContentVoiceNote voice_note:voiceNote is_pinned:Bool = PushMessageContent;

//@description A newly created basic group
pushMessageContentBasicGroupChatCreate = PushMessageContent;

//@description A video chat or live stream was started
pushMessageContentVideoChatStarted = PushMessageContent;

//@description A video chat or live stream has ended
pushMessageContentVideoChatEnded = PushMessageContent;

//@description An invitation of participants to a video chat or live stream
//@is_current_user True, if the current user was invited to the video chat or the live stream
pushMessageContentInviteVideoChatParticipants is_current_user:Bool = PushMessageContent;

//@description New chat members were invited to a group
//@member_name Name of the added member
//@is_current_user True, if the current user was added to the group
//@is_returned True, if the user has returned to the group themselves
pushMessageContentChatAddMembers member_name:string is_current_user:Bool is_returned:Bool = PushMessageContent;

//@description A chat photo was edited
pushMessageContentChatChangePhoto = PushMessageContent;

//@description A chat title was edited @title New chat title
pushMessageContentChatChangeTitle title:string = PushMessageContent;

//@description A chat background was edited @is_same True, if the set background is the same as the background of the current user
pushMessageContentChatSetBackground is_same:Bool = PushMessageContent;

//@description A chat theme was edited @name If non-empty, human-readable name of the new theme. Otherwise, the chat theme was reset to the default one
pushMessageContentChatSetTheme name:string = PushMessageContent;

//@description A chat member was deleted
//@member_name Name of the deleted member
//@is_current_user True, if the current user was deleted from the group
//@is_left True, if the user has left the group themselves
pushMessageContentChatDeleteMember member_name:string is_current_user:Bool is_left:Bool = PushMessageContent;

//@description A new member joined the chat via an invite link
pushMessageContentChatJoinByLink = PushMessageContent;

//@description A new member was accepted to the chat by an administrator
pushMessageContentChatJoinByRequest = PushMessageContent;

//@description A new recurring payment was made by the current user @amount The paid amount
pushMessageContentRecurringPayment amount:string = PushMessageContent;

//@description A profile photo was suggested to the user
pushMessageContentSuggestProfilePhoto = PushMessageContent;

//@description A birthdate was suggested to be set
pushMessageContentSuggestBirthdate = PushMessageContent;

//@description A user in the chat came within the proximity alert range from the current user @distance The distance to the user
pushMessageContentProximityAlertTriggered distance:int32 = PushMessageContent;

//@description Some tasks were added to a checklist @task_count Number of added tasks
pushMessageContentChecklistTasksAdded task_count:int32 = PushMessageContent;

//@description Some tasks from a checklist were marked as done or not done @task_count Number of changed tasks
pushMessageContentChecklistTasksDone task_count:int32 = PushMessageContent;

//@description An option was added to a poll @text Text of the option
pushMessageContentPollOptionAdded text:string = PushMessageContent;

//@description Forwarded messages @total_count Number of forwarded messages
pushMessageContentMessageForwards total_count:int32 = PushMessageContent;

//@description A media album
//@total_count Number of messages in the album
//@has_photos True, if the album has at least one photo
//@has_videos True, if the album has at least one video file
//@has_audios True, if the album has at least one audio file
//@has_documents True, if the album has at least one document
pushMessageContentMediaAlbum total_count:int32 has_photos:Bool has_videos:Bool has_audios:Bool has_documents:Bool = PushMessageContent;


//@class NotificationType @description Contains detailed information about a notification

//@description A new message was received @message The message @show_preview True, if message content must be displayed in notifications
notificationTypeNewMessage message:message show_preview:Bool = NotificationType;

//@description A new secret chat was created
notificationTypeNewSecretChat = NotificationType;

//@description A new call was received @call_id Call identifier
notificationTypeNewCall call_id:int32 = NotificationType;

//@description A new message was received through a push notification
//@message_id The message identifier. The message will not be available in the chat history, but the identifier can be used in viewMessages, or as a message to be replied to in the same chat
//@sender_id Identifier of the sender of the message. The corresponding user or chat may be inaccessible
//@sender_name Name of the sender
//@is_outgoing True, if the message is outgoing
//@content Push message content
notificationTypeNewPushMessage message_id:int53 sender_id:MessageSender sender_name:string is_outgoing:Bool content:PushMessageContent = NotificationType;


//@class NotificationGroupType @description Describes the type of notifications in a notification group

//@description A group containing notifications of the types notificationTypeNewMessage and notificationTypeNewPushMessage with ordinary unread messages
notificationGroupTypeMessages = NotificationGroupType;

//@description A group containing notifications of the types notificationTypeNewMessage and notificationTypeNewPushMessage with unread mentions of the current user,
//-replies to their messages, or a pinned message
notificationGroupTypeMentions = NotificationGroupType;

//@description A group containing a notification of the type notificationTypeNewSecretChat
notificationGroupTypeSecretChat = NotificationGroupType;

//@description A group containing notifications of the type notificationTypeNewCall
notificationGroupTypeCalls = NotificationGroupType;


//@description Describes a notification sound in MP3 format
//@id Unique identifier of the notification sound
//@duration Duration of the sound, in seconds
//@date Point in time (Unix timestamp) when the sound was created
//@title Title of the notification sound
//@data Arbitrary data, defined while the sound was uploaded
//@sound File containing the sound
notificationSound id:int64 duration:int32 date:int32 title:string data:string sound:file = NotificationSound;

//@description Contains a list of notification sounds @notification_sounds A list of notification sounds
notificationSounds notification_sounds:vector<notificationSound> = NotificationSounds;


//@description Contains information about a notification
//@id Unique persistent identifier of this notification
//@date Notification date
//@is_silent True, if the notification was explicitly sent without sound
//@type Notification type
notification id:int32 date:int32 is_silent:Bool type:NotificationType = Notification;

//@description Describes a group of notifications
//@id Unique persistent auto-incremented from 1 identifier of the notification group
//@type Type of the group
//@chat_id Identifier of a chat to which all notifications in the group belong
//@total_count Total number of active notifications in the group
//@notifications The list of active notifications
notificationGroup id:int32 type:NotificationGroupType chat_id:int53 total_count:int32 notifications:vector<notification> = NotificationGroup;


//@description Describes a proxy server
//@server Proxy server domain or IP address
//@port Proxy server port
//@type Type of the proxy
proxy server:string port:int32 type:ProxyType = Proxy;


//@class OptionValue @description Represents the value of an option

//@description Represents a boolean option @value The value of the option
optionValueBoolean value:Bool = OptionValue;

//@description Represents an unknown option or an option that has a default value
optionValueEmpty = OptionValue;

//@description Represents an integer option @value The value of the option
optionValueInteger value:int64 = OptionValue;

//@description Represents a string option @value The value of the option
optionValueString value:string = OptionValue;


//@description Represents one member of a JSON object @key Member's key @value Member's value
jsonObjectMember key:string value:JsonValue = JsonObjectMember;

//@class JsonValue @description Represents a JSON value

//@description Represents a null JSON value
jsonValueNull = JsonValue;

//@description Represents a boolean JSON value @value The value
jsonValueBoolean value:Bool = JsonValue;

//@description Represents a numeric JSON value @value The value
jsonValueNumber value:double = JsonValue;

//@description Represents a string JSON value @value The value
jsonValueString value:string = JsonValue;

//@description Represents a JSON array @values The list of array elements
jsonValueArray values:vector<JsonValue> = JsonValue;

//@description Represents a JSON object @members The list of object members
jsonValueObject members:vector<jsonObjectMember> = JsonValue;


//@class StoryPrivacySettings @description Describes privacy settings of a story

//@description The story can be viewed by everyone @except_user_ids Identifiers of the users who can't see the story; always unknown and empty for non-owned stories
storyPrivacySettingsEveryone except_user_ids:vector<int53> = StoryPrivacySettings;

//@description The story can be viewed by all contacts except chosen users
//@except_user_ids User identifiers of the contacts who can't see the story; always unknown and empty for non-owned stories
storyPrivacySettingsContacts except_user_ids:vector<int53> = StoryPrivacySettings;

//@description The story can be viewed by all close friends
storyPrivacySettingsCloseFriends = StoryPrivacySettings;

//@description The story can be viewed by certain specified users @user_ids Identifiers of the users; always unknown and empty for non-owned stories
storyPrivacySettingsSelectedUsers user_ids:vector<int53> = StoryPrivacySettings;


//@class UserPrivacySettingRule @description Represents a single rule for managing user privacy settings

//@description A rule to allow all users to do something
userPrivacySettingRuleAllowAll = UserPrivacySettingRule;

//@description A rule to allow all contacts of the user to do something
userPrivacySettingRuleAllowContacts = UserPrivacySettingRule;

//@description A rule to allow all bots to do something
userPrivacySettingRuleAllowBots = UserPrivacySettingRule;

//@description A rule to allow all Premium users to do something; currently, allowed only for userPrivacySettingAllowChatInvites
userPrivacySettingRuleAllowPremiumUsers = UserPrivacySettingRule;

//@description A rule to allow certain specified users to do something @user_ids The user identifiers; the total number of users in all rules must not exceed 1000
userPrivacySettingRuleAllowUsers user_ids:vector<int53> = UserPrivacySettingRule;

//@description A rule to allow all members of certain specified basic groups and supergroups to do something
//@chat_ids The chat identifiers; the total number of chats in all rules must not exceed 20
userPrivacySettingRuleAllowChatMembers chat_ids:vector<int53> = UserPrivacySettingRule;

//@description A rule to restrict all users from doing something
userPrivacySettingRuleRestrictAll = UserPrivacySettingRule;

//@description A rule to restrict all contacts of the user from doing something
userPrivacySettingRuleRestrictContacts = UserPrivacySettingRule;

//@description A rule to restrict all bots from doing something
userPrivacySettingRuleRestrictBots = UserPrivacySettingRule;

//@description A rule to restrict all specified users from doing something @user_ids The user identifiers; the total number of users in all rules must not exceed 1000
userPrivacySettingRuleRestrictUsers user_ids:vector<int53> = UserPrivacySettingRule;

//@description A rule to restrict all members of specified basic groups and supergroups from doing something
//@chat_ids The chat identifiers; the total number of chats in all rules must not exceed 20
userPrivacySettingRuleRestrictChatMembers chat_ids:vector<int53> = UserPrivacySettingRule;

//@description A list of privacy rules. Rules are matched in the specified order. The first matched rule defines the privacy setting for a given user. If no rule matches, the action is not allowed
//@rules A list of rules
userPrivacySettingRules rules:vector<UserPrivacySettingRule> = UserPrivacySettingRules;


//@class UserPrivacySetting @description Describes available user privacy settings

//@description A privacy setting for managing whether the user's online status is visible
userPrivacySettingShowStatus = UserPrivacySetting;

//@description A privacy setting for managing whether the user's profile photo is visible
userPrivacySettingShowProfilePhoto = UserPrivacySetting;

//@description A privacy setting for managing whether a link to the user's account is included in forwarded messages
userPrivacySettingShowLinkInForwardedMessages = UserPrivacySetting;

//@description A privacy setting for managing whether the user's phone number is visible
userPrivacySettingShowPhoneNumber = UserPrivacySetting;

//@description A privacy setting for managing whether the user's bio is visible
userPrivacySettingShowBio = UserPrivacySetting;

//@description A privacy setting for managing whether the user's birthdate is visible
userPrivacySettingShowBirthdate = UserPrivacySetting;

//@description A privacy setting for managing whether the user's profile audio files are visible
userPrivacySettingShowProfileAudio = UserPrivacySetting;

//@description A privacy setting for managing whether the user can be invited to chats
userPrivacySettingAllowChatInvites = UserPrivacySetting;

//@description A privacy setting for managing whether the user can be called
userPrivacySettingAllowCalls = UserPrivacySetting;

//@description A privacy setting for managing whether peer-to-peer connections can be used for calls
userPrivacySettingAllowPeerToPeerCalls = UserPrivacySetting;

//@description A privacy setting for managing whether the user can be found by their phone number. Checked only if the phone number is not known to the other user.
//-Can be set only to "Allow contacts" or "Allow all"
userPrivacySettingAllowFindingByPhoneNumber = UserPrivacySetting;

//@description A privacy setting for managing whether the user can receive voice and video messages in private chats; for Telegram Premium users only
userPrivacySettingAllowPrivateVoiceAndVideoNoteMessages = UserPrivacySetting;

//@description A privacy setting for managing whether received gifts are automatically shown on the user's profile page
userPrivacySettingAutosaveGifts = UserPrivacySetting;

//@description A privacy setting for managing whether the user can receive messages without additional payment
userPrivacySettingAllowUnpaidMessages = UserPrivacySetting;


//@description Contains privacy settings for message read date in private chats. Read dates are always shown to the users who can see the online status of the current user regardless of this setting
//@show_read_date True, if the message read date is shown to other users in private chats.
//-If false and the current user isn't a Telegram Premium user, then they will not be able to see others' message read date
readDatePrivacySettings show_read_date:Bool = ReadDatePrivacySettings;

//@description Contains privacy settings for chats with non-contacts
//@allow_new_chats_from_unknown_users True, if non-contact users are able to write first to the current user. Telegram Premium subscribers are able to write first regardless of this setting
//@incoming_paid_message_star_count Number of Telegram Stars that must be paid for every incoming private message by non-contacts; 0-getOption("paid_message_star_count_max").
//-If positive, then allow_new_chats_from_unknown_users must be true.
//-The current user will receive getOption("paid_message_earnings_per_mille") Telegram Stars for each 1000 Telegram Stars paid for message sending.
//-Can be positive only if getOption("can_enable_paid_messages") is true
newChatPrivacySettings allow_new_chats_from_unknown_users:Bool incoming_paid_message_star_count:int53 = NewChatPrivacySettings;


//@class CanSendMessageToUserResult @description Describes result of canSendMessageToUser

//@description The user can be messaged
canSendMessageToUserResultOk = CanSendMessageToUserResult;

//@description The user can be messaged, but the messages are paid
//@outgoing_paid_message_star_count Number of Telegram Stars that must be paid by the current user for each sent message to the user
canSendMessageToUserResultUserHasPaidMessages outgoing_paid_message_star_count:int53 = CanSendMessageToUserResult;

//@description The user can't be messaged because they are deleted or unknown
canSendMessageToUserResultUserIsDeleted = CanSendMessageToUserResult;

//@description The user can't be messaged because they restrict new chats with non-contacts
canSendMessageToUserResultUserRestrictsNewChats = CanSendMessageToUserResult;


//@description Contains information about the period of inactivity after which the current user's account will automatically be deleted
//@days Number of days of inactivity before the account will be flagged for deletion; 30-730 days
accountTtl days:int32 = AccountTtl;


//@description Contains default auto-delete timer setting for new chats @time Message auto-delete time, in seconds. If 0, then messages aren't deleted automatically
messageAutoDeleteTime time:int32 = MessageAutoDeleteTime;


//@class SessionType @description Describes type of user session

//@description A regular session from a device
//@session_id Unique identifier of the session. Use terminateSession to terminate it or confirmSession to confirm it if it isn't confirmed yet
sessionTypeDevice session_id:int64 = SessionType;

//@description A business bot connected to the current user's account
//@bot_user_id User identifier of the bot. Use deleteBusinessConnectedBot to remove it or confirmBusinessConnectedBot to confirm it if it isn't confirmed yet
sessionTypeConnectedBot bot_user_id:int53 = SessionType;


//@class SessionDeviceType @description Represents the type of device from which the session was created

//@description The session is running on an Android device
sessionDeviceTypeAndroid = SessionDeviceType;

//@description The session is running on a generic Apple device
sessionDeviceTypeApple = SessionDeviceType;

//@description The session is running on the Brave browser
sessionDeviceTypeBrave = SessionDeviceType;

//@description The session is running on the Chrome browser
sessionDeviceTypeChrome = SessionDeviceType;

//@description The session is running on the Edge browser
sessionDeviceTypeEdge = SessionDeviceType;

//@description The session is running on the Firefox browser
sessionDeviceTypeFirefox = SessionDeviceType;

//@description The session is running on an iPad device
sessionDeviceTypeIpad = SessionDeviceType;

//@description The session is running on an iPhone device
sessionDeviceTypeIphone = SessionDeviceType;

//@description The session is running on a Linux device
sessionDeviceTypeLinux = SessionDeviceType;

//@description The session is running on a Mac device
sessionDeviceTypeMac = SessionDeviceType;

//@description The session is running on the Opera browser
sessionDeviceTypeOpera = SessionDeviceType;

//@description The session is running on the Safari browser
sessionDeviceTypeSafari = SessionDeviceType;

//@description The session is running on an Ubuntu device
sessionDeviceTypeUbuntu = SessionDeviceType;

//@description The session is running on an unknown type of device
sessionDeviceTypeUnknown = SessionDeviceType;

//@description The session is running on the Vivaldi browser
sessionDeviceTypeVivaldi = SessionDeviceType;

//@description The session is running on a Windows device
sessionDeviceTypeWindows = SessionDeviceType;

//@description The session is running on an Xbox console
sessionDeviceTypeXbox = SessionDeviceType;


//@description Contains information about one session in a Telegram application used by the current user. Sessions must be shown to the user in the returned order
//@id Session identifier
//@is_current True, if this session is the current session
//@is_password_pending True, if a 2-step verification password is needed to complete authorization of the session
//@is_unconfirmed True, if the session wasn't confirmed from another session
//@can_accept_secret_chats True, if incoming secret chats can be accepted by the session
//@can_accept_calls True, if incoming calls can be accepted by the session
//@device_type Session device type based on the system and application version, which can be used to display a corresponding icon
//@api_id Telegram API identifier, as provided by the application
//@application_name Name of the application, as provided by the application
//@application_version The version of the application, as provided by the application
//@is_official_application True, if the application is an official application or uses the api_id of an official application
//@device_model Model of the device the application has been run or is running on, as provided by the application
//@platform Operating system the application has been run or is running on, as provided by the application
//@system_version Version of the operating system the application has been run or is running on, as provided by the application
//@log_in_date Point in time (Unix timestamp) when the user logged in
//@last_active_date Point in time (Unix timestamp) when the session was last used
//@ip_address IP address from which the session was created, in human-readable format
//@location A human-readable description of the location from which the session was created, based on the IP address
session id:int64 is_current:Bool is_password_pending:Bool is_unconfirmed:Bool can_accept_secret_chats:Bool can_accept_calls:Bool device_type:SessionDeviceType api_id:int32 application_name:string application_version:string is_official_application:Bool device_model:string platform:string system_version:string log_in_date:int32 last_active_date:int32 ip_address:string location:string = Session;

//@description Contains a list of sessions
//@sessions List of sessions
//@inactive_session_ttl_days Number of days of inactivity before sessions will automatically be terminated; 1-366 days
sessions sessions:vector<session> inactive_session_ttl_days:int32 = Sessions;


//@description Contains information about an unconfirmed session
//@type Session type
//@date Point in time (Unix timestamp) when the user logged in or the business bot was connected
//@device_model Model of the device that was used for the session creation, as provided by the application
//@location A human-readable description of the location from which the session was created, based on the IP address
unconfirmedSession type:SessionType date:int32 device_model:string location:string = UnconfirmedSession;


//@description Contains information about one website the current user is logged in to with Telegram
//@id Website identifier
//@domain_name The domain name of the website
//@bot_user_id User identifier of a bot linked with the website
//@browser The version of a browser used to log in
//@platform Operating system the browser is running on
//@log_in_date Point in time (Unix timestamp) when the user was logged in
//@last_active_date Point in time (Unix timestamp) when the obtained authorization was last used
//@ip_address IP address from which the user was logged in, in human-readable format
//@location Human-readable description of a country and a region from which the user was logged in, based on the IP address
connectedWebsite id:int64 domain_name:string bot_user_id:int53 browser:string platform:string log_in_date:int32 last_active_date:int32 ip_address:string location:string = ConnectedWebsite;

//@description Contains a list of websites the current user is logged in to with Telegram @websites List of connected websites
connectedWebsites websites:vector<connectedWebsite> = ConnectedWebsites;


//@class ReportReason @description Describes the reason why a chat is reported

//@description The chat contains spam messages
reportReasonSpam = ReportReason;

//@description The chat promotes violence
reportReasonViolence = ReportReason;

//@description The chat contains pornographic messages
reportReasonPornography = ReportReason;

//@description The chat has content related to child abuse
reportReasonChildAbuse = ReportReason;

//@description The chat contains copyrighted content
reportReasonCopyright = ReportReason;

//@description The location-based chat is unrelated to its stated location
reportReasonUnrelatedLocation = ReportReason;

//@description The chat represents a fake account
reportReasonFake = ReportReason;

//@description The chat has content related to illegal drugs
reportReasonIllegalDrugs = ReportReason;

//@description The chat contains messages with personal details
reportReasonPersonalDetails = ReportReason;

//@description A custom reason provided by the user
reportReasonCustom = ReportReason;


//@class ReportChatResult @description Describes result of chat report

//@description The chat was reported successfully
reportChatResultOk = ReportChatResult;

//@description The user must choose an option to report the chat and repeat the request with the chosen option @title Title for the option choice @options List of available options
reportChatResultOptionRequired title:string options:vector<reportOption> = ReportChatResult;

//@description The user must add additional text details to the report
//@option_id Option identifier for the next reportChat request
//@is_optional True, if the user can skip text adding
reportChatResultTextRequired option_id:bytes is_optional:Bool = ReportChatResult;

//@description The user must choose messages to report and repeat the reportChat request with the chosen messages
reportChatResultMessagesRequired = ReportChatResult;


//@class ReportStoryResult @description Describes result of story report

//@description The story was reported successfully
reportStoryResultOk = ReportStoryResult;

//@description The user must choose an option to report the story and repeat the request with the chosen option @title Title for the option choice @options List of available options
reportStoryResultOptionRequired title:string options:vector<reportOption> = ReportStoryResult;

//@description The user must add additional text details to the report
//@option_id Option identifier for the next reportStory request
//@is_optional True, if the user can skip text adding
reportStoryResultTextRequired option_id:bytes is_optional:Bool = ReportStoryResult;


//@class SettingsSection @description Describes a section of the application settings

//@description The appearance section @subsection Subsection of the section; may be one of
//-"", "themes", "themes/edit", "themes/create", "wallpapers", "wallpapers/edit", "wallpapers/set",
//-"wallpapers/choose-photo", "your-color/profile", "your-color/profile/add-icons", "your-color/profile/use-gift",
//-"your-color/profile/reset", "your-color/name", "your-color/name/add-icons", "your-color/name/use-gift",
//-"night-mode", "auto-night-mode", "text-size", "text-size/use-system", "message-corners", "animations",
//-"stickers-and-emoji", "stickers-and-emoji/edit", "stickers-and-emoji/trending", "stickers-and-emoji/archived",
//-"stickers-and-emoji/archived/edit", "stickers-and-emoji/emoji", "stickers-and-emoji/emoji/edit",
//-"stickers-and-emoji/emoji/archived", "stickers-and-emoji/emoji/archived/edit", "stickers-and-emoji/emoji/suggest",
//-"stickers-and-emoji/emoji/quick-reaction", "stickers-and-emoji/emoji/quick-reaction/choose",
//-"stickers-and-emoji/suggest-by-emoji", "stickers-and-emoji/large-emoji", "stickers-and-emoji/dynamic-order",
//-"stickers-and-emoji/emoji/show-more", "app-icon", "tap-for-next-media"
settingsSectionAppearance subsection:string = SettingsSection;

//@description The "Ask a question" section
settingsSectionAskQuestion = SettingsSection;

//@description The "Telegram Business" section @subsection Subsection of the section; may be one of
//-"", "do-not-hide-ads"
settingsSectionBusiness subsection:string = SettingsSection;

//@description The chat folder settings section @subsection Subsection of the section; may be one of
//-"", "edit", "create", "add-recommended", "show-tags", "tab-view"
settingsSectionChatFolders subsection:string = SettingsSection;

//@description The data and storage settings section @subsection Subsection of the section; may be one of
//-"", "storage", "storage/edit", "storage/auto-remove", "storage/clear-cache", "storage/max-cache", "usage",
//-"usage/mobile", "usage/wifi", "usage/reset", "usage/roaming", "auto-download/mobile",
//-"auto-download/mobile/enable", "auto-download/mobile/usage", "auto-download/mobile/photos",
//-"auto-download/mobile/stories", "auto-download/mobile/videos", "auto-download/mobile/files", "auto-download/wifi",
//-"auto-download/wifi/enable", "auto-download/wifi/usage", "auto-download/wifi/photos",
//-"auto-download/wifi/stories", "auto-download/wifi/videos", "auto-download/wifi/files", "auto-download/roaming",
//-"auto-download/roaming/enable", "auto-download/roaming/usage", "auto-download/roaming/photos",
//-"auto-download/roaming/stories", "auto-download/roaming/videos", "auto-download/roaming/files",
//-"auto-download/reset", "save-to-photos/chats", "save-to-photos/chats/max-video-size",
//-"save-to-photos/chats/add-exception", "save-to-photos/chats/delete-all", "save-to-photos/groups",
//-"save-to-photos/groups/max-video-size", "save-to-photos/groups/add-exception", "save-to-photos/groups/delete-all",
//-"save-to-photos/channels", "save-to-photos/channels/max-video-size", "save-to-photos/channels/add-exception",
//-"save-to-photos/channels/delete-all", "less-data-calls", "open-links", "share-sheet",
//-"share-sheet/suggested-chats", "share-sheet/suggest-by", "share-sheet/reset", "saved-edited-photos",
//-"pause-music", "raise-to-listen", "raise-to-speak", "show-18-content", "proxy", "proxy/edit", "proxy/use-proxy",
//-"proxy/add-proxy", "proxy/share-list", "proxy/use-for-calls"
settingsSectionDataAndStorage subsection:string = SettingsSection;

//@description The Devices section @subsection Subsection of the section; may be one of
//-"", "edit", "link-desktop", "terminate-sessions", "auto-terminate"
settingsSectionDevices subsection:string = SettingsSection;

//@description The profile edit section @subsection Subsection of the section; may be one of
//-"", "set-photo", "first-name", "last-name", "emoji-status", "bio", "birthday", "change-number", "username",
//-"your-color", "channel", "add-account", "log-out", "profile-color/profile", "profile-color/profile/add-icons",
//-"profile-color/profile/use-gift", "profile-color/name", "profile-color/name/add-icons",
//-"profile-color/name/use-gift", "profile-photo/use-emoji"
settingsSectionEditProfile subsection:string = SettingsSection;

//@description The FAQ section
settingsSectionFaq = SettingsSection;

//@description The "Telegram Features" section
settingsSectionFeatures = SettingsSection;

//@description The in-app browser settings section @subsection Subsection of the section; may be one of
//-"", "enable-browser", "clear-cookies", "clear-cache", "history", "clear-history", "never-open", "clear-list", "search"
settingsSectionInAppBrowser subsection:string = SettingsSection;

//@description The application language section @subsection Subsection of the section; may be one of "", "show-button" for the Show Translate Button toggle,
//-"translate-chats" for the Translate Entire Chats toggle, "do-not-translate" for the Do Not Translate language list
settingsSectionLanguage subsection:string = SettingsSection;

//@description The Telegram Star balance and transaction section @subsection Subsection of the section; may be one of
//-"", "top-up", "stats", "gift", "earn"
settingsSectionMyStars subsection:string = SettingsSection;

//@description The TON Gram balance and transaction section
settingsSectionMyGrams = SettingsSection;

//@description The notification settings section @subsection Subsection of the section; may be one of
//-"", "accounts", "private-chats", "private-chats/edit", "private-chats/show", "private-chats/preview",
//-"private-chats/sound", "private-chats/add-exception", "private-chats/delete-exceptions",
//-"private-chats/light-color", "private-chats/vibrate", "private-chats/priority", "groups", "groups/edit",
//-"groups/show", "groups/preview", "groups/sound", "groups/add-exception", "groups/delete-exceptions",
//-"groups/light-color", "groups/vibrate", "groups/priority", "channels", "channels/edit", "channels/show",
//-"channels/preview", "channels/sound", "channels/add-exception", "channels/delete-exceptions",
//-"channels/light-color", "channels/vibrate", "channels/priority", "stories", "stories/new", "stories/important",
//-"stories/show-sender", "stories/sound", "stories/add-exception", "stories/delete-exceptions",
//-"stories/light-color", "stories/vibrate", "stories/priority", "reactions", "reactions/messages",
//-"reactions/stories", "reactions/show-sender", "reactions/sound", "reactions/light-color", "reactions/vibrate",
//-"reactions/priority", "in-app-sounds", "in-app-vibrate", "in-app-preview", "in-chat-sounds", "in-app-popup",
//-"lock-screen-names", "include-channels", "include-muted-chats", "count-unread-messages", "new-contacts",
//-"pinned-messages", "reset", "web"
settingsSectionNotifications subsection:string = SettingsSection;

//@description The power saving settings section @subsection Subsection of the section; may be one of
//-"", "videos", "gifs", "stickers", "emoji", "effects", "preload", "background", "call-animations", "particles", "transitions"
settingsSectionPowerSaving subsection:string = SettingsSection;

//@description The "Telegram Premium" section
settingsSectionPremium = SettingsSection;

//@description The privacy and security section @subsection Subsection of the section; may be one of
//-"", "blocked", "blocked/edit", "blocked/block-user", "blocked/block-user/chats", "blocked/block-user/contacts",
//-"active-websites", "active-websites/edit", "active-websites/disconnect-all", "passcode", "passcode/disable",
//-"passcode/change", "passcode/auto-lock", "passcode/face-id", "passcode/fingerprint", "2sv", "2sv/change",
//-"2sv/disable", "2sv/change-email", "passkey", "passkey/create", "auto-delete", "auto-delete/set-custom",
//-"login-email", "phone-number", "phone-number/never", "phone-number/always", "last-seen", "last-seen/never",
//-"last-seen/always", "last-seen/hide-read-time", "profile-photos", "profile-photos/never", "profile-photos/always",
//-"profile-photos/set-public", "profile-photos/update-public", "profile-photos/remove-public", "bio", "bio/never",
//-"bio/always", "gifts", "gifts/show-icon", "gifts/never", "gifts/always", "gifts/accepted-types", "birthday",
//-"birthday/add", "birthday/never", "birthday/always", "saved-music", "saved-music/never", "saved-music/always",
//-"forwards", "forwards/never", "forwards/always", "calls", "calls/never", "calls/always", "calls/p2p",
//-"calls/p2p/never", "calls/p2p/always", "calls/ios-integration", "voice", "voice/never", "voice/always",
//-"messages", "messages/set-price", "messages/exceptions", "invites", "invites/never", "invites/always",
//-"self-destruct", "data-settings", "data-settings/sync-contacts", "data-settings/delete-synced",
//-"data-settings/suggest-contacts", "data-settings/delete-cloud-drafts", "data-settings/clear-payment-info",
//-"data-settings/link-previews", "data-settings/bot-settings", "data-settings/map-provider", "archive-and-mute"
settingsSectionPrivacyAndSecurity subsection:string = SettingsSection;

//@description The "Privacy Policy" section
settingsSectionPrivacyPolicy = SettingsSection;

//@description The current user's QR code section @subsection Subsection of the section; may be one of
//-"", "share", "scan"
settingsSectionQrCode subsection:string = SettingsSection;

//@description Search in Settings
settingsSectionSearch = SettingsSection;

//@description The "Send a gift" section @subsection Subsection of the section; may be one of
//-"", "self"
settingsSectionSendGift subsection:string = SettingsSection;


//@class InternalLinkType @description Describes an internal https://t.me or tg: link, which must be processed by the application in a special way

//@description The link is a link to an attachment menu bot to be opened in the specified or a chosen chat. Process the given target_chat to open the chat.
//-Then, call searchPublicChat with the given bot username, check that the user is a bot and can be added to the attachment menu. Then, use getAttachmentMenuBot to receive information about the bot.
//-If the bot isn't added to the attachment menu, then show a disclaimer about Mini Apps being third-party applications,
//-ask the user to accept their terms of service and confirm adding the bot to the side and attachment menu.
//-If the user accepts the terms and confirms adding, then use toggleBotIsAddedToAttachmentMenu to add the bot.
//-If the attachment menu bot can't be used in the opened chat, show an error to the user.
//-If the bot is added to the attachment menu and can be used in the chat, then use openWebApp with the given URL
//@target_chat Target chat to be opened
//@bot_username Username of the bot
//@url URL to be passed to openWebApp
internalLinkTypeAttachmentMenuBot target_chat:TargetChat bot_username:string url:string = InternalLinkType;

//@description The link contains an authentication code. Call checkAuthenticationCode with the code if the current authorization state is authorizationStateWaitCode
//@code The authentication code
internalLinkTypeAuthenticationCode code:string = InternalLinkType;

//@description The link is a link to a background. Call searchBackground with the given background name to process the link.
//-If the background is found and the user wants to apply it, then call setDefaultBackground
//@background_name Name of the background
internalLinkTypeBackground background_name:string = InternalLinkType;

//@description The link is a link to a Telegram bot, which is expected to be added to a channel chat as an administrator.
//-Call searchPublicChat with the given bot username, check that the user is a bot, and
//-ask the current user to select a channel chat to add the bot to as an administrator.
//-Then, call getChatMember to receive the current bot rights in the chat, and if the bot is already an administrator,
//-check that the current user can edit its administrator rights and combine the received rights with the requested administrator rights.
//-Then, show a confirmation box to the user and call setChatMemberStatus with the chosen chat and confirmed rights
//@bot_username Username of the bot
//@administrator_rights Expected administrator rights for the bot
internalLinkTypeBotAddToChannel bot_username:string administrator_rights:chatAdministratorRights = InternalLinkType;

//@description The link is a link to invite users to private chats with a bot. Call searchPublicChat with the given bot username.
//-If the chat is found, the chat is a chat with a bot, and the bot has can_be_edited == true, then ask the current user to select up to 10 users to invite
//-and call inviteUsersToBot. Otherwise, show an error message
//@bot_username Username of the bot
internalLinkTypeBotInvite bot_username:string = InternalLinkType;

//@description The link is a link to a chat with a Telegram bot. Call searchPublicChat with the given bot username, check that the user is a bot, show the START button in the chat with the bot,
//-and then call sendBotStartMessage with the given start parameter after the button is pressed
//@bot_username Username of the bot
//@start_parameter The parameter to be passed to sendBotStartMessage
//@autostart True, if sendBotStartMessage must be called automatically without showing the START button
internalLinkTypeBotStart bot_username:string start_parameter:string autostart:Bool = InternalLinkType;

//@description The link is a link to a Telegram bot, which is expected to be added to a group chat.
//-Call searchPublicChat with the given bot username, check that the user is a bot and can be added to groups,
//-ask the current user to select a basic group or a supergroup chat to add the bot to, taking into account that bots can be added to a public supergroup only by administrators of the supergroup.
//-If administrator rights are provided by the link, call getChatMember to receive the current bot rights in the chat, and if the bot is already an administrator,
//-check that the current user can edit its administrator rights, combine the received rights with the requested administrator rights, show a confirmation box to the user,
//-and call setChatMemberStatus with the chosen chat and confirmed administrator rights.
//-Before a call to setChatMemberStatus, it may be required to upgrade the chosen basic group chat to a supergroup chat.
//-Then, if start_parameter isn't empty, call sendBotStartMessage with the given start parameter and the chosen chat; otherwise, just send the /start message with the bot's username added to the chat
//@bot_username Username of the bot
//@start_parameter The parameter to be passed to sendBotStartMessage
//@administrator_rights Expected administrator rights for the bot; may be null
internalLinkTypeBotStartInGroup bot_username:string start_parameter:string administrator_rights:chatAdministratorRights = InternalLinkType;

//@description The link is a link to a business chat. Use getBusinessChatLinkInfo with the provided link name to get information about the link,
//-then open the received private chat and replace the chat draft with the provided text
//@link_name Name of the link
internalLinkTypeBusinessChat link_name:string = InternalLinkType;

//@description The link is a link to the Call tab or page @section Section of the page; may be one of
//-"", "all", "missed", "edit", "show-tab", "start-call"
internalLinkTypeCallsPage section:string = InternalLinkType;

//@description The link is an affiliate program link. Call searchChatAffiliateProgram with the given username and referrer to process the link
//@username Username to be passed to searchChatAffiliateProgram
//@referrer Referrer to be passed to searchChatAffiliateProgram
internalLinkTypeChatAffiliateProgram username:string referrer:string = InternalLinkType;

//@description The link is a link to boost a Telegram chat. Call getChatBoostLinkInfo with the given URL to process the link.
//-If the chat is found, then call getChatBoostStatus and getAvailableChatBoostSlots to get the current boost status and check whether the chat can be boosted.
//-If the user wants to boost the chat and the chat can be boosted, then call boostChat
//@url URL to be passed to getChatBoostLinkInfo
internalLinkTypeChatBoost url:string = InternalLinkType;

//@description The link is an invite link to a chat folder. Call checkChatFolderInviteLink with the given invite link to process the link.
//-If the link is valid and the user wants to join the chat folder, then call addChatFolderByInviteLink
//@invite_link Internal representation of the invite link
internalLinkTypeChatFolderInvite invite_link:string = InternalLinkType;

//@description The link is a chat invite link. Call checkChatInviteLink with the given invite link to process the link.
//-If the link is valid and the user wants to join the chat, then call joinChatByInviteLink
//@invite_link Internal representation of the invite link
internalLinkTypeChatInvite invite_link:string = InternalLinkType;

//@description The link is a link that allows selecting some chats
internalLinkTypeChatSelection = InternalLinkType;

//@description The link is a link to the Contacts tab or page @section Section of the page; may be one of
//-"", "search", "sort", "new", "invite", "manage"
internalLinkTypeContactsPage section:string = InternalLinkType;

//@description The link is a link to a channel direct messages chat by the username of the channel. Call searchPublicChat with the given chat username to process the link.
//-If the chat is found and is a channel, open the direct messages chat of the channel
//@channel_username Username of the channel
internalLinkTypeDirectMessagesChat channel_username:string = InternalLinkType;

//@description The link is a link to a game. Call searchPublicChat with the given bot username, check that the user is a bot,
//-ask the current user to select a chat to send the game to, and then call sendMessage with inputMessageGame
//@bot_username Username of the bot that owns the game
//@game_short_name Short name of the game
internalLinkTypeGame bot_username:string game_short_name:string = InternalLinkType;

//@description The link is a link to a gift auction. Call getGiftAuctionState with the given auction identifier to process the link
//@auction_id Unique identifier of the auction
internalLinkTypeGiftAuction auction_id:string = InternalLinkType;

//@description The link is a link to a gift collection. Call searchPublicChat with the given username, then call getReceivedGifts with the received gift owner identifier
//-and the given collection identifier, then show the collection if received
//@gift_owner_username Username of the owner of the gift collection
//@collection_id Gift collection identifier
internalLinkTypeGiftCollection gift_owner_username:string collection_id:int32 = InternalLinkType;

//@description The link is a link to a group call that isn't bound to a chat. Use getGroupCallParticipants to get the list of group call participants and show them on the join group call screen.
//-Call joinGroupCall with the given invite_link to join the call
//@invite_link Internal representation of the invite link
internalLinkTypeGroupCall invite_link:string = InternalLinkType;

//@description The link must be opened in an Instant View. Call getWebPageInstantView with the given URL to process the link.
//-If Instant View is found, then show it; otherwise, open the fallback URL in an external browser
//@url URL to be passed to getWebPageInstantView
//@fallback_url A URL to open if getWebPageInstantView fails
internalLinkTypeInstantView url:string fallback_url:string = InternalLinkType;

//@description The link is a link to an invoice. Call getPaymentForm with the given invoice name to process the link @invoice_name Name of the invoice
internalLinkTypeInvoice invoice_name:string = InternalLinkType;

//@description The link is a link to a language pack. Call getLanguagePackInfo with the given language pack identifier to process the link.
//-If the language pack is found and the user wants to apply it, then call setOption for the option "language_pack_id"
//@language_pack_id Language pack identifier
internalLinkTypeLanguagePack language_pack_id:string = InternalLinkType;

//@description The link is a link to a live story. Call searchPublicChat with the given chat username, then getChatActiveStories to get active stories in the chat,
//-then find a live story among active stories of the chat, and then joinLiveStory to join the live story
//@story_poster_username Username of the poster of the story
internalLinkTypeLiveStory story_poster_username:string = InternalLinkType;

//@description The link is a link to the main Web App of a bot. Call searchPublicChat with the given bot username, check that the user is a bot and has the main Web App.
//-If the bot can be added to the attachment menu, then use getAttachmentMenuBot to receive information about the bot, then if the bot isn't added to the side menu,
//-show a disclaimer about Mini Apps being third-party applications, ask the user to accept their terms of service and confirm adding the bot to the side and attachment menu,
//-then if the user accepts the terms and confirms adding, use toggleBotIsAddedToAttachmentMenu to add the bot.
//-Then, use getMainWebApp with the given start parameter and mode and open the returned URL as a Web App
//@bot_username Username of the bot
//@start_parameter Start parameter to be passed to getMainWebApp
//@mode The mode to be passed to getMainWebApp
internalLinkTypeMainWebApp bot_username:string start_parameter:string mode:WebAppOpenMode = InternalLinkType;

//@description The link is a link to a Telegram message or a forum topic. Call getMessageLinkInfo with the given URL to process the link,
//-and then open the received forum topic or chat and show the message there
//@url URL to be passed to getMessageLinkInfo
internalLinkTypeMessage url:string = InternalLinkType;

//@description The link contains a message draft text. A share screen needs to be shown to the user; then the chosen chat must be opened and the text must be added to the input field
//@text Message draft text
//@contains_link True, if the first line of the text contains a link. If true, the input field needs to be focused and the text after the link must be selected
internalLinkTypeMessageDraft text:formattedText contains_link:Bool = InternalLinkType;

//@description The link is a link to the My Profile application page @section Section of the page; may be one of
//-"", "posts", "posts/all-stories", "posts/add-album", "gifts", "archived-posts"
internalLinkTypeMyProfilePage section:string = InternalLinkType;

//@description The link is a link to the screen for creating a new channel chat
internalLinkTypeNewChannelChat = InternalLinkType;

//@description The link is a link to the screen for creating a new group chat
internalLinkTypeNewGroupChat = InternalLinkType;

//@description The link is a link to the screen for creating a new private chat with a contact
internalLinkTypeNewPrivateChat = InternalLinkType;

//@description The link is a link to open the story posting interface @content_type The type of the content of the story to post; may be null if unspecified
internalLinkTypeNewStory content_type:StoryContentType = InternalLinkType;

//@description The link is an OAuth link. Call getOauthLinkInfo with the given URL to process the link if the link was received from outside of the application; otherwise, ignore it.
//-After getOauthLinkInfo, show the user a confirmation dialog and process it with checkOauthRequestMatchCode, acceptOauthRequest, or declineOauthRequest
//@url URL to be passed to getOauthLinkInfo
internalLinkTypeOauth url:string = InternalLinkType;

//@description The link contains a request for Telegram Passport data.
//-Call getPassportAuthorizationForm with the given parameters to process the link if the link was received from outside of the application; otherwise, ignore it
//@bot_user_id User identifier of the service's bot; the corresponding user may not be known yet
//@scope Telegram Passport element types requested by the service
//@public_key Service's public key
//@nonce Unique request identifier provided by the service
//@callback_url An HTTP URL to open once the request is finished, canceled, or failed with the parameters tg_passport=success, tg_passport=cancel, or tg_passport=error&error=..., respectively.
//-If empty, then the onActivityResult method must be used to return the response on Android,
//-or the link tgbot{bot_user_id}://passport/success or tgbot{bot_user_id}://passport/cancel must be opened otherwise
internalLinkTypePassportDataRequest bot_user_id:int53 scope:string public_key:string nonce:string callback_url:string = InternalLinkType;

//@description The link can be used to confirm ownership of a phone number to prevent account deletion.
//-Call sendPhoneNumberCode with the given phone number and with phoneNumberCodeTypeConfirmOwnership with the given hash to process the link.
//-If succeeded, call checkPhoneNumberCode to check the code entered by the user, or resendPhoneNumberCode to resend it
//@hash Hash value from the link
//@phone_number Phone number value from the link
internalLinkTypePhoneNumberConfirmation hash:string phone_number:string = InternalLinkType;

//@description The link is a link to the Premium features screen of the application from which the user can subscribe to Telegram Premium.
//-Call getPremiumFeatures with the given referrer to process the link
//@referrer Referrer specified in the link
internalLinkTypePremiumFeaturesPage referrer:string = InternalLinkType;

//@description The link is a link with a Telegram Premium gift code. Call checkPremiumGiftCode with the given code to process the link.
//-If the code is valid and the user wants to apply it, then call applyPremiumGiftCode
//@code The Telegram Premium gift code
internalLinkTypePremiumGiftCode code:string = InternalLinkType;

//@description The link is a link to the screen for gifting Telegram Premium subscriptions to friends via inputInvoiceTelegram with telegramPaymentPurposePremiumGift payments or in-store purchases
//@referrer Referrer specified in the link
internalLinkTypePremiumGiftPurchase referrer:string = InternalLinkType;

//@description The link is a link to a proxy. Call addProxy with the given parameters to process the link and add the proxy
//@proxy The proxy; may be null if the proxy is unsupported, in which case an alert can be shown to the user
internalLinkTypeProxy proxy:proxy = InternalLinkType;

//@description The link is a link to a chat by its username. Call searchPublicChat with the given chat username to process the link.
//-If the chat is found, open its profile information screen or the chat itself.
//-If the draft text isn't empty and the chat is a private chat with a regular user, then put the draft text in the input field
//@chat_username Username of the chat
//@draft_text Draft text for the message to send in the chat
//@open_profile True, if the chat profile information screen must be opened; otherwise, the chat itself must be opened
//@unpaid_messages_token Token that allows the current user to send unpaid messages; may be empty if none.
//-If the token isn't empty and the chat is a private chat with a regular user, then call applyUnpaidMessagesToken with the user and the token
internalLinkTypePublicChat chat_username:string draft_text:string open_profile:Bool unpaid_messages_token:string = InternalLinkType;

//@description The link can be used to log in the current user on another device, but it must be scanned from a QR code using the in-app camera. An alert similar to
//-"This code can be used to allow someone to log in to your Telegram account. To confirm Telegram login, please go to Settings > Devices > Scan QR and scan the code" needs to be shown
internalLinkTypeQrCodeAuthentication = InternalLinkType;

//@description The link is a link to create a managed bot. Call searchPublicChat with the given manager bot username.
//-If the chat is found, the chat is a chat with a bot, and the bot has can_manage_bots == true, then show a bot creation confirmation dialog
//-with the given suggested_bot_username and suggested_bot_name. If the user agrees, call createBot with via_link == true to create the bot
//@manager_bot_username Username of the bot that will manage the new bot
//@suggested_bot_username Suggested username for the bot; always ends with "bot" or a string from updateAllowedBotUsernamePremiumSuffixes, case-insensitive
//@suggested_bot_name Suggested name for the bot; may be empty if not specified
internalLinkTypeRequestManagedBot manager_bot_username:string suggested_bot_username:string suggested_bot_name:string = InternalLinkType;

//@description The link forces a restore of App Store purchases when opened. For the official iOS application only
internalLinkTypeRestorePurchases = InternalLinkType;

//@description The link is a link to the Saved Messages chat. Call createPrivateChat with getOption("my_id") and open the chat
internalLinkTypeSavedMessages = InternalLinkType;

//@description The link is a link to the global chat and messages search field
internalLinkTypeSearch = InternalLinkType;

//@description The link is a link to application settings @section Section of the application settings to open; may be null if none
internalLinkTypeSettings section:SettingsSection = InternalLinkType;

//@description The link is a link to the Telegram Star purchase section of the application
//@star_count The number of Telegram Stars that must be owned by the user
//@purpose Purpose of the Telegram Star purchase. An arbitrary string specified by the server, for example, "subs" if the Telegram Stars are required to extend channel subscriptions
internalLinkTypeStarPurchase star_count:int53 purpose:string = InternalLinkType;

//@description The link is a link to a sticker set. Call searchStickerSet with the given sticker set name to process the link and show the sticker set.
//-If the sticker set is found and the user wants to add it, then call changeStickerSet
//@sticker_set_name Name of the sticker set
//@expect_custom_emoji True, if the sticker set is expected to contain custom emoji
internalLinkTypeStickerSet sticker_set_name:string expect_custom_emoji:Bool = InternalLinkType;

//@description The link is a link to a story.
//-Call searchPublicChat with the given poster username, then call getStory with the received chat identifier and the given story identifier, then show the story if received
//@story_poster_username Username of the poster of the story
//@story_id Story identifier
internalLinkTypeStory story_poster_username:string story_id:int32 = InternalLinkType;

//@description The link is a link to an album of stories. Call searchPublicChat with the given username, then call getStoryAlbumStories with the received chat identifier
//-and the given story album identifier, then show the story album if received
//@story_album_owner_username Username of the owner of the story album
//@story_album_id Story album identifier
internalLinkTypeStoryAlbum story_album_owner_username:string story_album_id:int32 = InternalLinkType;

//@description The link is a link to a text composition style. Call searchTextCompositionStyle with the given style name to get information about the style.
//-If the style is found and the user wants to add it, then call addTextCompositionStyle
//@style_name Name of the style
internalLinkTypeTextCompositionStyle style_name:string = InternalLinkType;

//@description The link is a link to a cloud theme. TDLib has no theme support yet @theme_name Name of the theme
internalLinkTypeTheme theme_name:string = InternalLinkType;

//@description The link is a universal TON Connect link
//@version TON Connect version
//@dapp_client_id Hex-encoded public X25519 key of the dApp
//@connect_request TON Connect connect request
//@return_strategy Request return strategy; one of "back", "none", or a URL to open
//@rpc_request Embedded RPC request represented as base64url-encoded JSON
//@trace_id Identifier to trace the connection request
internalLinkTypeTonConnect version:int32 dapp_client_id:string connect_request:tonConnectConnectRequest return_strategy:string rpc_request:string trace_id:string = InternalLinkType;

//@description The link is a link for sending Grams from the user's TON wallet
//@receiver Chosen receiver of the transfer; may be null if none
//@gram_amount The pre-filled amount to send, in the smallest units of TON Grams
internalLinkTypeTonWalletTransfer receiver:TonWalletTransferReceiver gram_amount:int64 = InternalLinkType;

//@description The link is an unknown tg: link. Call getDeepLinkInfo to process the link @link Link to be passed to getDeepLinkInfo
internalLinkTypeUnknownDeepLink link:string = InternalLinkType;

//@description The link is a link to an upgraded gift. Call getUpgradedGift with the given name to process the link @name Name of the unique gift
internalLinkTypeUpgradedGift name:string = InternalLinkType;

//@description The link is a link to a user by their phone number. Call searchUserByPhoneNumber with the given phone number to process the link.
//-If the user is found, then call createPrivateChat and open the user's profile information screen or the chat itself. If the draft text isn't empty, then put the draft text in the input field
//@phone_number Phone number of the user
//@draft_text Draft text for the message to send in the chat
//@open_profile True, if the user's profile information screen must be opened; otherwise, the chat itself must be opened
//@unpaid_messages_token Token that allows the current user to send unpaid messages to the user; may be empty if none.
//-If the token isn't empty and the user is found, then call applyUnpaidMessagesToken with the user and the token
internalLinkTypeUserPhoneNumber phone_number:string draft_text:string open_profile:Bool unpaid_messages_token:string = InternalLinkType;

//@description The link is a link to a user by a temporary token. Call searchUserByToken with the given token to process the link.
//-If the user is found, then call createPrivateChat and open the chat
//@token The token
//@unpaid_messages_token Token that allows the current user to send unpaid messages to the user; may be empty if none.
//-If the token isn't empty and the user is found, then call applyUnpaidMessagesToken with the user and the token
internalLinkTypeUserToken token:string unpaid_messages_token:string = InternalLinkType;

//@description The link is a link to a video chat. Call searchPublicChat with the given chat username, and then joinVideoChat with the given invite hash to process the link
//@chat_username Username of the chat with the video chat
//@invite_hash If non-empty, invite hash to be used to join the video chat without being muted by administrators
//@is_live_stream True, if the video chat is expected to be a live stream in a channel or a broadcast group
internalLinkTypeVideoChat chat_username:string invite_hash:string is_live_stream:Bool = InternalLinkType;

//@description The link is a link to a Web App. Call searchPublicChat with the given bot username and check that the user is a bot.
//-If the bot is restricted for the current user, then show an error message.
//-Otherwise, call searchWebApp with the received bot and the given web_app_short_name. Process the received foundWebApp by showing a confirmation dialog if needed.
//-If the bot can be added to the attachment or side menu, but isn't added yet, then show a disclaimer about Mini Apps being third-party applications instead of the dialog
//-and ask the user to accept their terms of service. If the user accepts the terms and confirms adding, then use toggleBotIsAddedToAttachmentMenu to add the bot.
//-Then, call getWebAppLinkUrl and open the returned URL as a Web App
//@bot_username Username of the bot that owns the Web App
//@web_app_short_name Short name of the Web App
//@start_parameter Start parameter to be passed to getWebAppLinkUrl
//@mode The mode in which the Web App must be opened
internalLinkTypeWebApp bot_username:string web_app_short_name:string start_parameter:string mode:WebAppOpenMode = InternalLinkType;


//@description Contains an HTTPS link to a message in a supergroup or channel, or a forum topic @link The link @is_public True, if the link will work for non-members of the chat
messageLink link:string is_public:Bool = MessageLink;

//@description Contains information about a link to a message or a forum topic in a chat
//@is_public True, if the link is a public link for a message or a forum topic in a chat
//@chat_id If found, the identifier of the chat to which the link points; 0 otherwise
//@topic_id Identifier of the specific topic in which the message must be opened, or a topic to open if the message is missing; may be null if none
//@message If found, the linked message; may be null
//@media_timestamp Timestamp from which the video/audio/video note/voice note/story playing must start, in seconds; 0 if not specified. The media can be in the message content or in its link preview
//@checklist_task_id Identifier of the checklist task that is linked; 0 if none
//@poll_option_id Identifier of the poll option that is linked; empty if none
//@for_album True, if the whole media album to which the message belongs is linked
messageLinkInfo is_public:Bool chat_id:int53 topic_id:MessageTopic message:message media_timestamp:int32 checklist_task_id:int32 poll_option_id:string for_album:Bool = MessageLinkInfo;


//@description Contains an HTTPS link to boost a chat @link The link @is_public True, if the link will work for non-members of the chat
chatBoostLink link:string is_public:Bool = ChatBoostLink;

//@description Contains information about a link to boost a chat
//@is_public True, if the link will work for non-members of the chat
//@chat_id Identifier of the chat to which the link points; 0 if the chat isn't found
chatBoostLinkInfo is_public:Bool chat_id:int53 = ChatBoostLinkInfo;


//@class BlockList @description Describes type of block list

//@description The main block list that disallows writing messages to the current user, receiving their status and photo, viewing of stories, and some other actions
blockListMain = BlockList;

//@description The block list that disallows viewing of stories of the current user
blockListStories = BlockList;


//@class FileType @description Represents the type of file

//@description The data is not a file
fileTypeNone = FileType;

//@description The file is an animation
fileTypeAnimation = FileType;

//@description The file is an audio file
fileTypeAudio = FileType;

//@description The file is a document
fileTypeDocument = FileType;

//@description The file is a video for a live photo
fileTypeLivePhotoVideo = FileType;

//@description The file is a notification sound
fileTypeNotificationSound = FileType;

//@description The file is a photo
fileTypePhoto = FileType;

//@description The file is a photo published as a story
fileTypePhotoStory = FileType;

//@description The file is a profile photo
fileTypeProfilePhoto = FileType;

//@description The file was sent to a secret chat (the file type is not known to the server)
fileTypeSecret = FileType;

//@description The file is a thumbnail of a file from a secret chat
fileTypeSecretThumbnail = FileType;

//@description The file is a file from Secure storage used for storing Telegram Passport files
fileTypeSecure = FileType;

//@description The file is a self-destructing video for a live photo in a private chat
fileTypeSelfDestructingLivePhotoVideo = FileType;

//@description The file is a self-destructing photo in a private chat
fileTypeSelfDestructingPhoto = FileType;

//@description The file is a self-destructing video in a private chat
fileTypeSelfDestructingVideo = FileType;

//@description The file is a self-destructing video note in a private chat
fileTypeSelfDestructingVideoNote = FileType;

//@description The file is a self-destructing voice note in a private chat
fileTypeSelfDestructingVoiceNote = FileType;

//@description The file is a sticker
fileTypeSticker = FileType;

//@description The file is a thumbnail of another file
fileTypeThumbnail = FileType;

//@description The file type is not yet known
fileTypeUnknown = FileType;

//@description The file is a video
fileTypeVideo = FileType;

//@description The file is a video note
fileTypeVideoNote = FileType;

//@description The file is a video published as a story
fileTypeVideoStory = FileType;

//@description The file is a voice note
fileTypeVoiceNote = FileType;

//@description The file is a wallpaper or a background pattern
fileTypeWallpaper = FileType;


//@description Contains the storage usage statistics for a specific file type
//@file_type File type
//@size Total size of the files, in bytes
//@count Total number of files
storageStatisticsByFileType file_type:FileType size:int53 count:int32 = StorageStatisticsByFileType;

//@description Contains the storage usage statistics for a specific chat
//@chat_id Chat identifier; 0 if none
//@size Total size of the files in the chat, in bytes
//@count Total number of files in the chat
//@by_file_type Statistics split by file types
storageStatisticsByChat chat_id:int53 size:int53 count:int32 by_file_type:vector<storageStatisticsByFileType> = StorageStatisticsByChat;

//@description Contains the exact storage usage statistics split by chats and file type
//@size Total size of files, in bytes
//@count Total number of files
//@by_chat Statistics split by chats
storageStatistics size:int53 count:int32 by_chat:vector<storageStatisticsByChat> = StorageStatistics;

//@description Contains approximate storage usage statistics, excluding files of unknown file type
//@files_size Approximate total size of files, in bytes
//@file_count Approximate number of files
//@database_size Size of the database
//@language_pack_database_size Size of the language pack database
//@log_size Size of the TDLib internal log
storageStatisticsFast files_size:int53 file_count:int32 database_size:int53 language_pack_database_size:int53 log_size:int53 = StorageStatisticsFast;

//@description Contains database statistics
//@statistics Database statistics in an unspecified human-readable format
databaseStatistics statistics:string = DatabaseStatistics;


//@class NetworkType @description Represents the type of network

//@description The network is not available
networkTypeNone = NetworkType;

//@description A mobile network
networkTypeMobile = NetworkType;

//@description A mobile roaming network
networkTypeMobileRoaming = NetworkType;

//@description A Wi-Fi network
networkTypeWiFi = NetworkType;

//@description A different network type (e.g., Ethernet network)
networkTypeOther = NetworkType;


//@class NetworkStatisticsEntry @description Contains statistics about network usage

//@description Contains information about the total amount of data that was used to send and receive files
//@file_type Type of the file the data is part of; pass null if the data isn't related to files
//@network_type Type of the network the data was sent through. Call setNetworkType to maintain the actual network type
//@sent_bytes Total number of bytes sent
//@received_bytes Total number of bytes received
networkStatisticsEntryFile file_type:FileType network_type:NetworkType sent_bytes:int53 received_bytes:int53 = NetworkStatisticsEntry;

//@description Contains information about the total amount of data that was used for calls
//@network_type Type of the network the data was sent through. Call setNetworkType to maintain the actual network type
//@sent_bytes Total number of bytes sent
//@received_bytes Total number of bytes received
//@duration Total call duration, in seconds
networkStatisticsEntryCall network_type:NetworkType sent_bytes:int53 received_bytes:int53 duration:double = NetworkStatisticsEntry;

//@description A full list of available network statistic entries
//@since_date Point in time (Unix timestamp) from which the statistics are collected
//@entries Network statistics entries
networkStatistics since_date:int32 entries:vector<NetworkStatisticsEntry> = NetworkStatistics;


//@description Contains auto-download settings
//@is_auto_download_enabled True, if the auto-download is enabled
//@max_photo_file_size The maximum size of a photo file to be auto-downloaded, in bytes
//@max_video_file_size The maximum size of a video file to be auto-downloaded, in bytes
//@max_other_file_size The maximum size of other file types to be auto-downloaded, in bytes
//@video_upload_bitrate The maximum suggested bitrate for uploaded videos, in kbit/s
//@preload_large_videos True, if the beginning of video files needs to be preloaded for instant playback
//@preload_next_audio True, if the next audio track needs to be preloaded while the user is listening to an audio file
//@preload_stories True, if stories need to be preloaded
//@use_less_data_for_calls True, if the "use less data for calls" option needs to be enabled
autoDownloadSettings is_auto_download_enabled:Bool max_photo_file_size:int32 max_video_file_size:int53 max_other_file_size:int53 video_upload_bitrate:int32 preload_large_videos:Bool preload_next_audio:Bool preload_stories:Bool use_less_data_for_calls:Bool = AutoDownloadSettings;

//@description Contains auto-download settings presets for the current user
//@low Preset with the lowest settings; expected to be used by default when roaming
//@medium Preset with medium settings; expected to be used by default when using mobile data
//@high Preset with the highest settings; expected to be used by default when connected on Wi-Fi
autoDownloadSettingsPresets low:autoDownloadSettings medium:autoDownloadSettings high:autoDownloadSettings = AutoDownloadSettingsPresets;


//@class AutosaveSettingsScope @description Describes scope of autosave settings

//@description Autosave settings applied to all private chats without chat-specific settings
autosaveSettingsScopePrivateChats = AutosaveSettingsScope;

//@description Autosave settings applied to all basic group and supergroup chats without chat-specific settings
autosaveSettingsScopeGroupChats = AutosaveSettingsScope;

//@description Autosave settings applied to all channel chats without chat-specific settings
autosaveSettingsScopeChannelChats = AutosaveSettingsScope;

//@description Autosave settings applied to a chat @chat_id Chat identifier
autosaveSettingsScopeChat chat_id:int53 = AutosaveSettingsScope;


//@description Contains autosave settings for an autosave settings scope
//@autosave_photos True, if photo autosave is enabled
//@autosave_videos True, if video autosave is enabled
//@max_video_file_size The maximum size of a video file to be autosaved, in bytes; 512 KB - 4000 MB
scopeAutosaveSettings autosave_photos:Bool autosave_videos:Bool max_video_file_size:int53 = ScopeAutosaveSettings;

//@description Contains autosave settings for a chat, which override default settings for the corresponding scope
//@chat_id Chat identifier
//@settings Autosave settings for the chat
autosaveSettingsException chat_id:int53 settings:scopeAutosaveSettings = AutosaveSettingsException;

//@description Describes autosave settings
//@private_chat_settings Default autosave settings for private chats
//@group_settings Default autosave settings for basic group and supergroup chats
//@channel_settings Default autosave settings for channel chats
//@exceptions Autosave settings for specific chats
autosaveSettings private_chat_settings:scopeAutosaveSettings group_settings:scopeAutosaveSettings channel_settings:scopeAutosaveSettings exceptions:vector<autosaveSettingsException> = AutosaveSettings;


//@description Describes an exception for built-in browser usage
//@url URL for which the exception is made
//@domain Domain of the URL. All URLs on the domain and subdomains of the domain are subject to the exception
//@title Title of the website
//@favicon_custom_emoji_id Identifier of the custom emoji with the favicon of the website; may be 0 if unknown, in which case the first letter of the domain must be used
webDomainException url:string domain:string title:string favicon_custom_emoji_id:int64 = WebDomainException;

//@description Describes web browser settings
//@open_external_browser True, if links are opened in an external browser by default
//@external_exceptions The list of websites that must always be opened in an external browser
//@in_app_exceptions The list of websites that must always be opened in the in-app browser
//@display_close_button True, if a close button must be shown in the in-app browser; for the Android app only
webBrowserSettings open_external_browser:Bool external_exceptions:vector<webDomainException> in_app_exceptions:vector<webDomainException> display_close_button:Bool = WebBrowserSettings;


//@class WebBrowserType @description Describes the type of web browser

//@description An external web browser
webBrowserTypeExternal = WebBrowserType;

//@description The in-app browser
webBrowserTypeInApp = WebBrowserType;


//@class ConnectionState @description Describes the current state of the connection to Telegram servers

//@description Waiting for the network to become available. Use setNetworkType to change the available network type
connectionStateWaitingForNetwork = ConnectionState;

//@description Establishing a connection with a proxy server
connectionStateConnectingToProxy = ConnectionState;

//@description Establishing a connection to the Telegram servers
connectionStateConnecting = ConnectionState;

//@description Downloading data expected to be received while the application was offline
connectionStateUpdating = ConnectionState;

//@description There is a working connection to the Telegram servers
connectionStateReady = ConnectionState;


//@description Describes parameters for age verification of the current user
//@min_age The minimum age required to view restricted content
//@verification_bot_username Username of the bot whose main Web App may be used to verify the age of the user
//@country Unique name for the country or region whose legislation required age verification. May be used to get the corresponding localization key
ageVerificationParameters min_age:int32 verification_bot_username:string country:string = AgeVerificationParameters;


//@class TopChatCategory @description Represents the categories of chats for which a list of frequently used chats can be retrieved

//@description A category containing frequently used private chats with non-bot users
topChatCategoryUsers = TopChatCategory;

//@description A category containing frequently used private chats with bot users
topChatCategoryBots = TopChatCategory;

//@description A category containing frequently used basic groups and supergroups
topChatCategoryGroups = TopChatCategory;

//@description A category containing frequently used channels
topChatCategoryChannels = TopChatCategory;

//@description A category containing frequently used chats with inline bots sorted by their usage in inline mode
topChatCategoryInlineBots = TopChatCategory;

//@description A category containing frequently used chats with bots that were used as guest bots
topChatCategoryGuestBots = TopChatCategory;

//@description A category containing frequently used chats with bots whose Web Apps were opened
topChatCategoryWebAppBots = TopChatCategory;

//@description A category containing frequently used chats used for calls
topChatCategoryCalls = TopChatCategory;

//@description A category containing frequently used chats used to forward messages
topChatCategoryForwardChats = TopChatCategory;


//@description Contains 0-based match position @position The position of the match
foundPosition position:int32 = FoundPosition;

//@description Contains 0-based positions of matched objects @total_count Total number of matched objects @positions The positions of the matched objects
foundPositions total_count:int32 positions:vector<int32> = FoundPositions;


//@class TMeUrlType @description Describes the type of URL linking to an internal Telegram entity

//@description A URL linking to a user @user_id Identifier of the user
tMeUrlTypeUser user_id:int53 = TMeUrlType;

//@description A URL linking to a public supergroup or channel @supergroup_id Identifier of the supergroup or channel
tMeUrlTypeSupergroup supergroup_id:int53 = TMeUrlType;

//@description A chat invite link @info Information about the chat invite link
tMeUrlTypeChatInvite info:chatInviteLinkInfo = TMeUrlType;

//@description A URL linking to a sticker set @sticker_set_id Identifier of the sticker set
tMeUrlTypeStickerSet sticker_set_id:int64 = TMeUrlType;

//@description Represents a URL linking to an internal Telegram entity @url URL @type Type of the URL
tMeUrl url:string type:TMeUrlType = TMeUrl;

//@description Contains a list of t.me URLs @urls List of URLs
tMeUrls urls:vector<tMeUrl> = TMeUrls;


//@class SuggestedAction @description Describes an action suggested to the current user

//@description Suggests that the user enable the archive_and_mute_new_chats_from_unknown_users setting in archiveChatListSettings
suggestedActionEnableArchiveAndMuteNewChats = SuggestedAction;

//@description Suggests that the user check whether they still remember their 2-step verification password
suggestedActionCheckPassword = SuggestedAction;

//@description Suggests that the user check whether the authorization phone number is correct and change the phone number if it is inaccessible
suggestedActionCheckPhoneNumber = SuggestedAction;

//@description Suggests that the user view a hint about the meaning of one and two check marks on sent messages
suggestedActionViewChecksHint = SuggestedAction;

//@description Suggests that the user view a hint about receiving the first TON wallet transfer
suggestedActionViewFirstTonWalletTransferHint = SuggestedAction;

//@description Suggests that the user convert the specified supergroup to a broadcast group @supergroup_id Supergroup identifier
suggestedActionConvertToBroadcastGroup supergroup_id:int53 = SuggestedAction;

//@description Suggests that the user set a 2-step verification password to be able to log in again
//@authorization_delay The number of days to pass between consecutive authorizations if the user declines to set a password; if 0, then the user is advised to set the password for security reasons
suggestedActionSetPassword authorization_delay:int32 = SuggestedAction;

//@description Suggests that the user upgrade the Premium subscription from monthly payments to annual payments
suggestedActionUpgradePremium = SuggestedAction;

//@description Suggests that the user restore a recently expired Premium subscription
suggestedActionRestorePremium = SuggestedAction;

//@description Suggests that the user subscribe to the Premium subscription with annual payments
suggestedActionSubscribeToAnnualPremium = SuggestedAction;

//@description Suggests that the user gift Telegram Premium to friends for Christmas
suggestedActionGiftPremiumForChristmas = SuggestedAction;

//@description Suggests that the user set their birthdate
suggestedActionSetBirthdate = SuggestedAction;

//@description Suggests that the user set a profile photo
suggestedActionSetProfilePhoto = SuggestedAction;

//@description Suggests that the user extend their expiring Telegram Premium subscription @manage_premium_subscription_url A URL for managing the Telegram Premium subscription
suggestedActionExtendPremium manage_premium_subscription_url:string = SuggestedAction;

//@description Suggests that the user extend their expiring Telegram Star subscriptions. Call getStarSubscriptions with only_expiring == true
//-to get the number of expiring subscriptions and the number of Telegram Stars that must be bought
suggestedActionExtendStarSubscriptions = SuggestedAction;

//@description A custom suggestion to be shown at the top of the chat list
//@name Unique name of the suggestion
//@title Title of the suggestion
//@param_description Description of the suggestion
//@url The link to open when the suggestion is clicked
suggestedActionCustom name:string title:formattedText description:formattedText url:string = SuggestedAction;

//@description Suggests that the user add a login email address. Call isLoginEmailAddressRequired, and then setLoginEmailAddress or checkLoginEmailAddressCode to change the login email address
//@can_be_hidden True, if the suggested action can be hidden using hideSuggestedAction. Otherwise, the user must not be able to use the application without setting up the email address
suggestedActionSetLoginEmailAddress can_be_hidden:Bool = SuggestedAction;

//@description Suggests that the user add a passkey for login using addLoginPasskey
suggestedActionAddLoginPasskey = SuggestedAction;


//@description Contains a counter @count Count
count count:int32 = Count;

//@description Contains some text @text Text
text text:string = Text;

//@description Contains some binary data @data Data
data data:bytes = Data;

//@description Contains a value representing a number of seconds @seconds Number of seconds
seconds seconds:double = Seconds;

//@description Contains size of downloaded prefix of a file @size The prefix size, in bytes
fileDownloadedPrefixSize size:int53 = FileDownloadedPrefixSize;

//@description Contains a number of Telegram Stars @star_count Number of Telegram Stars
starCount star_count:int53 = StarCount;


//@description Contains information about a tg: deep link @text Text to be shown to the user @need_update_application True, if the user must be asked to update the application
deepLinkInfo text:formattedText need_update_application:Bool = DeepLinkInfo;


//@class TextParseMode @description Describes the way the text needs to be parsed for text entities

//@description The text uses Markdown-style formatting
//@version Version of the parser: 0 or 1 for the Telegram Bot API "Markdown" parse mode; 2 for the Telegram Bot API "MarkdownV2" parse mode
textParseModeMarkdown version:int32 = TextParseMode;

//@description The text uses HTML-style formatting. The same as the Telegram Bot API "HTML" parse mode
textParseModeHTML = TextParseMode;


//@class ProxyType @description Describes the type of proxy server

//@description A SOCKS5 proxy server @username Username for logging in; may be empty @password Password for logging in; may be empty
proxyTypeSocks5 username:string password:string = ProxyType;

//@description An HTTP transparent proxy server
//@username Username for logging in; may be empty
//@password Password for logging in; may be empty
//@http_only Pass true if the proxy supports only HTTP requests and doesn't support transparent TCP connections via the HTTP CONNECT method
proxyTypeHttp username:string password:string http_only:Bool = ProxyType;

//@description An MTProto proxy server @secret The proxy's secret in hexadecimal encoding
proxyTypeMtproto secret:string = ProxyType;

//@description A web proxy server. MTProto traffic goes through an HTTPS relay page hosted by the application in a hidden web view; see updateWebProxyCarrierOpened.
//-The proxy server must be a domain name and the port must be 443
//@path Base path of the relay on the server, without leading and trailing slashes; may be empty. Consists of 0-128 characters;
//-each "/"-separated segment must match [A-Za-z0-9][A-Za-z0-9_-]*
//@secret The MTProto proxy secret in hexadecimal encoding; must be 16 bytes long, optionally prefixed with the byte 0xdd
proxyTypeWeb path:string secret:string = ProxyType;


//@description Contains information about a proxy server added to the list of proxies
//@id Unique identifier of the proxy
//@last_used_date Point in time (Unix timestamp) when the proxy was last used; 0 if never
//@is_enabled True, if the proxy is enabled now
//@comment Comment for the proxy added by the user
//@proxy The proxy
addedProxy id:int32 last_used_date:int32 is_enabled:Bool comment:string proxy:proxy = AddedProxy;

//@description Represents a list of added proxy servers @proxies List of proxy servers
addedProxies proxies:vector<addedProxy> = AddedProxies;


//@description Describes a web proxy carrier: an HTTPS relay page, which carries traffic of a web proxy and must be loaded by the application as the top-level document of a hidden web view.
//-Before loading the page, the application must arrange for an object named carrier.bridge_object_name to be defined in the top-level document whenever its origin is exactly carrier.origin,
//-and in no other document or frame. The object must be read-only and must have two members:
//-a method postMessage(value), which passes an ArrayBuffer or a typed array to processWebProxyCarrierMessage as webProxyCarrierMessageBinary, passes a string as webProxyCarrierMessageText,
//-and rejects any other value; and a property onmessage, which the page sets to a function. The application delivers data to the page by calling that function with an object {data: value},
//-where value is an ArrayBuffer for binary data and a string for text. Each carrier needs its own web view
//@id Unique identifier of the carrier
//@proxy_id Identifier of the added proxy that uses the carrier; 0 if the carrier is used by pingProxy or testProxy
//@url The HTTPS URL to load. The URL contains the capability for the proxy and a fragment, which must be kept; the URL must never be logged or shown to the user
//@origin Origin of the relay page, for example, "https://proxy.example.com". The web view must not be allowed to navigate to another origin
//@path_prefix The only path prefix on carrier.origin from which the page may load resources or to which it may send requests, for example, "/" or "/relay/"
//@bridge_object_name Name of the object to define in the top-level document; currently, always "TelegramWebProxy"
//@is_temporary True, if the carrier is needed only to test the proxy and will be closed after the test.
//-The application may refuse to open such carriers, for example, to avoid creating a web view for every saved proxy
webProxyCarrier id:int32 proxy_id:int32 url:string origin:string path_prefix:string bridge_object_name:string is_temporary:Bool = WebProxyCarrier;


//@class WebProxyCarrierMessage @description Describes a message passed by the page of a web proxy carrier to postMessage of the bridge object

//@description A string message @text The string
webProxyCarrierMessageText text:string = WebProxyCarrierMessage;

//@description A binary message, passed as an ArrayBuffer or a typed array @data Data of the message
webProxyCarrierMessageBinary data:bytes = WebProxyCarrierMessage;


//@class WebProxyCarrierError @description Describes the reason why a web proxy carrier failed

//@description The application can't open the carrier because the platform can't create hidden web views or define the bridge object; TDLib will not retry until the proxy is enabled again
webProxyCarrierErrorUnsupported = WebProxyCarrierError;

//@description The application can't open the carrier now, for example, because it is in the background; TDLib will request it again after the next call to setNetworkType or after a delay
webProxyCarrierErrorPaused = WebProxyCarrierError;

//@description The page failed to load: a network, TLS, or HTTP error, or a forbidden navigation @message The error to be logged; must not contain the URL
webProxyCarrierErrorLoadFailed message:string = WebProxyCarrierError;

//@description The web view or its renderer process was terminated, or passing data between the application and the page failed
webProxyCarrierErrorTerminated = WebProxyCarrierError;

//@description The application refused to open a temporary carrier
webProxyCarrierErrorRefused = WebProxyCarrierError;


//@description A sticker to be added to a sticker set
//@sticker File with the sticker; must fit in a 512x512 square. For WEBP stickers, the file must be in WEBP or PNG format, which will be converted to WEBP server-side.
//-See https://core.telegram.org/animated_stickers#technical-requirements for technical requirements
//@format Format of the sticker
//@emojis String with 1-20 emoji corresponding to the sticker
//@mask_position Position where the mask is placed; pass null if not specified
//@keywords List of up to 20 keywords with a total length of up to 64 characters, which can be used to find the sticker
newSticker sticker:InputFile format:StickerFormat emojis:string mask_position:maskPosition keywords:vector<string> = NewSticker;


//@description Represents a date range
//@start_date Point in time (Unix timestamp) at which the date range begins
//@end_date Point in time (Unix timestamp) at which the date range ends
dateRange start_date:int32 end_date:int32 = DateRange;


//@description A value with information about its recent changes
//@value The current value
//@previous_value The value for the previous day
//@growth_rate_percentage The growth rate of the value, as a percentage
statisticalValue value:double previous_value:double growth_rate_percentage:double = StatisticalValue;


//@class StatisticalGraph @description Describes a statistical graph

//@description Graph data @json_data Graph data in JSON format @zoom_token If non-empty, a token that can be used to receive a zoomed-in graph
statisticalGraphData json_data:string zoom_token:string = StatisticalGraph;

//@description The graph data to be asynchronously loaded through getStatisticalGraph @token The token to use for data loading
statisticalGraphAsync token:string = StatisticalGraph;

//@description An error message to be shown to the user instead of the graph @error_message The error message
statisticalGraphError error_message:string = StatisticalGraph;


//@class ChatStatisticsObjectType @description Describes type of object for which statistics are provided

//@description Describes a message sent in the chat @message_id Message identifier
chatStatisticsObjectTypeMessage message_id:int53 = ChatStatisticsObjectType;

//@description Describes a story posted on behalf of the chat @story_id Story identifier
chatStatisticsObjectTypeStory story_id:int32 = ChatStatisticsObjectType;


//@description Contains statistics about interactions with a message sent in the chat or a story posted on behalf of the chat
//@object_type Type of the object
//@view_count Number of times the object was viewed
//@forward_count Number of times the object was forwarded
//@reaction_count Number of times reactions were added to the object
chatStatisticsInteractionInfo object_type:ChatStatisticsObjectType view_count:int32 forward_count:int32 reaction_count:int32 = ChatStatisticsInteractionInfo;

//@description Contains statistics about messages sent by a user
//@user_id User identifier
//@sent_message_count Number of sent messages
//@average_character_count Average number of characters in sent messages; 0 if unknown
chatStatisticsMessageSenderInfo user_id:int53 sent_message_count:int32 average_character_count:int32 = ChatStatisticsMessageSenderInfo;

//@description Contains statistics about administrator actions done by a user
//@user_id Administrator user identifier
//@deleted_message_count Number of messages deleted by the administrator
//@banned_user_count Number of users banned by the administrator
//@restricted_user_count Number of users restricted by the administrator
chatStatisticsAdministratorActionsInfo user_id:int53 deleted_message_count:int32 banned_user_count:int32 restricted_user_count:int32 = ChatStatisticsAdministratorActionsInfo;

//@description Contains statistics about the number of new members invited by a user
//@user_id User identifier
//@added_member_count Number of new members invited by the user
chatStatisticsInviterInfo user_id:int53 added_member_count:int32 = ChatStatisticsInviterInfo;


//@class ChatStatistics @description Contains detailed statistics about a chat

//@description Detailed statistics about a supergroup chat
//@period A period to which the statistics apply
//@member_count Number of members in the chat
//@message_count Number of messages sent to the chat
//@viewer_count Number of users who viewed messages in the chat
//@sender_count Number of users who sent messages to the chat
//@member_count_graph A graph containing the number of members in the chat
//@join_graph A graph containing the number of members who joined and left the chat
//@join_by_source_graph A graph containing the number of new member joins per source
//@language_graph A graph containing the distribution of active users per language
//@message_content_graph A graph containing the distribution of sent messages by content type
//@action_graph A graph containing the number of different actions in the chat
//@day_graph A graph containing the distribution of message views per hour
//@week_graph A graph containing the distribution of message views per day of the week
//@top_senders List of users who sent the most messages in the last week
//@top_administrators List of the most active administrators in the last week
//@top_inviters List of the most active inviters of new members in the last week
chatStatisticsSupergroup period:dateRange member_count:statisticalValue message_count:statisticalValue viewer_count:statisticalValue sender_count:statisticalValue member_count_graph:StatisticalGraph join_graph:StatisticalGraph join_by_source_graph:StatisticalGraph language_graph:StatisticalGraph message_content_graph:StatisticalGraph action_graph:StatisticalGraph day_graph:StatisticalGraph week_graph:StatisticalGraph top_senders:vector<chatStatisticsMessageSenderInfo> top_administrators:vector<chatStatisticsAdministratorActionsInfo> top_inviters:vector<chatStatisticsInviterInfo> = ChatStatistics;

//@description Detailed statistics about a channel chat
//@period A period to which the statistics apply
//@member_count Number of members in the chat
//@mean_message_view_count Mean number of times the recently sent messages were viewed
//@mean_message_share_count Mean number of times the recently sent messages were shared
//@mean_message_reaction_count Mean number of times reactions were added to the recently sent messages
//@mean_story_view_count Mean number of times the recently posted stories were viewed
//@mean_story_share_count Mean number of times the recently posted stories were shared
//@mean_story_reaction_count Mean number of times reactions were added to the recently posted stories
//@enabled_notifications_percentage A percentage of users with enabled notifications for the chat; 0-100
//@member_count_graph A graph containing the number of members in the chat
//@join_graph A graph containing the number of members who joined and left the chat
//@mute_graph A graph containing the number of members who muted and unmuted the chat
//@view_count_by_hour_graph A graph containing the number of message views in a given hour in the last two weeks
//@view_count_by_source_graph A graph containing the number of message views per source
//@join_by_source_graph A graph containing the number of new member joins per source
//@language_graph A graph containing the number of users who viewed chat messages per language
//@message_interaction_graph A graph containing the number of chat message views and shares
//@message_reaction_graph A graph containing the number of reactions on messages
//@story_interaction_graph A graph containing the number of story views and shares
//@story_reaction_graph A graph containing the number of reactions on stories
//@instant_view_interaction_graph A graph containing the number of views of instant views associated with the chat
//@recent_interactions Detailed statistics about the number of views and shares of recently sent messages and posted stories
chatStatisticsChannel period:dateRange member_count:statisticalValue mean_message_view_count:statisticalValue mean_message_share_count:statisticalValue mean_message_reaction_count:statisticalValue mean_story_view_count:statisticalValue mean_story_share_count:statisticalValue mean_story_reaction_count:statisticalValue enabled_notifications_percentage:double member_count_graph:StatisticalGraph join_graph:StatisticalGraph mute_graph:StatisticalGraph view_count_by_hour_graph:StatisticalGraph view_count_by_source_graph:StatisticalGraph join_by_source_graph:StatisticalGraph language_graph:StatisticalGraph message_interaction_graph:StatisticalGraph message_reaction_graph:StatisticalGraph story_interaction_graph:StatisticalGraph story_reaction_graph:StatisticalGraph instant_view_interaction_graph:StatisticalGraph recent_interactions:vector<chatStatisticsInteractionInfo> = ChatStatistics;


//@description Contains information about revenue earned from sponsored messages in a chat
//@cryptocurrency Cryptocurrency in which revenue is calculated
//@total_amount Total amount of the cryptocurrency earned, in the smallest units of the cryptocurrency
//@balance_amount Amount of the cryptocurrency that isn't withdrawn yet, in the smallest units of the cryptocurrency
//@available_amount Amount of the cryptocurrency available for withdrawal, in the smallest units of the cryptocurrency
//@withdrawal_enabled True, if the cryptocurrency can be withdrawn now or later
chatRevenueAmount cryptocurrency:string total_amount:int64 balance_amount:int64 available_amount:int64 withdrawal_enabled:Bool = ChatRevenueAmount;

//@description Detailed statistics about revenue earned from sponsored messages in a chat
//@revenue_by_hour_graph A graph containing the amount of revenue in a given hour
//@revenue_graph A graph containing the amount of revenue
//@revenue_amount Amount of earned revenue
//@usd_rate Current exchange rate of the cryptocurrency in which revenue is calculated to USD
chatRevenueStatistics revenue_by_hour_graph:StatisticalGraph revenue_graph:StatisticalGraph revenue_amount:chatRevenueAmount usd_rate:double = ChatRevenueStatistics;

//@description Detailed statistics about a message
//@message_interaction_graph A graph containing the number of message views and shares
//@message_reaction_graph A graph containing the number of message reactions
messageStatistics message_interaction_graph:StatisticalGraph message_reaction_graph:StatisticalGraph = MessageStatistics;

//@description Detailed statistics about a story
//@story_interaction_graph A graph containing the number of story views and shares
//@story_reaction_graph A graph containing the number of story reactions
storyStatistics story_interaction_graph:StatisticalGraph story_reaction_graph:StatisticalGraph = StoryStatistics;

//@description Detailed statistics about poll votes
//@vote_graph A graph containing the distribution of votes in the poll
pollVoteStatistics vote_graph:StatisticalGraph = PollVoteStatistics;


//@class RevenueWithdrawalState @description Describes state of a revenue withdrawal

//@description The withdrawal is pending
revenueWithdrawalStatePending = RevenueWithdrawalState;

//@description The withdrawal succeeded
//@date Point in time (Unix timestamp) when the withdrawal was completed
//@url The URL where the withdrawal transaction can be viewed
revenueWithdrawalStateSucceeded date:int32 url:string = RevenueWithdrawalState;

//@description The withdrawal failed
revenueWithdrawalStateFailed = RevenueWithdrawalState;


//@class ChatRevenueTransactionType @description Describes type of transaction for revenue earned from sponsored messages in a chat

//@description Describes an unsupported transaction
chatRevenueTransactionTypeUnsupported = ChatRevenueTransactionType;

//@description Describes earnings from sponsored messages in a chat in some time frame
//@start_date Point in time (Unix timestamp) when the earnings started
//@end_date Point in time (Unix timestamp) when the earnings ended
chatRevenueTransactionTypeSponsoredMessageEarnings start_date:int32 end_date:int32 = ChatRevenueTransactionType;

//@description Describes earnings from a published suggested post @user_id Identifier of the user who paid for the suggested post
chatRevenueTransactionTypeSuggestedPostEarnings user_id:int53 = ChatRevenueTransactionType;

//@description Describes a withdrawal of earnings through Fragment
//@withdrawal_date Point in time (Unix timestamp) when the earnings withdrawal started
//@state State of the withdrawal
chatRevenueTransactionTypeFragmentWithdrawal withdrawal_date:int32 state:RevenueWithdrawalState = ChatRevenueTransactionType;

//@description Describes a refund for a failed withdrawal of earnings through Fragment
//@refund_date Point in time (Unix timestamp) when the transaction was refunded
chatRevenueTransactionTypeFragmentRefund refund_date:int32 = ChatRevenueTransactionType;


//@description Contains a chat revenue transaction
//@cryptocurrency Cryptocurrency in which revenue is calculated
//@cryptocurrency_amount The withdrawn amount, in the smallest units of the cryptocurrency
//@type Type of the transaction
chatRevenueTransaction cryptocurrency:string cryptocurrency_amount:int64 type:ChatRevenueTransactionType = ChatRevenueTransaction;

//@description Contains a list of chat revenue transactions
//@gram_amount The owned amount, in the smallest units of TON Grams
//@transactions List of transactions
//@next_offset The offset for the next request. If empty, then there are no more results
chatRevenueTransactions gram_amount:int53 transactions:vector<chatRevenueTransaction> next_offset:string = ChatRevenueTransactions;


//@description Contains information about Telegram Stars earned by a user or a chat
//@total_amount Total Telegram Star amount earned
//@current_amount The Telegram Star amount that isn't withdrawn yet
//@available_amount The Telegram Star amount that is available for withdrawal
//@withdrawal_enabled True, if Telegram Stars can be withdrawn now or later
//@next_withdrawal_in Time left before the next withdrawal can be started, in seconds; 0 if a withdrawal can be started now
starRevenueStatus total_amount:starAmount current_amount:starAmount available_amount:starAmount withdrawal_enabled:Bool next_withdrawal_in:int32 = StarRevenueStatus;

//@description Detailed statistics about Telegram Stars earned by a user or a chat
//@revenue_by_day_graph A graph containing the amount of revenue on a given day
//@status Telegram Star revenue status
//@usd_rate Current exchange rate of a Telegram Star to USD
starRevenueStatistics revenue_by_day_graph:StatisticalGraph status:starRevenueStatus usd_rate:double = StarRevenueStatistics;

//@description Contains information about TON Grams earned by the current user
//@total_amount Total amount earned, in the smallest units of TON Grams
//@balance_amount The amount that isn't withdrawn yet, in the smallest units of TON Grams
//@available_amount The amount that is available for withdrawal, in the smallest units of TON Grams
//@withdrawal_enabled True, if Grams can be withdrawn
gramRevenueStatus total_amount:int64 balance_amount:int64 available_amount:int64 withdrawal_enabled:Bool = GramRevenueStatus;

//@description Detailed statistics about TON Grams earned by the current user
//@revenue_by_day_graph A graph containing the amount of revenue on a given day
//@status Amount of earned revenue
//@usd_rate Current exchange rate of a nanogram to USD cents
gramRevenueStatistics revenue_by_day_graph:StatisticalGraph status:gramRevenueStatus usd_rate:double = GramRevenueStatistics;


//@description A point on a Cartesian plane @x The point's first coordinate @y The point's second coordinate
point x:double y:double = Point;


//@class VectorPathCommand @description Represents a vector path command

//@description A straight line to a given point @end_point The end point of the straight line
vectorPathCommandLine end_point:point = VectorPathCommand;

//@description A cubic Bézier curve to a given point
//@start_control_point The start control point of the curve
//@end_control_point The end control point of the curve
//@end_point The end point of the curve
vectorPathCommandCubicBezierCurve start_control_point:point end_control_point:point end_point:point = VectorPathCommand;


//@class BotCommandScope @description Represents the scope to which bot commands are relevant

//@description A scope covering all users
botCommandScopeDefault = BotCommandScope;

//@description A scope covering all private chats
botCommandScopeAllPrivateChats = BotCommandScope;

//@description A scope covering all group and supergroup chats
botCommandScopeAllGroupChats = BotCommandScope;

//@description A scope covering all group and supergroup chat administrators
botCommandScopeAllChatAdministrators = BotCommandScope;

//@description A scope covering all members of a chat @chat_id Chat identifier
botCommandScopeChat chat_id:int53 = BotCommandScope;

//@description A scope covering all administrators of a chat @chat_id Chat identifier
botCommandScopeChatAdministrators chat_id:int53 = BotCommandScope;

//@description A scope covering a member of a chat @chat_id Chat identifier @user_id User identifier
botCommandScopeChatMember chat_id:int53 user_id:int53 = BotCommandScope;


//@class PhoneNumberCodeType @description Describes type of the request for which a code is sent to a phone number

//@description Checks ownership of a new phone number to change the user's authentication phone number; for official Android and iOS applications only
phoneNumberCodeTypeChange = PhoneNumberCodeType;

//@description Verifies ownership of a phone number to be added to the user's Telegram Passport
phoneNumberCodeTypeVerify = PhoneNumberCodeType;

//@description Confirms ownership of a phone number to prevent account deletion while handling links of the type internalLinkTypePhoneNumberConfirmation
//@hash Hash value from the link
phoneNumberCodeTypeConfirmOwnership hash:string = PhoneNumberCodeType;


//@class Update @description Contains notifications about data changes

//@description The user authorization state has changed @authorization_state New authorization state
updateAuthorizationState authorization_state:AuthorizationState = Update;

//@description A new message was received; can also be an outgoing message @message The new message
updateNewMessage message:message = Update;

//@description A request to send a message has reached the Telegram server. This doesn't mean that the message will be sent successfully.
//-This update is sent only if the option "use_quick_ack" is set to true. This update may be sent multiple times for the same message
//@chat_id The chat identifier of the sent message
//@message_id A temporary message identifier
updateMessageSendAcknowledged chat_id:int53 message_id:int53 = Update;

//@description A message has been successfully sent
//@message The sent message. Almost any field of the new message can be different from the corresponding field of the original message.
//-For example, the field scheduling_state may change, making the message scheduled or non-scheduled
//@old_message_id The previous temporary message identifier
updateMessageSendSucceeded message:message old_message_id:int53 = Update;

//@description A message failed to send. Be aware that some messages being sent can be irrecoverably deleted, in which case updateDeleteMessages will be received instead of this update
//@message The message that failed to send
//@old_message_id The previous temporary message identifier
//@error The cause of the message sending failure
updateMessageSendFailed message:message old_message_id:int53 error:error = Update;

//@description The message content has changed @chat_id Chat identifier @message_id Message identifier @new_content New message content
updateMessageContent chat_id:int53 message_id:int53 new_content:MessageContent = Update;

//@description The message ephemeral content has changed
//@chat_id Chat identifier
//@message_id Message identifier
//@ephemeral_content New ephemeral content of the message; may be null if none
updateMessageEphemeralContent chat_id:int53 message_id:int53 ephemeral_content:ephemeralMessageContent = Update;

//@description A message was edited. Changes in the message content will come in a separate updateMessageContent
//@chat_id Chat identifier
//@message_id Message identifier
//@edit_date Point in time (Unix timestamp) when the message was edited
//@reply_markup New message reply markup; may be null
updateMessageEdited chat_id:int53 message_id:int53 edit_date:int32 reply_markup:ReplyMarkup = Update;

//@description The message pinned state was changed @chat_id Chat identifier @message_id The message identifier @is_pinned True, if the message is pinned
updateMessageIsPinned chat_id:int53 message_id:int53 is_pinned:Bool = Update;

//@description The information about interactions with a message has changed
//@chat_id Chat identifier
//@message_id Message identifier
//@interaction_info New information about interactions with the message; may be null
updateMessageInteractionInfo chat_id:int53 message_id:int53 interaction_info:messageInteractionInfo = Update;

//@description The message content was opened. Updates voice note messages to "listened", video note messages to "viewed", and starts the self-destruct timer
//@chat_id Chat identifier
//@message_id Message identifier
updateMessageContentOpened chat_id:int53 message_id:int53 = Update;

//@description A message with an unread mention was read
//@chat_id Chat identifier
//@message_id Message identifier
//@unread_mention_count The new number of unread mention messages left in the chat
updateMessageMentionRead chat_id:int53 message_id:int53 unread_mention_count:int32 = Update;

//@description The list of unread reactions added to a message was changed
//@chat_id Chat identifier
//@message_id Message identifier
//@unread_reactions The new list of unread reactions
//@unread_reaction_count The new number of messages with unread reactions in the chat
updateMessageUnreadReactions chat_id:int53 message_id:int53 unread_reactions:vector<unreadReaction> unread_reaction_count:int32 = Update;

//@description Unread votes were added to or removed from a poll message
//@chat_id Chat identifier
//@message_id Message identifier
//@contains_unread_poll_votes True, if the message is a poll message with unread votes
//@unread_poll_vote_count The new number of messages with unread poll votes in the chat
updateMessageContainsUnreadPollVotes chat_id:int53 message_id:int53 contains_unread_poll_votes:Bool unread_poll_vote_count:int32 = Update;

//@description A fact-check added to a message was changed
//@chat_id Chat identifier
//@message_id Message identifier
//@fact_check The new fact-check; may be null if none
updateMessageFactCheck chat_id:int53 message_id:int53 fact_check:factCheck = Update;

//@description Information about the suggested post of a message was changed
//@chat_id Chat identifier
//@message_id Message identifier
//@suggested_post_info The new information about the suggested post; may be null if the message is no longer a suggested post
updateMessageSuggestedPostInfo chat_id:int53 message_id:int53 suggested_post_info:suggestedPostInfo = Update;

//@description A message with a live location was viewed. When the update is received, the application is expected to update the live location
//@chat_id Identifier of the chat with the live location message
//@message_id Identifier of the message with the live location
updateMessageLiveLocationViewed chat_id:int53 message_id:int53 = Update;

//@description An automatically scheduled message with a video has been successfully sent after conversion
//@chat_id Identifier of the chat with the message
//@message_id Identifier of the sent message
updateVideoPublished chat_id:int53 message_id:int53 = Update;

//@description A new chat has been loaded/created. This update is guaranteed to come before the chat identifier is returned to the application.
//-The chat field changes will be reported through separate updates
//@chat The chat
updateNewChat chat:chat = Update;

//@description The title of a chat was changed @chat_id Chat identifier @title The new chat title
updateChatTitle chat_id:int53 title:string = Update;

//@description A chat photo was changed @chat_id Chat identifier @photo The new chat photo; may be null
updateChatPhoto chat_id:int53 photo:chatPhotoInfo = Update;

//@description Chat accent colors have changed
//@chat_id Chat identifier
//@accent_color_id The new chat accent color identifier
//@background_custom_emoji_id The new identifier of a custom emoji to be shown on the reply header and link preview background; 0 if none
//@upgraded_gift_colors Color scheme based on an upgraded gift to be used for the chat instead of accent_color_id and background_custom_emoji_id; may be null if none
//@profile_accent_color_id The new chat profile accent color identifier; -1 if none
//@profile_background_custom_emoji_id The new identifier of a custom emoji to be shown on the profile background; 0 if none
updateChatAccentColors chat_id:int53 accent_color_id:int32 background_custom_emoji_id:int64 upgraded_gift_colors:upgradedGiftColors profile_accent_color_id:int32 profile_background_custom_emoji_id:int64 = Update;

//@description Chat permissions were changed @chat_id Chat identifier @permissions The new chat permissions
updateChatPermissions chat_id:int53 permissions:chatPermissions = Update;

//@description The last message of a chat was changed
//@chat_id Chat identifier
//@last_message The new last message in the chat; may be null if the last message became unknown.
//-While the last message is unknown, new messages can be added to the chat without the corresponding updateNewMessage update
//@positions The new chat positions in the chat lists
updateChatLastMessage chat_id:int53 last_message:message positions:vector<chatPosition> = Update;

//@description The position of a chat in a chat list has changed. An updateChatLastMessage or updateChatDraftMessage update might be sent instead of the update
//@chat_id Chat identifier
//@position New chat position. If the new order is 0, then the chat needs to be removed from the list
updateChatPosition chat_id:int53 position:chatPosition = Update;

//@description A chat was added to a chat list @chat_id Chat identifier @chat_list The chat list to which the chat was added
updateChatAddedToList chat_id:int53 chat_list:ChatList = Update;

//@description A chat was removed from a chat list @chat_id Chat identifier @chat_list The chat list from which the chat was removed
updateChatRemovedFromList chat_id:int53 chat_list:ChatList = Update;

//@description Incoming messages were read or the number of unread messages has been changed
//@chat_id Chat identifier
//@last_read_inbox_message_id Identifier of the last read incoming message
//@unread_count The number of unread messages left in the chat
updateChatReadInbox chat_id:int53 last_read_inbox_message_id:int53 unread_count:int32 = Update;

//@description Outgoing messages were read @chat_id Chat identifier @last_read_outbox_message_id Identifier of the last read outgoing message
updateChatReadOutbox chat_id:int53 last_read_outbox_message_id:int53 = Update;

//@description The chat action bar was changed @chat_id Chat identifier @action_bar The new value of the action bar; may be null
updateChatActionBar chat_id:int53 action_bar:ChatActionBar = Update;

//@description The bar for managing a business bot was changed in a chat @chat_id Chat identifier @business_bot_manage_bar The new value of the business bot manage bar; may be null
updateChatBusinessBotManageBar chat_id:int53 business_bot_manage_bar:businessBotManageBar = Update;

//@description The chat available reactions were changed @chat_id Chat identifier @available_reactions The new reactions available in the chat
updateChatAvailableReactions chat_id:int53 available_reactions:ChatAvailableReactions = Update;

//@description A chat draft has changed. Be aware that the update may come in the currently opened chat but with old content of the draft.
//-If the user has changed the content of the draft, this update mustn't be applied
//@chat_id Chat identifier
//@draft_message The new draft message; may be null if none
//@positions The new chat positions in the chat lists
updateChatDraftMessage chat_id:int53 draft_message:draftMessage positions:vector<chatPosition> = Update;

//@description Default parameters for text composition with AI in a chat have changed
//@chat_id Chat identifier
//@text_composition_parameters The new default parameters; may be null if none
updateChatTextCompositionParameters chat_id:int53 text_composition_parameters:textCompositionParameters = Update;

//@description The emoji status of a chat has changed
//@chat_id Chat identifier
//@emoji_status The new chat emoji status; may be null
updateChatEmojiStatus chat_id:int53 emoji_status:emojiStatus = Update;

//@description The message sender that is selected to send messages in a chat has changed
//@chat_id Chat identifier
//@message_sender_id New value of message_sender_id; may be null if the user can't change the message sender
updateChatMessageSender chat_id:int53 message_sender_id:MessageSender = Update;

//@description The message auto-delete or self-destruct timer setting for a chat was changed
//@chat_id Chat identifier
//@message_auto_delete_time New value of message_auto_delete_time
updateChatMessageAutoDeleteTime chat_id:int53 message_auto_delete_time:int32 = Update;

//@description Notification settings for a chat were changed @chat_id Chat identifier @notification_settings The new notification settings
updateChatNotificationSettings chat_id:int53 notification_settings:chatNotificationSettings = Update;

//@description The chat pending join requests were changed @chat_id Chat identifier @pending_join_requests The new data about pending join requests; may be null
updateChatPendingJoinRequests chat_id:int53 pending_join_requests:chatJoinRequestsInfo = Update;

//@description The chat reply markup was changed
//@chat_id Chat identifier
//@reply_markup_message The message from which the reply markup must be used; may be null if there is no default reply markup in the chat
updateChatReplyMarkup chat_id:int53 reply_markup_message:message = Update;

//@description The chat background was changed @chat_id Chat identifier @background The new chat background; may be null if the background was reset to the default
updateChatBackground chat_id:int53 background:chatBackground = Update;

//@description The chat theme was changed @chat_id Chat identifier @theme The new theme of the chat; may be null if the theme was reset to the default
updateChatTheme chat_id:int53 theme:ChatTheme = Update;

//@description The chat unread_mention_count has changed @chat_id Chat identifier @unread_mention_count The number of unread mention messages left in the chat
updateChatUnreadMentionCount chat_id:int53 unread_mention_count:int32 = Update;

//@description The chat unread_reaction_count has changed @chat_id Chat identifier @unread_reaction_count The number of messages with unread reactions left in the chat
updateChatUnreadReactionCount chat_id:int53 unread_reaction_count:int32 = Update;

//@description The chat unread_poll_vote_count has changed @chat_id Chat identifier @unread_poll_vote_count The number of messages with unread poll votes left in the chat
updateChatUnreadPollVoteCount chat_id:int53 unread_poll_vote_count:int32 = Update;

//@description A chat's video chat state has changed @chat_id Chat identifier @video_chat New value of video_chat
updateChatVideoChat chat_id:int53 video_chat:videoChat = Update;

//@description The value of the default disable_notification parameter, used when a message is sent to the chat, was changed
//@chat_id Chat identifier
//@default_disable_notification The new default_disable_notification value
updateChatDefaultDisableNotification chat_id:int53 default_disable_notification:Bool = Update;

//@description Chat content was allowed or restricted for saving @chat_id Chat identifier @has_protected_content New value of has_protected_content
updateChatHasProtectedContent chat_id:int53 has_protected_content:Bool = Update;

//@description Translation of chat messages was enabled or disabled @chat_id Chat identifier @is_translatable New value of is_translatable
updateChatIsTranslatable chat_id:int53 is_translatable:Bool = Update;

//@description A chat was marked as unread or was read @chat_id Chat identifier @is_marked_as_unread New value of is_marked_as_unread
updateChatIsMarkedAsUnread chat_id:int53 is_marked_as_unread:Bool = Update;

//@description A chat was automatically marked as spam or the mark was removed @chat_id Chat identifier @is_marked_as_spam New value of is_marked_as_spam
updateChatIsMarkedAsSpam chat_id:int53 is_marked_as_spam:Bool = Update;

//@description A chat's default appearance has changed @chat_id Chat identifier @view_as_topics New value of view_as_topics
updateChatViewAsTopics chat_id:int53 view_as_topics:Bool = Update;

//@description A chat was blocked or unblocked @chat_id Chat identifier @block_list Block list to which the chat is added; may be null if none
updateChatBlockList chat_id:int53 block_list:BlockList = Update;

//@description A chat's has_scheduled_messages field has changed @chat_id Chat identifier @has_scheduled_messages New value of has_scheduled_messages
updateChatHasScheduledMessages chat_id:int53 has_scheduled_messages:Bool = Update;

//@description A chat's has_welcome_messages field has changed @chat_id Chat identifier @has_welcome_messages New value of has_welcome_messages
updateChatHasWelcomeMessages chat_id:int53 has_welcome_messages:Bool = Update;

//@description The list of chat folders or a chat folder has changed
//@chat_folders The new list of chat folders
//@main_chat_list_position Position of the main chat list among chat folders; 0-based
//@are_tags_enabled True, if folder tags are enabled
updateChatFolders chat_folders:vector<chatFolderInfo> main_chat_list_position:int32 are_tags_enabled:Bool = Update;

//@description The position of the last read message in the newsfeed has changed
//@chat_folder_id Identifier of the chat folder to which the newsfeed belongs; 0 for the newsfeed of all joined channels
//@read_position The new position of the last read message
updateNewsfeedReadPosition chat_folder_id:int32 read_position:newsfeedPosition = Update;

//@description The number of online group members has changed. This update with a non-zero number of online group members is sent only for currently opened chats.
//-There is no guarantee that it is sent just after the number of online users has changed
//@chat_id Identifier of the chat
//@online_member_count New number of online members in the chat, or 0 if unknown
updateChatOnlineMemberCount chat_id:int53 online_member_count:int32 = Update;

//@description Basic information about a Saved Messages topic has changed. This update is guaranteed to come before the topic identifier is returned to the application
//@topic New data about the topic
updateSavedMessagesTopic topic:savedMessagesTopic = Update;

//@description The number of Saved Messages topics has changed @topic_count Approximate total number of Saved Messages topics
updateSavedMessagesTopicCount topic_count:int32 = Update;

//@description Basic information about a topic in a channel direct messages chat administered by the current user has changed.
//-This update is guaranteed to come before the topic identifier is returned to the application
//@topic New data about the topic
updateDirectMessagesChatTopic topic:directMessagesChatTopic = Update;

//@description The number of messages in a topic has changed; for Saved Messages and channel direct messages chat topics only
//@chat_id Identifier of the chat in a topic of which the number of messages has changed
//@topic_id Identifier of the topic
//@message_count Approximate number of messages in the topic
updateTopicMessageCount chat_id:int53 topic_id:MessageTopic message_count:int32 = Update;

//@description Basic information about a quick reply shortcut has changed. This update is guaranteed to come before the quick shortcut name is returned to the application
//@shortcut New data about the shortcut
updateQuickReplyShortcut shortcut:quickReplyShortcut = Update;

//@description A quick reply shortcut and all its messages were deleted @shortcut_id The identifier of the deleted shortcut
updateQuickReplyShortcutDeleted shortcut_id:int32 = Update;

//@description The list of quick reply shortcuts has changed @shortcut_ids The new list of identifiers of quick reply shortcuts
updateQuickReplyShortcuts shortcut_ids:vector<int32> = Update;

//@description The list of quick reply shortcut messages has changed
//@shortcut_id The identifier of the shortcut
//@messages The new list of quick reply messages for the shortcut in order from the first to the last sent
updateQuickReplyShortcutMessages shortcut_id:int32 messages:vector<quickReplyMessage> = Update;

//@description The list of welcome messages of a chat has changed
//@chat_id The identifier of the chat
//@messages The new list of welcome messages of the chat in the order from the first to the last sent
updateChatWelcomeMessages chat_id:int53 messages:vector<welcomeMessage> = Update;

//@description Basic information about a topic in a forum chat was changed @info New information about the topic
updateForumTopicInfo info:forumTopicInfo = Update;

//@description Information about a topic in a forum chat was changed
//@chat_id Chat identifier
//@forum_topic_id Forum topic identifier of the topic
//@is_pinned True, if the topic is pinned in the topic list
//@last_read_inbox_message_id Identifier of the last read incoming message
//@last_read_outbox_message_id Identifier of the last read outgoing message
//@unread_mention_count Number of unread messages with a mention/reply in the topic
//@unread_reaction_count Number of messages with unread reactions in the topic
//@unread_poll_vote_count Number of messages with unread poll votes in the topic
//@notification_settings Notification settings for the topic
//@draft_message A draft of a message in the topic; may be null if none
updateForumTopic chat_id:int53 forum_topic_id:int32 is_pinned:Bool last_read_inbox_message_id:int53 last_read_outbox_message_id:int53 unread_mention_count:int32 unread_reaction_count:int32 unread_poll_vote_count:int32 notification_settings:chatNotificationSettings draft_message:draftMessage = Update;

//@description Notification settings for some type of chats were updated
//@scope Types of chats for which notification settings were updated
//@notification_settings The new notification settings
updateScopeNotificationSettings scope:NotificationSettingsScope notification_settings:scopeNotificationSettings = Update;

//@description Notification settings for reactions were updated @notification_settings The new notification settings
updateReactionNotificationSettings notification_settings:reactionNotificationSettings = Update;

//@description A notification was changed @notification_group_id Unique notification group identifier @notification Changed notification
updateNotification notification_group_id:int32 notification:notification = Update;

//@description A list of active notifications in a notification group has changed
//@notification_group_id Unique notification group identifier
//@type New type of the notification group
//@chat_id Identifier of a chat to which all notifications in the group belong
//@notification_settings_chat_id Identifier of the chat whose notification settings must be applied to the added notifications
//@notification_sound_id Identifier of the notification sound to be played; 0 if sound is disabled
//@total_count Total number of unread notifications in the group; can be greater than the number of active notifications
//@added_notifications List of added group notifications, sorted by notification identifier
//@removed_notification_ids Identifiers of removed group notifications, sorted by notification identifier
updateNotificationGroup notification_group_id:int32 type:NotificationGroupType chat_id:int53 notification_settings_chat_id:int53 notification_sound_id:int64 total_count:int32 added_notifications:vector<notification> removed_notification_ids:vector<int32> = Update;

//@description Contains active notifications that were shown on previous application launches. This update is sent only
//-if the message database is used. In that case, it comes once before any updateNotification and updateNotificationGroup updates
//@groups Lists of active notification groups
updateActiveNotifications groups:vector<notificationGroup> = Update;

//@description Describes whether there are some pending notification updates. Can be used to prevent the application from being killed while there are some pending notifications
//@have_delayed_notifications True, if there are some delayed notification updates, which will be sent soon
//@have_unreceived_notifications True, if there can be some yet unreceived notifications, which are being fetched from the server
updateHavePendingNotifications have_delayed_notifications:Bool have_unreceived_notifications:Bool = Update;

//@description Some messages were deleted
//@chat_id Chat identifier
//@message_ids Identifiers of the deleted messages
//@is_permanent True, if the messages are permanently deleted by a user (as opposed to just becoming inaccessible)
//@from_cache True, if the messages are deleted only from the cache and can possibly be retrieved again in the future
updateDeleteMessages chat_id:int53 message_ids:vector<int53> is_permanent:Bool from_cache:Bool = Update;

//@description A message sender's activity in the chat has changed
//@chat_id Chat identifier
//@topic_id Identifier of the specific topic in which the action was performed; may be null if none
//@sender_id Identifier of a message sender performing the action
//@action The action
updateChatAction chat_id:int53 topic_id:MessageTopic sender_id:MessageSender action:ChatAction = Update;

//@description A new pending text or rich message was received in a chat with a bot. The message must be shown in the chat for at most getOption("pending_text_message_period") seconds,
//-replace any other pending message with the same draft_id with animation, and be deleted whenever any incoming message or a pending message with another draft_id is received in the message thread
//@chat_id Chat identifier
//@forum_topic_id The identifier of the forum topic in which the message will be sent; 0 if none
//@draft_id Unique identifier of the message draft within the message thread
//@can_stop True, if a button that calls stopPendingMessage to stop further message generation must be shown
//@keep_on_stop True, if the pending message must not be automatically deleted when the user presses the Stop button
//@content Content of the message; always of the type messageText or messageRichMessage
updatePendingMessage chat_id:int53 forum_topic_id:int32 draft_id:int64 can_stop:Bool keep_on_stop:Bool content:MessageContent = Update;

//@description A message draft generation was stopped by the user
//@chat_id Chat identifier
//@forum_topic_id The forum topic identifier of the message draft
//@draft_id Identifier of the message draft within the message thread
updateStopMessageDraft chat_id:int53 forum_topic_id:int32 draft_id:int64 = Update;

//@description Some data of a community has changed. This update is guaranteed to come before the community identifier is returned to the application
//@community New data about the community
updateCommunity community:community = Update;

//@description The user went online or offline @user_id User identifier @status New status of the user
updateUserStatus user_id:int53 status:UserStatus = Update;

//@description Some data of a user has changed. This update is guaranteed to come before the user identifier is returned to the application @user New data about the user
updateUser user:user = Update;

//@description Some data of a basic group has changed. This update is guaranteed to come before the basic group identifier is returned to the application
//@basic_group New data about the group
updateBasicGroup basic_group:basicGroup = Update;

//@description Some data of a supergroup or a channel has changed. This update is guaranteed to come before the supergroup identifier is returned to the application
//@supergroup New data about the supergroup
updateSupergroup supergroup:supergroup = Update;

//@description Some data of a secret chat has changed. This update is guaranteed to come before the secret chat identifier is returned to the application
//@secret_chat New data about the secret chat
updateSecretChat secret_chat:secretChat = Update;

//@description Some data in userFullInfo has been changed @user_id User identifier @user_full_info New full information about the user
updateUserFullInfo user_id:int53 user_full_info:userFullInfo = Update;

//@description Some data in basicGroupFullInfo has been changed @basic_group_id Identifier of a basic group @basic_group_full_info New full information about the group
updateBasicGroupFullInfo basic_group_id:int53 basic_group_full_info:basicGroupFullInfo = Update;

//@description Some data in supergroupFullInfo has been changed
//@supergroup_id Identifier of the supergroup or channel
//@supergroup_full_info New full information about the supergroup
updateSupergroupFullInfo supergroup_id:int53 supergroup_full_info:supergroupFullInfo = Update;

//@description Some data in communityFullInfo has been changed @community_id Identifier of the community @community_full_info New full information about the community
updateCommunityFullInfo community_id:int53 community_full_info:communityFullInfo = Update;

//@description A service notification from the server was received. Upon receiving this, the application must show a popup with the content of the notification
//@type Notification type. If the type begins with "AUTH_KEY_DROP_", then two buttons "Cancel" and "Log out" must be shown under the notification;
//-if the user presses the second, all local data must be destroyed using the Destroy method
//@content Notification content
updateServiceNotification type:string content:MessageContent = Update;

//@description An OAuth authorization request was received
//@domain A domain of the URL where the user authorizes
//@location Human-readable description of a country and a region from which the authorization is performed, based on the IP address
//@url The URL to pass to getOauthLinkInfo; the link is valid for 60 seconds
updateNewOauthRequest domain:string location:string url:string = Update;

//@description Information about a file was updated @file New data about the file
updateFile file:file = Update;

//@description The file generation process needs to be started by the application. Use setFileGenerationProgress and finishFileGeneration to generate the file
//@generation_id Unique identifier for the generation process
//@original_path The original path specified by the application in inputFileGenerated
//@destination_path The path to a file that must be created and where the new file must be generated by the application.
//-If the application has no access to the path, it can use writeGeneratedFilePart to generate the file
//@conversion If the conversion is "#url#", then original_path contains an HTTP/HTTPS URL of a file that must be downloaded by the application.
//-Otherwise, this is the conversion specified by the application in inputFileGenerated
updateFileGenerationStart generation_id:int64 original_path:string destination_path:string conversion:string = Update;

//@description File generation is no longer needed @generation_id Unique identifier for the generation process
updateFileGenerationStop generation_id:int64 = Update;

//@description The state of the file download list has changed
//@total_size Total size of files in the file download list, in bytes
//@total_count Total number of files in the file download list
//@downloaded_size Total downloaded size of files in the file download list, in bytes
updateFileDownloads total_size:int53 total_count:int32 downloaded_size:int53 = Update;

//@description A file was added to the file download list. This update is sent only after the file download list is loaded for the first time
//@file_download The added file download
//@counts New number of files being downloaded and recently downloaded files found
updateFileAddedToDownloads file_download:fileDownload counts:downloadedFileCounts = Update;

//@description A file download was changed. This update is sent only after the file download list is loaded for the first time
//@file_id File identifier
//@complete_date Point in time (Unix timestamp) when the file downloading was completed; 0 if the file downloading isn't completed
//@is_paused True, if downloading of the file is paused
//@counts New number of files being downloaded and recently downloaded files found
updateFileDownload file_id:int32 complete_date:int32 is_paused:Bool counts:downloadedFileCounts = Update;

//@description A file was removed from the file download list. This update is sent only after the file download list is loaded for the first time
//@file_id File identifier
//@counts New number of files being downloaded and recently downloaded files found
updateFileRemovedFromDownloads file_id:int32 counts:downloadedFileCounts = Update;

//@description A request can't be completed unless application verification is performed; for official mobile applications only.
//-The method setApplicationVerificationToken must be called once the verification is completed or failed
//@verification_id Unique identifier for the verification process
//@nonce Unique base64url-encoded nonce for the classic Play Integrity verification (https://developer.android.com/google/play/integrity/classic) for Android,
//-or a unique string to compare with the verify_nonce field from a push notification for iOS
//@cloud_project_number Cloud project number to pass to the Play Integrity API on Android
updateApplicationVerificationRequired verification_id:int53 nonce:string cloud_project_number:int64 = Update;

//@description A request can't be completed unless reCAPTCHA verification is performed; for official mobile applications only.
//-The method setApplicationVerificationToken must be called once the verification is completed or failed
//@verification_id Unique identifier for the verification process
//@action The action for the check
//@recaptcha_key_id Identifier of the reCAPTCHA key
updateApplicationRecaptchaVerificationRequired verification_id:int53 action:string recaptcha_key_id:string = Update;

//@description A new call was created or information about a call was updated @call New data about a call
updateCall call:call = Update;

//@description Information about a group call was updated @group_call New data about the group call
updateGroupCall group_call:groupCall = Update;

//@description Information about a group call participant was changed. The updates are sent only after the group call is received through getGroupCall and only if the call is joined or being joined
//@group_call_id Identifier of the group call
//@participant New data about the participant
updateGroupCallParticipant group_call_id:int32 participant:groupCallParticipant = Update;

//@description The list of group call participants who can send and receive encrypted call data has changed; for group calls not bound to a chat only
//@group_call_id Identifier of the group call
//@participant_user_ids New list of group call participant user identifiers. The identifiers may be invalid or the corresponding users may be unknown.
//-The participants must be shown in the list of group call participants even if there is no information about them
updateGroupCallParticipants group_call_id:int32 participant_user_ids:vector<int64> = Update;

//@description The verification state of an encrypted group call has changed; for group calls not bound to a chat only
//@group_call_id Identifier of the group call
//@generation The call state generation to which the emoji corresponds. If the generation is different for two users, then their emoji may also be different
//@emojis Group call state fingerprint represented as 4 emoji; may be empty if the state isn't verified yet
updateGroupCallVerificationState group_call_id:int32 generation:int32 emojis:vector<string> = Update;

//@description A new message was received in a group call @group_call_id Identifier of the group call @message The message
updateNewGroupCallMessage group_call_id:int32 message:groupCallMessage = Update;

//@description A new paid reaction was received in a live story group call
//@group_call_id Identifier of the group call
//@sender_id Identifier of the sender of the reaction
//@star_count The number of Telegram Stars that were paid to send the reaction
updateNewGroupCallPaidReaction group_call_id:int32 sender_id:MessageSender star_count:int53 = Update;

//@description A group call message failed to send
//@group_call_id Identifier of the group call
//@message_id Message identifier
//@error The cause of the message sending failure
updateGroupCallMessageSendFailed group_call_id:int32 message_id:int32 error:error = Update;

//@description Some group call messages were deleted
//@group_call_id Identifier of the group call
//@message_ids Identifiers of the deleted messages
updateGroupCallMessagesDeleted group_call_id:int32 message_ids:vector<int32> = Update;

//@description The list of top donors in the live story group call has changed @group_call_id Identifier of the group call @donors New list of live story donors
updateLiveStoryTopDonors group_call_id:int32 donors:liveStoryDonors = Update;

//@description New call signaling data arrived @call_id The call identifier @data The data
updateNewCallSignalingData call_id:int32 data:bytes = Update;

//@description The state of a gift auction was updated @state New state of the auction
updateGiftAuctionState state:giftAuctionState = Update;

//@description The list of auctions in which the current user participates has changed @states New states of the auctions
updateActiveGiftAuctions states:vector<giftAuctionState> = Update;

//@description Some privacy setting rules have been changed @setting The privacy setting @rules New privacy rules
updateUserPrivacySettingRules setting:UserPrivacySetting rules:userPrivacySettingRules = Update;

//@description The number of unread messages in a chat list has changed. This update is sent only if the message database is used
//@chat_list The chat list with a changed number of unread messages
//@unread_count Total number of unread messages
//@unread_unmuted_count Total number of unread messages in unmuted chats
updateUnreadMessageCount chat_list:ChatList unread_count:int32 unread_unmuted_count:int32 = Update;

//@description The number of unread chats, i.e., with unread messages or marked as unread, has changed. This update is sent only if the message database is used
//@chat_list The chat list with a changed number of unread messages
//@total_count Approximate total number of chats in the chat list
//@unread_count Total number of unread chats
//@unread_unmuted_count Total number of unread unmuted chats
//@marked_as_unread_count Total number of chats marked as unread
//@marked_as_unread_unmuted_count Total number of unmuted chats marked as unread
updateUnreadChatCount chat_list:ChatList total_count:int32 unread_count:int32 unread_unmuted_count:int32 marked_as_unread_count:int32 marked_as_unread_unmuted_count:int32 = Update;

//@description A join request from the user was completed
//@query_id Identifier of the join request query as received in chatJoinResultGuardBotApprovalRequired. If the corresponding Web App is still open, then it must be closed
//@chat_id Identifier of the joined chat, or 0 if the request wasn't approved
//@result Result of the join
updateChatJoinResult query_id:int64 chat_id:int53 result:ChatJoinRequestResult = Update;

//@description A story was changed @story The new information about the story
updateStory story:story = Update;

//@description A story became inaccessible @story_poster_chat_id Identifier of the chat that posted the story @story_id Story identifier
updateStoryDeleted story_poster_chat_id:int53 story_id:int32 = Update;

//@description A story has been successfully posted @story The posted story @old_story_id The previous temporary story identifier
updateStoryPostSucceeded story:story old_story_id:int32 = Update;

//@description A story failed to post. If the story posting is canceled, then updateStoryDeleted will be received instead of this update
//@story The story that failed to post
//@error The cause of the story posting failure
//@error_type Type of the error; may be null if unknown
updateStoryPostFailed story:story error:error error_type:CanPostStoryResult = Update;

//@description The list of active stories posted by a specific chat has changed
//@active_stories The new list of active stories
updateChatActiveStories active_stories:chatActiveStories = Update;

//@description The number of chats in a story list has changed @story_list The story list @chat_count Approximate total number of chats with active stories in the list
updateStoryListChatCount story_list:StoryList chat_count:int32 = Update;

//@description Story stealth mode settings have changed
//@active_until_date Point in time (Unix timestamp) until which stealth mode is active; 0 if it is disabled
//@cooldown_until_date Point in time (Unix timestamp) when stealth mode can be enabled again; 0 if there is no active cooldown
updateStoryStealthMode active_until_date:int32 cooldown_until_date:int32 = Update;

//@description Lists of suffixes allowed in secondary bot usernames, which can be added in addition to the main username if the bot's owner has a Telegram Premium subscription
//@suffixes The list of allowed suffixes
updateAllowedBotUsernamePremiumSuffixes suffixes:vector<string> = Update;

//@description Lists of bots whose Mini Apps must be allowed to read text from the clipboard and must be opened without a warning
//@bot_user_ids List of user identifiers of the bots; the corresponding users may not be sent using updateUser updates and may not be accessible
updateTrustedMiniAppBots bot_user_ids:vector<int53> = Update;

//@description An option changed its value @name The option name @value The new option value
updateOption name:string value:OptionValue = Update;

//@description A sticker set has changed @sticker_set The sticker set
updateStickerSet sticker_set:stickerSet = Update;

//@description The list of installed sticker sets was updated @sticker_type Type of the affected stickers @sticker_set_ids The new list of installed ordinary sticker sets
updateInstalledStickerSets sticker_type:StickerType sticker_set_ids:vector<int64> = Update;

//@description The list of trending sticker sets was updated or some of them were viewed
//@sticker_type Type of the affected stickers
//@sticker_sets The prefix of the list of trending sticker sets with the newest trending sticker sets
updateTrendingStickerSets sticker_type:StickerType sticker_sets:trendingStickerSets = Update;

//@description The list of recently used stickers was updated
//@is_attached True, if the list of stickers attached to photo or video files was updated; otherwise, the list of sent stickers is updated
//@sticker_ids The new list of file identifiers of recently used stickers
updateRecentStickers is_attached:Bool sticker_ids:vector<int32> = Update;

//@description The list of favorite stickers was updated @sticker_ids The new list of file identifiers of favorite stickers
updateFavoriteStickers sticker_ids:vector<int32> = Update;

//@description The list of saved animations was updated @animation_ids The new list of file identifiers of saved animations
updateSavedAnimations animation_ids:vector<int32> = Update;

//@description The list of saved notification sounds was updated. This update may not be sent until information about a notification sound was requested for the first time
//@notification_sound_ids The new list of identifiers of saved notification sounds
updateSavedNotificationSounds notification_sound_ids:vector<int64> = Update;

//@description The default background has changed @for_dark_theme True, if the default background for a dark theme has changed @background The new default background; may be null
updateDefaultBackground for_dark_theme:Bool background:background = Update;

//@description The list of available emoji chat themes has changed @chat_themes The new list of emoji chat themes
updateEmojiChatThemes chat_themes:vector<emojiChatTheme> = Update;

//@description The list of supported accent colors has changed
//@colors Information about supported colors; colors with identifiers 0 (red), 1 (orange), 2 (purple/violet), 3 (green), 4 (cyan), 5 (blue), 6 (pink) must always be supported
//-and aren't included in the list. The exact colors for the accent colors with identifiers 0-6 must be taken from the application theme
//@available_accent_color_ids The list of accent color identifiers, which can be set through setAccentColor and setChatAccentColor. The colors must be shown in the specified order
updateAccentColors colors:vector<accentColor> available_accent_color_ids:vector<int32> = Update;

//@description The list of supported accent colors for user profiles has changed
//@colors Information about supported colors
//@available_accent_color_ids The list of accent color identifiers, which can be set through setProfileAccentColor and setChatProfileAccentColor. The colors must be shown in the specified order
updateProfileAccentColors colors:vector<profileAccentColor> available_accent_color_ids:vector<int32> = Update;

//@description Web browser settings have been updated @settings New settings
updateWebBrowserSettings settings:webBrowserSettings = Update;

//@description Some language pack strings have been updated
//@localization_target Localization target to which the language pack belongs
//@language_pack_id Identifier of the updated language pack
//@strings List of changed language pack strings; empty if all strings have changed
updateLanguagePackStrings localization_target:string language_pack_id:string strings:vector<languagePackString> = Update;

//@description The connection state has changed. This update must be used only to show a human-readable description of the connection state @state The new connection state
updateConnectionState state:ConnectionState = Update;

//@description A web proxy carrier must be opened as described in webProxyCarrier. Messages passed by the page to the bridge object must be passed to processWebProxyCarrierMessage.
//-Failures of the carrier must be reported with reportWebProxyCarrierError
//@carrier The carrier
updateWebProxyCarrierOpened carrier:webProxyCarrier = Update;

//@description Data must be delivered as an ArrayBuffer to the page of a web proxy carrier through the onmessage function of the bridge object, in the order of the updates
//@carrier_id Identifier of the carrier
//@data The data to deliver
updateWebProxyCarrierData carrier_id:int32 data:bytes = Update;

//@description A web proxy carrier must be closed. If the page has passed any message to the bridge object, then the application must deliver the string {"t":"close"} to the page,
//-so that it can end its relay session, and destroy the web view shortly after, for example, in 200 milliseconds; otherwise, the web view must be destroyed immediately.
//-Messages from the carrier received after this update must be ignored
//@carrier_id Identifier of the carrier
updateWebProxyCarrierClosed carrier_id:int32 = Update;

//@description The freeze state of the current user's account has changed
//@is_frozen True, if the account is frozen
//@freezing_date Point in time (Unix timestamp) when the account was frozen; 0 if the account isn't frozen
//@deletion_date Point in time (Unix timestamp) when the account will be deleted and can't be unfrozen; 0 if the account isn't frozen
//@appeal_link The link to open to send an appeal to unfreeze the account
updateFreezeState is_frozen:Bool freezing_date:int32 deletion_date:int32 appeal_link:string = Update;

//@description The parameters for age verification of the current user's account have changed
//@parameters Parameters for the age verification; may be null if age verification isn't needed
updateAgeVerificationParameters parameters:ageVerificationParameters = Update;

//@description New terms of service must be accepted by the user. If the terms of service are declined, then the deleteAccount method must be called with the reason "Decline ToS update"
//@terms_of_service_id Identifier of the terms of service
//@terms_of_service The new terms of service
updateTermsOfService terms_of_service_id:string terms_of_service:termsOfService = Update;

//@description The first unconfirmed session has changed @session The unconfirmed session; may be null if none @unconfirmed_session_count The total number of unconfirmed sessions
updateUnconfirmedSession session:unconfirmedSession unconfirmed_session_count:int32 = Update;

//@description The list of bots added to the attachment or side menu has changed @bots The new list of bots. The bots must not be shown on the scheduled messages screen
updateAttachmentMenuBots bots:vector<attachmentMenuBot> = Update;

//@description A message was sent by an opened Web App, so the Web App needs to be closed @web_app_launch_id Identifier of the Web App launch
updateWebAppMessageSent web_app_launch_id:int64 = Update;

//@description The list of active emoji reactions has changed @emojis The new list of active emoji reactions
updateActiveEmojiReactions emojis:vector<string> = Update;

//@description The list of available message effects has changed
//@reaction_effect_ids The new list of available message effects from emoji reactions
//@sticker_effect_ids The new list of available message effects from Premium stickers
updateAvailableMessageEffects reaction_effect_ids:vector<int64> sticker_effect_ids:vector<int64> = Update;

//@description The type of default reaction has changed @reaction_type The new type of the default reaction
updateDefaultReactionType reaction_type:ReactionType = Update;

//@description The type of default paid reaction has changed @type The new type of the default paid reaction
updateDefaultPaidReactionType type:PaidReactionType = Update;

//@description Tags used in Saved Messages or a Saved Messages topic have changed
//@saved_messages_topic_id Identifier of the Saved Messages topic whose tags were changed; 0 if tags for the whole chat have changed
//@tags The new tags
updateSavedMessagesTags saved_messages_topic_id:int53 tags:savedMessagesTags = Update;

//@description The list of messages with an active live location that need to be updated by the application has changed.
//-The list is persistent across application restarts only if the message database is used
//@messages The list of messages with active live locations
updateActiveLiveLocationMessages messages:vector<message> = Update;

//@description The number of Telegram Stars owned by the current user has changed @star_amount The new amount of owned Telegram Stars
updateOwnedStarCount star_amount:starAmount = Update;

//@description The number of TON Grams owned by the current user has changed @gram_amount The new owned amount, in the smallest units of TON Grams
updateOwnedGramCount gram_amount:int53 = Update;

//@description The state of the TON wallet of the current user has changed @state The new state of the wallet
updateTonWalletState state:tonWalletState = Update;

//@description The information about gasless transfers has changed @info The new information about gasless transfers
updateTonWalletGaslessTransfersInfo info:tonWalletGaslessTransfersInfo = Update;

//@description A TON Connect session has changed @session The new state of the session
updateTonWalletTonConnectSession session:tonConnectSession = Update;

//@description TON Connect sessions must be disconnected in a regular way @session_ids Identifiers of the sessions
updateTonWalletTonConnectSessionDisconnectRequired session_ids:vector<int64> = Update;

//@description The revenue earned from sponsored messages in a chat has changed. If the chat revenue screen is opened, then getChatRevenueTransactions may be called to fetch new transactions
//@chat_id Identifier of the chat
//@revenue_amount New amount of earned revenue
updateChatRevenueAmount chat_id:int53 revenue_amount:chatRevenueAmount = Update;

//@description The Telegram Star revenue earned by a user or a chat has changed.
//-If the Telegram Star transaction screen of the chat is opened, then getStarTransactions may be called to fetch new transactions
//@owner_id Identifier of the owner of the Telegram Stars
//@status New Telegram Star revenue status
updateStarRevenueStatus owner_id:MessageSender status:starRevenueStatus = Update;

//@description The TON Gram revenue earned by the current user has changed. If the Gram transaction screen of the chat is opened, then getTonTransactions may be called to fetch new transactions
//@status New Gram revenue status
updateGramRevenueStatus status:gramRevenueStatus = Update;

//@description The parameters of speech recognition without a Telegram Premium subscription have changed
//@max_media_duration The maximum allowed duration of media for speech recognition without a Telegram Premium subscription, in seconds
//@weekly_count The total number of allowed speech recognitions per week; 0 if none
//@left_count Number of remaining speech recognition attempts this week
//@next_reset_date Point in time (Unix timestamp) when the weekly number of tries will reset; 0 if unknown
updateSpeechRecognitionTrial max_media_duration:int32 weekly_count:int32 left_count:int32 next_reset_date:int32 = Update;

//@description Speech in an audio file was partially recognized. The final result will be returned by the corresponding recognizeSpeechInFile request
//@recognition_id Identifier of the speech recognition as specified in recognizeSpeechInFile
//@partial_text Partially recognized text
updateSpeechRecognitionInFile recognition_id:int64 partial_text:string = Update;

//@description The levels of live story group call messages have changed @levels New description of the levels in decreasing order of groupCallMessageLevel.min_star_count
updateGroupCallMessageLevels levels:vector<groupCallMessageLevel> = Update;

//@description The list of supported dice emojis has changed @emojis The new list of supported dice emojis
updateDiceEmojis emojis:vector<string> = Update;

//@description The stake dice state has changed
//@state The new state. The state can be used only if it was received recently enough. Otherwise, a new state must be requested using getStakeDiceState
updateStakeDiceState state:stakeDiceState = Update;

//@description Some animated emoji message was clicked and a big animated sticker must be played if the message is visible on the screen.
//-chatActionWatchingAnimations with the text of the message needs to be sent if the sticker is played
//@chat_id Chat identifier
//@message_id Message identifier
//@sticker The animated sticker to be played
updateAnimatedEmojiMessageClicked chat_id:int53 message_id:int53 sticker:sticker = Update;

//@description The parameters of animation search through the getOption("animation_search_bot_username") bot have changed
//@provider Name of the animation search provider
//@emojis The new list of emojis suggested for searching
updateAnimationSearchParameters provider:string emojis:vector<string> = Update;

//@description The styles supported for text composition have changed @styles The new list of supported styles
updateTextCompositionStyles styles:vector<textCompositionStyle> = Update;

//@description The list of actions suggested to the user has changed @added_actions Added suggested actions @removed_actions Removed suggested actions
updateSuggestedActions added_actions:vector<SuggestedAction> removed_actions:vector<SuggestedAction> = Update;

//@description Download or upload file speed for the user was limited, but it can be restored by subscription to Telegram Premium.
//-The notification can be postponed until a file being downloaded or uploaded is visible to the user.
//-Use getOption("premium_download_speedup") or getOption("premium_upload_speedup") to get the expected speedup after subscription to Telegram Premium
//@is_upload True, if upload speed was limited; false, if download speed was limited
updateSpeedLimitNotification is_upload:Bool = Update;

//@description The list of contacts who had birthdays recently or will have a birthday soon has changed @close_birthday_users List of contact users with close birthdays
updateContactCloseBirthdays close_birthday_users:vector<closeBirthdayUser> = Update;

//@description Autosave settings for some type of chats were updated
//@scope Type of chats for which autosave settings were updated
//@settings The new autosave settings; may be null if the settings are reset to the default
updateAutosaveSettings scope:AutosaveSettingsScope settings:scopeAutosaveSettings = Update;

//@description A business connection has changed; for bots only @connection New data about the connection
updateBusinessConnection connection:businessConnection = Update;

//@description A new message was added to a business account; for bots only @connection_id Unique identifier of the business connection @message The new message
updateNewBusinessMessage connection_id:string message:businessMessage = Update;

//@description A message in a business account was edited; for bots only @connection_id Unique identifier of the business connection @message The edited message
updateBusinessMessageEdited connection_id:string message:businessMessage = Update;

//@description Messages in a business account were deleted; for bots only
//@connection_id Unique identifier of the business connection
//@chat_id Identifier of a chat in the business account in which messages were deleted
//@message_ids Unique message identifiers of the deleted messages
updateBusinessMessagesDeleted connection_id:string chat_id:int53 message_ids:vector<int53> = Update;

//@description A new incoming inline query; for bots only
//@id Unique query identifier
//@sender_user_id Identifier of the user who sent the query
//@user_location User location; may be null
//@chat_type The type of the chat from which the query originated; may be null if unknown
//@query Text of the query
//@offset Offset of the first entry to return
updateNewInlineQuery id:int64 sender_user_id:int53 user_location:location chat_type:ChatType query:string offset:string = Update;

//@description The user has chosen a result of an inline query; for bots only
//@sender_user_id Identifier of the user who sent the query
//@user_location User location; may be null
//@query Text of the query
//@result_id Identifier of the chosen result
//@inline_message_id Identifier of the sent inline message, if known
updateNewChosenInlineResult sender_user_id:int53 user_location:location query:string result_id:string inline_message_id:string = Update;

//@description A new incoming guest query; for bots only
//@id Unique query identifier
//@message The message with the query
//@reference_messages The list of reference messages
updateNewGuestQuery id:int64 message:message reference_messages:vector<message> = Update;

//@description A new incoming callback query; for bots only
//@id Unique query identifier
//@sender_user_id Identifier of the user who sent the query
//@chat_id Identifier of the chat where the query was sent
//@message_id Identifier of the message from which the query originated
//@chat_instance Identifier that uniquely corresponds to the chat to which the message was sent
//@payload Query payload
updateNewCallbackQuery id:int64 sender_user_id:int53 chat_id:int53 message_id:int53 chat_instance:int64 payload:CallbackQueryPayload = Update;

//@description A new incoming callback query from a message sent via a bot; for bots only
//@id Unique query identifier
//@sender_user_id Identifier of the user who sent the query
//@inline_message_id Identifier of the inline message from which the query originated
//@chat_instance An identifier uniquely corresponding to the chat a message was sent to
//@payload Query payload
updateNewInlineCallbackQuery id:int64 sender_user_id:int53 inline_message_id:string chat_instance:int64 payload:CallbackQueryPayload = Update;

//@description A new incoming callback query from a business message; for bots only
//@id Unique query identifier
//@sender_user_id Identifier of the user who sent the query
//@connection_id Unique identifier of the business connection
//@message The message from the business account from which the query originated
//@chat_instance An identifier uniquely corresponding to the chat a message was sent to
//@payload Query payload
updateNewBusinessCallbackQuery id:int64 sender_user_id:int53 connection_id:string message:businessMessage chat_instance:int64 payload:CallbackQueryPayload = Update;

//@description A new incoming widget query; for bots only
//@id Unique query identifier
//@sender_user_id Identifier of the user who sent the query
//@chat_id Identifier of the chat where the query was sent
//@message_id Identifier of the message from which the query originated
//@chat_instance Identifier that uniquely corresponds to the chat to which the message was sent
//@chat_type Type of the chat to which the message was sent
//@query_type Type of the query
//@data Data of the query
//@widget_id Identifier of the shared widget from which the query originated; 0 if the widget isn't shared
//@wallet_card TON wallet card of the user who sent the query; may be null if none
updateNewWidgetQuery id:int64 sender_user_id:int53 chat_id:int53 message_id:int53 chat_instance:int64 chat_type:string query_type:WidgetQueryType data:bytes widget_id:int64 wallet_card:tonWalletCard = Update;

//@description A new incoming widget query from a message sent via a bot; for bots only
//@id Unique query identifier
//@sender_user_id Identifier of the user who sent the query
//@inline_message_id Identifier of the inline message from which the query originated
//@chat_instance Identifier that uniquely corresponds to the chat to which the message was sent
//@chat_type Type of the chat to which the message was sent
//@query_type Type of the query
//@data Data of the query
//@widget_id Identifier of the shared widget from which the query originated; 0 if the widget isn't shared
//@wallet_card TON wallet card of the user who sent the query; may be null if none
updateNewInlineWidgetQuery id:int64 sender_user_id:int53 inline_message_id:string chat_instance:int64 chat_type:string query_type:WidgetQueryType data:bytes widget_id:int64 wallet_card:tonWalletCard = Update;

//@description A new incoming widget query from a copy of a shared widget; for bots only
//@id Unique query identifier
//@sender_user_id Identifier of the user who sent the query
//@query_type Type of the query
//@data Data of the query
//@widget_id Identifier of the shared widget from which the query originated
//@wallet_card TON wallet card of the user who sent the query; may be null if none
updateNewWidgetCopyQuery id:int64 sender_user_id:int53 query_type:WidgetQueryType data:bytes widget_id:int64 wallet_card:tonWalletCard = Update;

//@description A new incoming query from the profile widget of the bot; for bots only
//@id Unique query identifier
//@sender_user_id Identifier of the user who sent the query
//@query_type Type of the query
//@data Data of the query
//@wallet_card TON wallet card of the user who sent the query; may be null if none
updateNewBotProfileWidgetQuery id:int64 sender_user_id:int53 query_type:WidgetQueryType data:bytes wallet_card:tonWalletCard = Update;

//@description A new incoming shipping query; for bots only. Only for invoices with a flexible price
//@id Unique query identifier
//@sender_user_id Identifier of the user who sent the query
//@invoice_payload Invoice payload
//@shipping_address User shipping address
updateNewShippingQuery id:int64 sender_user_id:int53 invoice_payload:string shipping_address:address = Update;

//@description A new incoming pre-checkout query; for bots only. Contains full information about a checkout
//@id Unique query identifier
//@sender_user_id Identifier of the user who sent the query
//@currency Currency for the product price
//@total_amount Total price for the product, in the smallest units of the currency
//@invoice_payload Invoice payload
//@shipping_option_id Identifier of a shipping option chosen by the user; may be empty if not applicable
//@order_info Information about the order; may be null
updateNewPreCheckoutQuery id:int64 sender_user_id:int53 currency:string total_amount:int53 invoice_payload:bytes shipping_option_id:string order_info:orderInfo = Update;

//@description A new incoming event; for bots only @event A JSON-serialized event
updateNewCustomEvent event:string = Update;

//@description A new incoming query; for bots only @id The query identifier @data JSON-serialized query data @timeout Query timeout
updateNewCustomQuery id:int64 data:string timeout:int32 = Update;

//@description The subscription of a user to the bot was changed; for bots only
//@user_id Identifier of the user
//@payload Bot-specified subscription invoice payload
//@is_canceled True, if the subscription was canceled
//@is_restored True, if the subscription was restored
//@is_payment_failed True, if the payment for the subscription has failed
updateUserSubscription user_id:int53 payload:string is_canceled:Bool is_restored:Bool is_payment_failed:Bool = Update;

//@description A poll was updated; for bots only @poll New data about the poll
updatePoll poll:poll = Update;

//@description A user changed the answer to a poll; for bots only
//@poll_id Unique poll identifier
//@voter_id Identifier of the message sender that changed the answer to the poll
//@option_ids Unique identifiers of answer options that were chosen by the user
//@option_positions 0-based identifiers of answer options that were chosen by the user
updatePollAnswer poll_id:int64 voter_id:MessageSender option_ids:vector<string> option_positions:vector<int32> = Update;

//@description A bot that can be managed by the current bot was created or updated; for bots only
//@user_id Identifier of the user who created the bot
//@bot_user_id Identifier of the created managed bot
updateManagedBot user_id:int53 bot_user_id:int53 = Update;

//@description User rights changed in a chat; for bots only
//@chat_id Chat identifier
//@actor_user_id Identifier of the user changing the rights
//@date Point in time (Unix timestamp) when the user rights were changed
//@invite_link If the user has joined the chat using an invite link, the invite link; may be null
//@via_join_request True, if the user has joined the chat after sending a join request and being approved by an administrator
//@via_chat_folder_invite_link True, if the user has joined the chat using an invite link for a chat folder
//@old_chat_member Previous chat member
//@new_chat_member New chat member
updateChatMember chat_id:int53 actor_user_id:int53 date:int32 invite_link:chatInviteLink via_join_request:Bool via_chat_folder_invite_link:Bool old_chat_member:chatMember new_chat_member:chatMember = Update;

//@description A user sent a join request to a chat; for bots only
//@chat_id Chat identifier
//@request Join request
//@user_chat_id Chat identifier of the private chat with the user
//@invite_link The invite link that was used to send the join request; may be null
//@query_id Identifier of the join request query, which can be used in answerChatJoinRequestQuery; 0 if none
updateNewChatJoinRequest chat_id:int53 request:chatJoinRequest user_chat_id:int53 invite_link:chatInviteLink query_id:int64 = Update;

//@description A chat boost has changed; for bots only
//@chat_id Chat identifier
//@boost New information about the boost
updateChatBoost chat_id:int53 boost:chatBoost = Update;

//@description A user changed their reactions on a message with public reactions; for bots only
//@chat_id Chat identifier
//@message_id Message identifier
//@actor_id Identifier of the user or chat that changed reactions
//@date Point in time (Unix timestamp) when the reactions were changed
//@old_reaction_types Old list of chosen reactions
//@new_reaction_types New list of chosen reactions
updateMessageReaction chat_id:int53 message_id:int53 actor_id:MessageSender date:int32 old_reaction_types:vector<ReactionType> new_reaction_types:vector<ReactionType> = Update;

//@description Reactions added to a message with anonymous reactions have changed; for bots only
//@chat_id Chat identifier
//@message_id Message identifier
//@date Point in time (Unix timestamp) when the reactions were changed
//@reactions The list of reactions added to the message
updateMessageReactions chat_id:int53 message_id:int53 date:int32 reactions:vector<messageReaction> = Update;

//@description Paid media were purchased by a user; for bots only
//@user_id User identifier
//@payload Bot-specified payload for the paid media
updatePaidMediaPurchased user_id:int53 payload:string = Update;


//@description Contains a list of updates @updates List of updates
updates updates:vector<Update> = Updates;


//@class LogStream @description Describes a stream to which the TDLib internal log is written

//@description The log is written to stderr or an OS-specific log
logStreamDefault = LogStream;

//@description The log is written to a file
//@path Path to the file to which the internal TDLib log will be written
//@max_file_size The maximum size of the file to which the internal TDLib log is written before the file will automatically be rotated, in bytes
//@redirect_stderr Pass true to additionally redirect stderr to the log file. Ignored on Windows
logStreamFile path:string max_file_size:int53 redirect_stderr:Bool = LogStream;

//@description The log is written nowhere
logStreamEmpty = LogStream;


//@description Contains a TDLib internal log verbosity level @verbosity_level Log verbosity level
logVerbosityLevel verbosity_level:int32 = LogVerbosityLevel;

//@description Contains a list of available TDLib internal log tags @tags List of log tags
logTags tags:vector<string> = LogTags;


//@description Contains custom information about the user @message Information message @author Information author @date Information change date
userSupportInfo message:formattedText author:string date:int32 = UserSupportInfo;


//@description A simple object containing a number; for testing only @value Number
testInt value:int32 = TestInt;
//@description A simple object containing a string; for testing only @value String
testString value:string = TestString;
//@description A simple object containing a sequence of bytes; for testing only @value Bytes
testBytes value:bytes = TestBytes;
//@description A simple object containing a vector of numbers; for testing only @value Vector of numbers
testVectorInt value:vector<int32> = TestVectorInt;
//@description A simple object containing a vector of objects that hold a number; for testing only @value Vector of objects
testVectorIntObject value:vector<testInt> = TestVectorIntObject;
//@description A simple object containing a vector of strings; for testing only @value Vector of strings
testVectorString value:vector<string> = TestVectorString;
//@description A simple object containing a vector of objects that hold a string; for testing only @value Vector of objects
testVectorStringObject value:vector<testString> = TestVectorStringObject;
